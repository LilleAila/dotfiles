{ lib, ... }: {
  flake.modules.nixos.llama-cpp =
    { pkgs, config, ... }:
    let
      cfg = config.settings.llama-cpp;
    in
    {
      options.settings.llama-cpp = {
        enable = lib.mkEnableOption "llama-cpp";
      };

      config = lib.mkIf cfg.enable {
        hm = {
          programs.aichat = {
            enable = true;
            settings = {
              model = "llama-swap";
              repl_prelude = "session:default";
              save_session = true;
              compress_threshold = 4000;
              clients = [
                {
                  type = "openai-compatible";
                  name = "llama-swap";
                  api_base = "http://localhost:${toString config.services.llama-swap.port}/v1";
                  models = map (name: { inherit name; }) (lib.attrNames config.services.llama-swap.settings.models);
                }
              ];
            };
          };

          programs.aider-chat = {
            enable = true;
            settings = {
              openai-api-base = "http://localhost:${toString config.services.llama-swap.port}/v1";
              openai-api-key = "none";
              model = "openai/gpt-oss-20b";

              map-tokens = 1024;
              cache-prompts = true;
              auto-commits = true;
              dirty-commits = true;

              chat-history-file = "${config.user.home}/.local/state/aider/chat-history.md";
              input-history-file = "${config.user.home}/.local/state/aider/input-history";
            };
          };

          home.file.".aider.model.metadata.json".source =
            (pkgs.formats.json { }).generate ".aider.model.metadata.json"
              {
                "openai/gpt-oss-20b" = {
                  max_tokens = 32768;
                  max_input_tokens = 32768;
                  max_output_tokens = 32768;
                  input_cost_per_token = 0.0;
                  output_cost_per_token = 0.0;
                  litellm_provider = "openai";
                  mode = "chat";
                  supports_function_calling = true;
                };
              };
        };

        services.llama-swap =
          let
            llama-server = lib.getExe' pkgs.llama-cpp-vulkan "llama-server";
          in
          rec {
            enable = true;
            port = 8080;

            settings = {
              healthCheckTimeout = 120;
              models = {
                "gpt-oss-20b" = {
                  aliases = [
                    "gpt-oss"
                    "coder"
                  ];
                  ttl = 180;
                  cmd = lib.concatStringsSep " " [
                    "${llama-server}"
                    "--port \${PORT}"
                    "-m /var/lib/llama-models/gpt-oss-20b-GGUF-MXFP4.gguf"
                    "--jinja" # Required for gpt-oss Harmony chat & tool-calling template
                    "-ngl 99" # Offload all 24 layers to the Arc B390 iGPU
                    "-fa on" # Enable Flash Attention
                    "-ctk q8_0" # Quantize K cache to 8-bit
                    "-ctv q8_0" # Quantize V cache to 8-bit
                    "-c 32768" # 32K context (~15.5 GB total footprint; drop to 16384 if tight)
                    "-b 2048" # Logical batch size
                    "-ub 512" # Physical micro-batch size to cap peak activation memory
                    "-t 4" # 4 P-cores for token generation
                    "-tb 12" # 4 P-cores + 8 E-cores for prompt processing
                    "--temp 1.0" # OpenAI recommended sampling for gpt-oss
                    "--top-p 1.0"
                    "--top-k 0"
                    "-lm none" # Replaced deprecated --no-mmap in newer llama-cpp
                  ];
                };

                "qwen4-35b" = {
                  aliases = [
                    "qwen4"
                  ];
                  ttl = 180;
                  cmd = lib.concatStringsSep " " [
                    "${llama-server}"
                    "--port \${PORT}"
                    "-m /var/lib/llama-models/Qwen4-35B-A3B-IQ4_XS.gguf"
                    "--jinja" # Use embedded Qwen4 chat/tool template
                    "-ngl 99" # Offload layers to the Arc B390 iGPU
                    "-fa on" # Enable Flash Attention
                    "-ctk q8_0" # Quantize K cache to 8-bit to save memory
                    "-ctv q8_0" # Quantize V cache to 8-bit
                    "-c 32768" # 32K context for coding agents (drop to 16384 if RAM gets tight)
                    "-b 2048" # Logical batch size for prompt/codebase ingestion
                    "-ub 512" # Physical micro-batch size to cap peak compute buffer RAM
                    "-t 4" # 4 P-cores for token generation
                    "-tb 12" # 4 P-cores + 8 E-cores for prompt processing
                    "-lm none" # Pin weights in unified memory instead of paging from disk
                  ];
                };

                "qwen3.5-9b" = {
                  aliases = [
                    "qwen3.5"
                    "qwen9b"
                  ];
                  ttl = 300;
                  cmd = lib.concatStringsSep " " [
                    "${llama-server}"
                    "--port \${PORT}"
                    "-m /var/lib/llama-models/Qwen3.5-9B-Q4_K_M.gguf"
                    "--jinja" # Use embedded Qwen3.5 chat/tool template
                    "-ngl 99" # Offload all layers to the Arc B390 iGPU
                    "-fa on" # Enable Flash Attention
                    "-ctk q8_0" # Quantize K cache to 8-bit to save memory
                    "-ctv q8_0" # Quantize V cache to 8-bit
                    "-c 65536" # 64K context window (fits comfortably with 9B weights on 32GB)
                    "-b 2048" # Logical batch size for prompt/codebase ingestion
                    "-ub 512" # Physical micro-batch size to cap peak compute buffer RAM
                    "-t 4" # 4 P-cores for token generation
                    "-tb 12" # 4 P-cores + 8 E-cores for prompt processing
                    "-lm none" # Pin weights in unified memory instead of paging from disk
                  ];
                };

                "borealis2" = {
                  aliases = [
                    "borealis"
                    "norsk"
                  ];
                  ttl = 180;
                  # Command was ai generated, idk what all the params do
                  cmd = lib.concatStringsSep " " [
                    "${llama-server}"
                    "--port \${PORT}"
                    "-m /var/lib/llama-models/borealis2-26b-a4b-preview-Q3_K_M.gguf"
                    "--jinja" # Uses the embedded Gemma 4 chat template
                    "-ngl 99" # Offload all layers to the Arc B390 iGPU
                    "-fa on" # Enable Flash Attention
                    "-ctk q8_0" # Quantize K cache to 8-bit to stay under 16GB RAM
                    "-ctv q8_0" # Quantize V cache to 8-bit
                    "-c 32768" # 32K context window (drop to 16384 if RAM is tight)
                    "-t 4" # 4 P-cores for generation
                    "-tb 12" # 4 P-cores + 8 E-cores for prompt processing
                    "-lm none" # Pin weights directly in unified memory
                  ];
                };

                "borealis-4b" = {
                  aliases = [
                    "borealis-fast"
                    "norsk-fast"
                  ];
                  ttl = 300;
                  cmd = lib.concatStringsSep " " [
                    "${llama-server}"
                    "--port \${PORT}"
                    "-m /var/lib/llama-models/borealis-4b-Q6_K.gguf"
                    "--jinja" # Uses the embedded Gemma 3 chat template
                    "-ngl 99" # Offload all layers to the Arc B390 iGPU
                    "-fa on" # Enable Flash Attention
                    "-ctk q8_0" # Keep KV cache compact
                    "-ctv q8_0"
                    # "-c 32768" # context
                    "-c 131072" # max supported context for this model
                    "-t 4" # 4 P-cores for token generation
                    "-tb 6" # Fewer prompt threads so all 12 cores don't spike heat/fans
                    "-lm none"
                  ];
                };
              };
            };
          };

        environment.systemPackages = with pkgs; [
          llama-cpp-vulkan
        ];

        systemd.services.llama-swap = {
          environment = {
            # XDG_CACHE_HOME = "/var/cache/llama-swap-mesa";
            MESA_SHADER_CACHE_DIR = "/var/cache/llama-swap-mesa";
            VK_ICD_FILENAMES = "/run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json";
            VK_DRIVER_FILES = "/run/opengl-driver/share/vulkan/icd.d/intel_icd.x86_64.json";
            LD_LIBRARY_PATH = "/run/opengl-driver/lib";
          };
          serviceConfig = {
            privateDevices = lib.mkForce false;
            SupplementaryGroups = [
              "video"
              "render"
            ];
            DeviceAllow = [
              "/dev/dri rw"
              "char-drm rw"
            ];
          };
        };

        settings.persist = {
          home.cache = [
            ".cache/llama.cpp"
            ".cache/huggingface"
            ".config/aichat"
            ".local/state/aider"
          ];
          root.directories = [
            "/var/lib/llama-cpp"
            "/var/lib/llama-models"
            "/var/lib/llama-swap"
            "/var/cache/llama-swap-mesa"
          ];
        };
      };
    };
}
