{ ... }:
{
  flake.homeModules.crosshair =
    { pkgs, lib, ... }:
    let
      python = pkgs.python3.withPackages (ps: [
        ps.pycairo
        ps.pygobject3
      ]);
      giPackages = with pkgs; [
        cairo
        gdk-pixbuf
        glib
        gobject-introspection
        graphene
        gtk4
        gtk4-layer-shell
        harfbuzz
        pango
      ];
      script = pkgs.writeText "crosshair.py" (builtins.readFile ./crosshair.py);
    in
    {
      home.packages = [
        (pkgs.writeShellScriptBin "crosshair" ''
          set -euo pipefail
          export GDK_BACKEND=wayland
          export GI_TYPELIB_PATH=${
            lib.makeSearchPathOutput "lib" "lib/girepository-1.0" giPackages
          }''${GI_TYPELIB_PATH:+:$GI_TYPELIB_PATH}
          export LD_LIBRARY_PATH=${lib.makeLibraryPath giPackages}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
          export CROSSHAIR_PIDFILE=''${XDG_RUNTIME_DIR:-/tmp}/icedtea-crosshair.pid
          pidfile=$CROSSHAIR_PIDFILE
          log=''${XDG_RUNTIME_DIR:-/tmp}/icedtea-crosshair.log
          jq=${pkgs.jq}/bin/jq
          python=${python}/bin/python3

          running() {
            [[ -f $pidfile ]] || return 1
            local pid
            pid=$(<"$pidfile")
            if [[ -n $pid ]] && kill -0 "$pid" 2>/dev/null; then
              return 0
            fi
            rm -f "$pidfile"
            return 1
          }

          stop() {
            if running; then
              kill "$(<"$pidfile")" 2>/dev/null || true
              local _
              for _ in 1 2 3 4 5 6 7 8 9 10; do
                running || break
                sleep 0.05
              done
              if running; then
                kill -9 "$(<"$pidfile")" 2>/dev/null || true
              fi
            fi
            rm -f "$pidfile"
          }

          start() {
            if running; then
              return 0
            fi
            local -a args=()
            local target=0 a mon
            for a in "$@"; do
              case "$a" in
                --all|--monitor|--monitor=*) target=1 ;;
              esac
            done
            if [[ $target -eq 0 ]] && command -v hyprctl >/dev/null; then
              # Gaming display. Fall back to the focused screen if it is unplugged.
              mon=$(hyprctl monitors -j | "$jq" -r '
                (map(select(.description == "Samsung Electric Company Odyssey G61SH HNAL301050")) | .[0].name)
                // (map(select(.focused)) | .[0].name)
                // empty
              ')
              if [[ -n $mon ]]; then
                args+=(--monitor "$mon")
              fi
            fi
            args+=("$@")
            : >"$log"
            "$python" ${script} "''${args[@]}" >>"$log" 2>&1 &
            disown
            sleep 0.3
            if ! running; then
              echo "crosshair: failed to start. log: $log" >&2
              exit 1
            fi
          }

          cmd=''${1:-toggle}
          case "$cmd" in
            on|off|toggle|start|stop) shift || true ;;
            *) cmd=on ;;
          esac

          case "$cmd" in
            off|stop) stop ;;
            on|start)
              stop
              start "$@"
              ;;
            toggle)
              if running; then stop; else start "$@"; fi
              ;;
          esac
        '')
      ];
    };
}
