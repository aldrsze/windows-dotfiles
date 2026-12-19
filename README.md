# Windows config

My Windows configs for Windows Terminal, PowerShell 7, Oh My Posh and
VSCodium, plus the scripts that put them in place.

## Install

```powershell
irm https://raw.githubusercontent.com/aldrsze/windows-dotfiles/main/scripts/windows-packages.ps1 | iex
irm https://raw.githubusercontent.com/aldrsze/windows-dotfiles/main/scripts/windows-setup.ps1 | iex
```

Both are safe to run twice. Anything they replace is copied to `<name>.bak`
first. Restart the terminal when they finish.

Vim and Neovim configs live in their own repos, `vim-config` and `nvim-config`.

## Layout

```
windows-terminal/  settings.json
powershell/        pwsh and Windows PowerShell 5.1 profiles
ohmyposh/          arch.omp.json prompt
vscodium/          user/settings.json
scripts/           windows-packages.ps1, windows-setup.ps1
packages.md        versions installed on this machine
```

## Config

- Windows Terminal: JetBrainsMono Nerd Font, PowerShell 7 as the default
  profile, acrylic background at 80% opacity, tabs and title bar hidden
- PowerShell 7: PSReadLine history predictions, PSCompletions Tab menus,
  `eza` as `ls`, `zoxide` for `z <folder>` jumps
- Oh My Posh prompt: user@host, path, git branch with dirty markers, `>` turns
  red after a failed command
- Windows PowerShell 5.1 gets the same profile minus `eza`
- PSCompletions adds Tab menus for git, winget, oh-my-posh, eza, fd, rg, bat,
  fzf, zoxide, gh, delta, dotnet, pwsh, opencode and wt
- VSCodium settings: the Linux settings plus two Windows-only keys

The package script also installs six tools:

| Tool | Use |
| --- | --- |
| `tldr` | Short examples instead of full manual pages |
| `bat` | Read files with colours and line numbers |
| `delta` | Readable diffs, set as git's pager |
| `fzf` | Fuzzy find among lists and files |
| `zoxide` | Jump to folders you have visited before |
| `gh` | Issues and pull requests from the terminal |
