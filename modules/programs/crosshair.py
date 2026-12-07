# Click-through crosshair for the middle of a Hyprland screen.
# A small green plus, with a black edge so it stays visible on bright scenes.

import argparse
import atexit
import ctypes
import os
import signal
import sys

ctypes.CDLL("libgtk4-layer-shell.so")

import cairo
import gi

gi.require_version("Gdk", "4.0")
gi.require_version("Gio", "2.0")
gi.require_version("GLib", "2.0")
gi.require_version("GLibUnix", "2.0")
gi.require_version("Gtk", "4.0")
gi.require_version("Gtk4LayerShell", "1.0")
from gi.repository import Gdk, Gio, GLib, GLibUnix, Gtk
from gi.repository import Gtk4LayerShell as LayerShell

NAMESPACE = "icedtea-crosshair"


def parse_color(text):
    value = text.strip().lstrip("#")
    if len(value) != 6 or any(c not in "0123456789abcdefABCDEF" for c in value):
        sys.exit(f"crosshair: color must be RRGGBB, got {text!r}")
    return tuple(int(value[i : i + 2], 16) / 255 for i in (0, 2, 4))


def parse_args():
    parser = argparse.ArgumentParser(description="Center-screen crosshair overlay")
    parser.add_argument("--monitor", action="append", default=[], metavar="NAME")
    parser.add_argument("--all", action="store_true", help="one crosshair on every monitor")
    parser.add_argument("--color", default="6dff4a")
    parser.add_argument("--length", type=int, default=4, help="arm length in pixels")
    parser.add_argument("--gap", type=int, default=1, help="open center, in pixels")
    parser.add_argument("--thick", type=int, default=1, help="stroke width in pixels")
    args = parser.parse_args()
    for name, value, limit in (
        ("length", args.length, 64),
        ("gap", args.gap, 32),
        ("thick", args.thick, 8),
    ):
        if value < 0 or value > limit:
            sys.exit(f"crosshair: {name} must be 0-{limit}")
    if args.thick < 1:
        sys.exit("crosshair: thick must be at least 1")
    args.color = parse_color(args.color)
    return args


def claim_pidfile():
    path = os.environ.get("CROSSHAIR_PIDFILE")
    if not path:
        return
    fd = os.open(path, os.O_CREAT | os.O_RDWR, 0o644)
    try:
        import fcntl

        fcntl.flock(fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        sys.exit(0)
    os.ftruncate(fd, 0)
    os.write(fd, str(os.getpid()).encode())

    def release():
        try:
            if os.path.exists(path) and open(path).read().strip() == str(os.getpid()):
                os.unlink(path)
        except OSError:
            pass

    atexit.register(release)


def monitor_name(monitor):
    get = getattr(monitor, "get_connector", None)
    if get is None:
        return None
    return get()


def selected_monitors(wanted, every):
    display = Gdk.Display.get_default()
    model = display.get_monitors()
    found = []
    for index in range(model.get_n_items()):
        monitor = model.get_item(index)
        found.append(monitor)
    if every or not wanted:
        return found if every else [None]
    by_name = {monitor_name(monitor): monitor for monitor in found}
    chosen = []
    for name in wanted:
        monitor = by_name.get(name)
        if monitor is None:
            known = ", ".join(n for n in by_name if n) or "none"
            sys.exit(f"crosshair: no monitor named {name!r} (have {known})")
        chosen.append(monitor)
    return chosen


def make_window(app, monitor, args):
    # Odd size so one pixel is the true center. Outline needs one extra pixel.
    size = 2 * (args.gap + args.length + args.thick + 1) + 1

    window = Gtk.ApplicationWindow(application=app)
    window.set_decorated(False)
    window.set_resizable(False)
    window.set_default_size(size, size)

    LayerShell.init_for_window(window)
    LayerShell.set_layer(window, LayerShell.Layer.OVERLAY)
    LayerShell.set_namespace(window, NAMESPACE)
    LayerShell.set_keyboard_mode(window, LayerShell.KeyboardMode.NONE)
    # -1 keeps the mark on the real screen center, ignoring bar exclusive zones.
    LayerShell.set_exclusive_zone(window, -1)
    if monitor is not None:
        LayerShell.set_monitor(window, monitor)

    area = Gtk.DrawingArea()
    area.set_content_width(size)
    area.set_content_height(size)
    area.set_draw_func(lambda _area, cr, w, h: draw(cr, w, h, args))
    window.set_child(area)

    def pass_clicks(widget):
        surface = widget.get_surface()
        if surface is None:
            return False
        surface.set_input_region(cairo.Region())
        return False

    window.connect("realize", pass_clicks)
    window.present()
    if window.get_surface() is None:
        sys.exit("crosshair: overlay surface was not created")
    pass_clicks(window)


def draw(cr, width, height, args):
    # Filled rectangles, not strokes. A stroked line sits on the top-left of
    # its center and leaves the bottom and right arms a pixel further out.
    cr.set_antialias(cairo.ANTIALIAS_NONE)
    thick = args.thick
    gap = args.gap
    length = args.length
    cx = width // 2
    cy = height // 2
    ox = cx - thick // 2
    oy = cy - thick // 2
    red, green, blue = args.color

    arms = (
        (ox - gap - length, oy, length, thick),
        (ox + thick + gap, oy, length, thick),
        (ox, oy - gap - length, thick, length),
        (ox, oy + thick + gap, thick, length),
    )

    def fill(x, y, w, h, rgba):
        cr.set_source_rgba(*rgba)
        cr.rectangle(x, y, w, h)
        cr.fill()

    for x, y, w, h in arms:
        if w > h:
            fill(x, y - 1, w, 1, (0, 0, 0, 1))
            fill(x, y + h, w, 1, (0, 0, 0, 1))
        else:
            fill(x - 1, y, 1, h, (0, 0, 0, 1))
            fill(x + w, y, 1, h, (0, 0, 0, 1))
        fill(x, y, w, h, (red, green, blue, 1))


def load_css():
    provider = Gtk.CssProvider()
    css = "window, drawingarea { background-color: transparent; }"
    if hasattr(provider, "load_from_string"):
        provider.load_from_string(css)
    else:
        provider.load_from_data(css.encode())
    Gtk.StyleContext.add_provider_for_display(
        Gdk.Display.get_default(),
        provider,
        Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION,
    )


def main():
    args = parse_args()
    claim_pidfile()
    app = Gtk.Application(
        application_id="xl.icedtea.crosshair",
        flags=Gio.ApplicationFlags.NON_UNIQUE,
    )

    def on_activate(application):
        load_css()
        for monitor in selected_monitors(args.monitor, args.all):
            make_window(application, monitor, args)

    def quit_app():
        app.quit()
        return GLib.SOURCE_REMOVE

    GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGTERM, quit_app)
    GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGINT, quit_app)
    app.connect("activate", on_activate)
    app.run(None)


if __name__ == "__main__":
    main()
