{
  description = "Neovim config dependencies";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (
      system: let
        pkgs = import nixpkgs {inherit system;};

        nvimDeps = with pkgs; [
          # neovim plugins dependencies
          ripgrep
          gcc
          odin
          nodejs
          go
          elixir
          fd
          tree-sitter

          # lsp packages
          lua-language-server
          nixd
          vscode-langservers-extracted # json, css, html
          bash-language-server
          gopls
          sqls
          templ
          pyright
          jdt-language-server
          typescript-language-server
          rust-analyzer
          taplo
          clang-tools
          # The pinned ols package includes odinfmt but omits the builtin definitions.
          (ols.overrideAttrs {
            postInstall = "cp -r builtin $out/bin/";
          })
          just-lsp
          elixir-ls

          # formatter packages
          gofumpt
          gotools
          alejandra
          stylua
          prettier
          pgformatter
          jq
          shfmt
          ruff
          rustfmt
          clippy
          just
        ];
      in {
        devShells.default = pkgs.mkShell {
          buildInputs = nvimDeps;
        };

        packages.deps = nvimDeps;
      }
    );
}
