{pkgs-unstable, ...}: {
  services.ollama = {
    enable = true;

    # Build CUDA support only for the RTX 3080 Ti (Ampere).
    package = pkgs-unstable.ollama-cuda.override {
      cudaArches = ["sm_86"];
    };
  };
}
