{
  description = "A warm, muted and minimal colorscheme for Neovim.";

  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) {
        overrides = args.tackOverrides or { };
      };

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems = f:
        inputs.nixpkgs.lib.genAttrs systems (
          system: f (import inputs.nixpkgs { inherit system; })
        );
    in
    {
      packages = forAllSystems (pkgs: {
        default = pkgs.vimUtils.buildVimPlugin {
          pname = "suedez.nvim";
          version = "0.1.0";
          src = self;

          dependencies = [
            pkgs.vimPlugins.mini-nvim
          ];

          meta = {
            description = "Neutral by default. Color by intention.";
            platforms = pkgs.lib.platforms.all;
          };
        };
      });
    };
}
