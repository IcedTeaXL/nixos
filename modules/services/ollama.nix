{ ... }:
{
  # Local coding model for the RX 7900 XT (20 GB). The desktop already
  # occupies about 2 GB, so the server caps context and keeps the KV cache
  # in q8. HIP device 0 is the 7900 XT; device 1 is the Raphael iGPU.
  flake.nixosModules.ollama =
    { pkgs, lib, ... }:
    {
      services.ollama = {
        enable = true;
        package = pkgs.ollama-rocm;
        modelsDir = "/home/icedtea/.local/share/ollama/models";
        environmentVariables = {
          HIP_VISIBLE_DEVICES = "0";
          OLLAMA_FLASH_ATTENTION = "1";
          OLLAMA_KV_CACHE_TYPE = "q8_0";
          OLLAMA_CONTEXT_LENGTH = "8192";
          OLLAMA_GPU_OVERHEAD = "536870912";
          OLLAMA_KEEP_ALIVE = "30m";
        };
      };

      users.users.icedtea.extraGroups = [
        "render"
        "video"
      ];

      systemd.services.ollama.serviceConfig = {
        # The models live in a mode-700 home directory, and ROCm needs the real
        # /dev/kfd plus JIT-writable pages.
        DynamicUser = lib.mkForce false;
        User = lib.mkForce "icedtea";
        Group = lib.mkForce "users";
        ProtectHome = lib.mkForce false;
        PrivateUsers = lib.mkForce false;
        MemoryDenyWriteExecute = lib.mkForce false;
      };
    };
}
