final: prev:
let
  # NOTE: plugins should be with the path: /lua/$PLUGIN/init.lua
  # To test plugins locally use the following path: ~/.config/nvim/pack/$ANY/start/$PLUGIN/lua/$PLUGIN/init.lua

  mkSelfPlugin = name: final.vimUtils.buildVimPlugin {
    pname = name;
    version = "builtin";
    src = ./plugins/${name};
    preInstall = ''
      mkdir -p $out/lua/${name}
    '';
    path = "lua/${name}";
    doCheck = false;
  };

  _nvim-macros = prev.vimUtils.buildVimPlugin {
    pname = "nvim-macros";
    version = "git";
    src = prev.fetchFromGitHub {
      owner = "shiryel";
      repo = "nvim-macros";
      rev = "f29d08ee7844ed6c9552699206e8c977d6936ee4";
      sha256 = "sha256-UDmMx4myoj0hx78C682BKMJ6RE0RQ/ilQatmMPGHtg8=";
    };
  };

  _nvim-lsp-endhints = prev.vimUtils.buildVimPlugin {
    pname = "nvim-lsp-endhints";
    version = "git";
    src = prev.fetchFromGitHub {
      owner = "chrisgrieser";
      repo = "nvim-lsp-endhints";
      rev = "3224a1c1b2fe1b067049764a154d4d727425fa6d";
      sha256 = "sha256-OYINp7BgZ108BnGGAiB9teis9TRIw4C+afX9rvByt2Q=";
    };
  };

  _nvim-spelunk = prev.vimUtils.buildVimPlugin {
    pname = "spelunk.nvim";
    version = "git";
    src = prev.fetchFromGitHub {
      owner = "EvWilson";
      repo = "spelunk.nvim";
      rev = "d951385cdf704ed3185152894f80445147e517f0";
      sha256 = "sha256-8Wi8m3wTsRz8GrgljWE0912N5Oi9pgcwT5iZXH9Rj9M=";
    };
    doCheck = false;
  };

  base_plugins = with final.vimPlugins; [
    # NAVIGATION
    (mkSelfPlugin "ranger")
    fzf-lua

    # LSP
    (mkSelfPlugin "lightbulb")

    # EXTRA
    (mkSelfPlugin "shade")
  ];

  full_plugins = with final.vimPlugins; [
    # THEME
    noice-nvim

    # LLM
    codecompanion-nvim

    # LSP
    aerial-nvim
    nvim-lspconfig # for Lsp* commands only
    #flutter-tools-nvim # sets up dartls + flutter utils

    # COMPLETION
    blink-cmp

    # SNIPPET
    luasnip

    # DEBUGGER
    nvim-dap
    nvim-dap-ui

    # GIT
    neogit
    gitsigns-nvim
    diffview-nvim

    # NAVIGATION
    _nvim-spelunk
    nvim-web-devicons
    #nvim-tree-lua
    #telescope-nvim
    #telescope-fzf-native-nvim
    #telescope-file-browser-nvim

    # EXTRA
    tmux-nvim
    auto-session # alternative: persisted
    mini-nvim
    which-key-nvim
    ccc-nvim
    orgmode
    render-markdown-nvim
    #markview-nvim
    _nvim-macros
    _nvim-lsp-endhints
  ];
in
{
  # NOTE: we pin base plugins for stability and security reasons
  vimPlugins = prev.vimPlugins.extend (vfinal: vprev: {
    # overriding the existing fzf-lua breaks after some time
    fzf-lua = prev.vimUtils.buildVimPlugin {
      pname = "fzf-lua";
      version = "10-02-2026";
      src = prev.fetchFromGitHub {
        owner = "ibhagwan";
        repo = "fzf-lua";
        rev = "eabc3960f3b6748f4d799ab7d5774538b5150f4c";
        sha256 = "sha256-r11aJsR1MDV0RE0QKdodN4hekqGQUuG3GvnIhNIg/bs=";
      };
      doCheck = false;
    };

    diffview-nvim = vprev.diffview-nvim.overrideAttrs (old: {
      version = "git";
      src = prev.fetchFromGitHub {
        owner = "dlyongemallo";
        repo = "diffview-plus.nvim";
        rev = "85618f29e24d19aa03b289eb2037d05f23f866c2";
        sha256 = "sha256-s5Qn6V2NE8PxFsbGGn0mbFQEUql/PN6ZBSLCi4bCxqw=";
      };
      doCheck = false;
    });
  });

  # Fixes Neovide recompiling every update
  neovide = (prev.neovide.override { neovim = prev.neovim; });

  neovim-full = (prev.neovim.override {
    configure = {
      customRC = ''
        lua << EOF
          ${builtins.readFile ./base/theme.lua}
          ${builtins.readFile ./base/configs.lua}
          ${builtins.readFile ./base/plugins.lua}
          ${builtins.readFile ./base/lsp.lua}

          ${builtins.readFile ./full/dap.lua}
          ${builtins.readFile ./full/cmp.lua}
          ${builtins.readFile ./full/plugins.lua}
        EOF
      '';
      packages.myPlugins = {
        # loaded on launch
        start = base_plugins ++ full_plugins ++ [
          # TODO:
          # nvim-treesitter has been archived, maybe change to: https://github.com/romus204/tree-sitter-manager.nvim
          # or build it manually: https://www.reddit.com/r/neovim/comments/1sj1ggo/treesitter_without_nvimtreesitter_a_guide/
          # with: pkgs.tree-sitter.withPlugins (_: pkgs.tree-sitter.allGrammars)
          (final.vimPlugins.nvim-treesitter.withPlugins (_: final.vimPlugins.nvim-treesitter.allGrammars))
        ];
      };
    };
  });

  neovim = (prev.neovim.override {
    configure = {
      # will be passed to the -u option of nvim
      # do `cat .../bin/nvim` to find the `...-init.vim` (after -u) then
      # do a cat on it to see the file loading the plugins
      customRC = ''
        lua << EOF
          ${builtins.readFile ./base/theme.lua}
          ${builtins.readFile ./base/configs.lua}
          ${builtins.readFile ./base/plugins.lua}
          ${builtins.readFile ./base/lsp.lua}
          ${builtins.readFile ./base/cmp.lua}
        EOF
      '';
      # myPlugins can be any name
      packages.myPlugins = {
        # loaded on launch
        start = base_plugins ++ [
          #
          # SYNTAX HIGHLIGHT
          #
          # remove in nvim 0.10 ? (https://github.com/nvim-telescope/telescope.nvim/issues/2498)
          (final.vimPlugins.nvim-treesitter.withPlugins (plugins: with plugins; [
            # common
            tree-sitter-markdown
            tree-sitter-markdown-inline
            # languages
            tree-sitter-elixir
            tree-sitter-heex
            tree-sitter-nix
            tree-sitter-c
            tree-sitter-cpp
            tree-sitter-lua
            tree-sitter-yuck
            # web
            tree-sitter-javascript
            tree-sitter-html
            tree-sitter-css
            # tools
            tree-sitter-dot
            tree-sitter-cmake
            tree-sitter-make
            tree-sitter-dockerfile
            tree-sitter-yaml
            tree-sitter-toml
            tree-sitter-json
          ]))
        ];
        # manually loadable by calling `:packadd $plugin-name`
        opt = [ ];
      };
    };
  });
}
