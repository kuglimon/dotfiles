{ inputs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      aisabox = final.callPackage ../pkgs/aisabox { };

      # See the llm-agents input in flake.nix
      claude-code = inputs.llm-agents.packages.${final.stdenv.hostPlatform.system}.claude-code;

      vimPlugins = prev.vimPlugins.extend (
        _vfinal: _vprev: {
          presenterm-nvim = final.callPackage ../pkgs/presenterm-nvim { };
        }
      );

      # See the nixos-shell input in flake.nix
      nixos-shell = inputs.nixos-shell.packages.${final.stdenv.hostPlatform.system}.nixos-shell;
    })
  ];
}
