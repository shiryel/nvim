# Nixos Neovim Config

Configure with:
```nix
{
  inputs = {
    neovim.url = "github:shiryel/nvim/master";
  };

  outputs = { self, nixpkgs, ... }@inputs: {
    nixosConfigurations.default =
      nixpkgs.lib.nixosSystem {
        modules = [
          # YOUR OTHER MODULES
        ]
        ++ inputs.neovim.nixosModules.neovim;
      };
  };
}
```

### Keyboard Shortcuts

`<leader>` -> `<space>`

#### Base

| Shortcut           | Action                                  | Mode |
|--------------------|-----------------------------------------|------|
| `<leader>y`        | copy selected text to system clipboard  | n, v |
| `<leader>p`        | paste selected text to system clipboard | n, v |
| `<leader><leader>` | nohlsearch                              | n    |
| `<c-b>`            | next buffer                             | n    |
| `<c-s-b>`          | previous buffer                         | n    |
| `<tab>`            | next tab                                | n    |
| `<s-tab>`          | previous tab                            | n    |
| `<c-left>`         | navigate left                           | n    |
| `<c-right>`        | navigate right                          | n    |
| `<c-up>`           | navigate up                             | n    |
| `<c-down>`         | navigate down                           | n    |
| `<c-tab>`          | tabs to spaces                          | n    |
| `<c-f>`            | format                                  | n, v |
| `<c-r>`            | paste register                          | t    |
| `<leader>e`        | ranger: open                            | n    |
| `ov`               | ranger: open in vsplit                  | t    |
| `oh`               | ranger: open in split                   | t    |
| `ot`               | ranger: open in tab                     | t    |
| `or`               | ranger: open with rifle                 | t    |
| `<leader>ob`       | open buffers                            | n    |
| `<leader>f`        | find or fd on a path                    | n    |
| `<leader>of`       | opened files history                    | n    |
| `<leader>ot`       | open tabs                               | n    |
| `<leader>a`        | search all project lines                | n    |
| `<leader>A`        | search history                          | n    |
| `<leader>s`        | live grep current project               | n    |
| `<leader>S`        | live grep continue last search          | n    |
| `<leader>q`        | quickfix list                           | n    |
| `<leader>Q`        | quickfix stack                          | n    |
| `<leader>l`        | location list                           | n    |
| `<leader>L`        | location stack                          | n    |
| `<leader>oo`       | jumps                                   | n    |
| `<leader>"`        | registers                               | n    |
| `<leader>k`        | keymaps                                 | n    |
| `<leader>:`        | commands history                        | n    |
| `<leader>/`        | search history                          | n    |
| `<leader>'`        | marks                                   | n    |
| `<c-v>`            | fzf: open in vsplit                     | t    |
| `<c-s>`            | fzf: open in split                      | t    |
| `<c-t>`            | fzf: open in tab                        | t    |
| `<a-q>`            | fzf: send selection to quickfix         | t    |
| `<leader>?`        | code actions                            | n    |
| `<leader>gc`       | changelist                              | n    |
| `<leader>ga`       | git commit log (project)                | n    |
| `<leader>gb`       | git commit log (buffer)                 | n    |
| `<leader>gt`       | git branches                            | n    |
| `<leader>gs`       | git status                              | n    |
| `<leader>gS`       | git stash                               | n    |
| `ga`               | go-to any LSP location (combined view)  | n    |
| `gd`               | go to definition                        | n    |
| `gD`               | go to declaration                       | n    |
| `grt`              | go to type definition (nvim)            | n    |
| `grr`              | list references to symbol               | n    |
| `gO`               | list document symbols (nvim)            | n    |
| `<leader>i`        | list symbol's implementations           | n    |
| `<leader>r`        | rename all references                   | n    |
| `<leader>h`        | show symbol info                        | n    |
| `<leader>H`        | show symbol signature                   | n    |
| `<c-s>`            | show symbol signature (nvim)            | i    |
| `<leader>wa`       | add workspace folder                    | n    |
| `<leader>wl`       | list workspace folders                  | n    |
| `<leader>wd`       | remove workspace folder                 | n    |
| `<leader>ws`       | list symbols on workspace               | n    |
| `<leader>dd`       | list buffer diagnostics                 | n    |
| `<leader>dq`       | diagnostics to location list            | n    |
| `<leader>dh`       | toggle buffer diagnostics               | n    |
| `]d`               | next diagnostic                         | n    |
| `[d`               | previous diagnostic                     | n    |
| `gcc`              | toggle comment (nvim)                   | n    |
| `gc`               | toggle comment (nvim)                   | v    |
| `]q`               | next quickfix item (nvim)               | n    |
| `[q`               | previous quickfix item (nvim)           | n    |
| `gx`               | open URL or path under cursor (nvim)    | n    |
| `zi`               | toggle folding (nvim)                   | n    |
| `z=`               | spelling suggestions (nvim)             | n    |
| `zg`               | mark word as good spelling (nvim)       | n    |

#### Full

| Shortcut      | Action                                     | Mode |
|---------------|--------------------------------------------|------|
| `<leader>gg`  | Neogit                                     | n    |
| `<leader>gl`  | Neogit log                                 | n    |
| `<leader>gp`  | Neogit push                                | n    |
| `<leader>co`  | diffview: choose the OURS version          | n    |
| `<leader>ct`  | diffview: choose the THEIRS version        | n    |
| `<leader>cb`  | diffview: choose the BASE version          | n    |
| `<leader>ca`  | diffview: choose all versions              | n    |
| `<leader>cd`  | diffview: delete the conflict              | n    |
| `<leader>cn`  | diffview: next conflict                    | n    |
| `<leader>cp`  | diffview: previous conflict                | n    |
| `<leader>gd`  | Diff view toggle                           | n    |
| `<leader>gD`  | Diff view custom toggle                    | n    |
| `<leader>db`  | Toggle breakpoint                          | n    |
| `<leader>dB`  | Set breakpoint                             | n    |
| `<leader>dr`  | Repl open                                  | n    |
| `<leader>dl`  | Run last                                   | n    |
| `<leader>dsl` | Set log point message                      | n    |
| `<leader>dsc` | Set breakpoint condition                   | n    |
| `<leader>dn`  | Continue                                   | n    |
| `<leader>de`  | Step over                                  | n    |
| `<F3>`        | Step over                                  | n    |
| `<leader>di`  | Step into                                  | n    |
| `<F4>`        | Step into                                  | n    |
| `<leader>do`  | Step out                                   | n    |
| `<F5>`        | Step out                                   | n    |
| `<leader>duh` | Widgets (hover)                            | n    |
| `<leader>dup` | Widgets (preview)                          | n    |
| `<leader>duf` | Widgets Frames                             | n    |
| `<leader>dus` | Widgets Scopes                             | n    |
| `<leader>dui` | DAP UI toggle                              | n    |
| `<leader>dur` | DAP UI reset                               | n    |
| `<leader>due` | DAP UI eval                                | n    |
| `<leader>C`   | pick color                                 | n    |
| `<c-a>`       | spelunk: add to list                       | n    |
| `<c-s>`       | spelunk: toggle list                       | n    |
| `<c-t>`       | spelunk: previous bookmark                 | n    |
| `<leader>bf`  | spelunk: find bookmarks                    | n    |
| `<leader>bc`  | spelunk: find bookmarks in current stack   | n    |
| `<leader>bd`  | spelunk: delete bookmark on current line   | n    |
| `<leader>A`   | toggle aerial                              | n    |
| `[[`          | aerial: prev                               | n    |
| `]]`          | aerial: next                               | n    |
| `<leader>tt`  | codecompanion: toggle chat                 | n    |
| `<leader>tT`  | codecompanion: actions                     | n    |
| `<leader>ta`  | codecompanion: chat prompt                 | n    |
| `<leader>ti`  | codecompanion: inline prompt               | nv   |
| `<leader>ta`  | codecompanion: add selection to chat       | v    |
| `<leader>ts`  | codecompanion: send message (in chat)      | n    |
| `<c-s>`       | codecompanion: send message (in chat)      | i    |
| `<c-h>`       | tmux: navigate left                        | n    |
| `<c-j>`       | tmux: navigate down                        | n    |
| `<c-k>`       | tmux: navigate up                          | n    |
| `<c-l>`       | tmux: navigate right                       | n    |
| `<a-h/j/k/l>` | tmux: resize pane                          | n    |
| `<leader>oa`  | org agenda                                 | n    |
| `<leader>oc`  | org capture                                | n    |
| `<cr>`        | completion: accept                         | i, c |
| `<c-n>`       | completion: next item                      | i, c |
| `<c-p>`       | completion: previous item                  | i, c |
| `<c-e>`       | completion: close menu                     | i, c |
| `<c-tab>`     | completion: open menu                      | i    |
| `<c-space>`   | completion: open snippets                  | i    |
| `<c-up>`      | completion: scroll documentation up        | i    |
| `<c-down>`    | completion: scroll documentation down      | i    |
| `<tab>`       | snippet: next placeholder                  | i    |
| `<s-tab>`     | snippet: previous placeholder              | i    |

## Messages

- On basic config: `:messages`
- On full config: `:NoiceAll`

## Example of how to add your own plugin

```nix
  nvim-focus = prev.vimUtils.buildVimPlugin {
    pname = "focus-nvim";
    version = "git";
    src = prev.fetchFromGitHub {
      owner = "nvim-focus";
      repo = "focus.nvim";
      rev = "31f41d91b6b331faa07f0a513adcbc37087d028d";
      sha256 = "sha256-IOMhyplEyLEPJ/oXFjOfs7uXY52AcVrSZuHV7t4NeUE=";
    };
  };
```
