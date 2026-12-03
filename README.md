# Zsh Development Environment Setup

A Bash installer for setting up a consistent Zsh development environment.

## Included

- Zsh
- Starship
- Catppuccin Mocha prompt
- fzf searchable command history
- Zsh autosuggestions
- Zsh syntax highlighting
- tmux
- Persistent command history

## Requirements

This setup is designed primarily for:

- WSL running Ubuntu
- Debian/Ubuntu-based Linux environments
- A user account with `sudo` access

> [!IMPORTANT]
> The installer includes a WSL environment check by default.
>
> If you are installing on a standard Linux system, review `setup.sh` and comment out the WSL environment check before running it.
>
> The installer intentionally exits if the expected environment is not detected.

## Installation

Clone the repository:

```bash
git clone <repository-url>
cd <repository-directory>
```

Make the installer executable:

```bash
chmod +x setup.sh
```

Run the installer:

```bash
./setup.sh
```

> [!WARNING]
> Do **not** run the entire installer with `sudo`.
>
> Run it as your normal user. The script will request `sudo` privileges for individual commands that require them.

After installation, close and reopen your terminal.

Verify Zsh is your shell:

```bash
echo $SHELL
```

Expected output should be similar to:

```text
/usr/bin/zsh
```

## Terminal Font

### Recommended: Nerd Font

The included Starship configuration uses symbols designed for a Nerd Font.

The recommended font is:

```text
JetBrainsMono Nerd Font
```

If VS Code is running on Windows with WSL, install the font on **Windows**, not inside WSL. Windows VS Code is responsible for rendering the terminal.

> [!NOTE]
> Installing additional fonts may require administrator or IT approval on a managed workstation.
>
> I had to get permission from IT before installing a Nerd Font on my work computer.

After installing the font, restart VS Code.

Open VS Code Settings with:

```text
Ctrl+,
```

Search for:

```text
Terminal Integrated Font Family
```

Set it to:

```text
JetBrainsMono Nerd Font
```

Alternatively, add this to your VS Code User `settings.json`:

```json
{
    "terminal.integrated.fontFamily": "JetBrainsMono Nerd Font"
}
```

### If a Nerd Font Cannot Be Installed

The shell configuration will still work without a Nerd Font.

For Windows/VS Code, try:

```text
Cascadia Mono
```

If Cascadia Mono is unavailable:

```text
Consolas
```

For example:

```json
{
    "terminal.integrated.fontFamily": "Cascadia Mono"
}
```

> [!NOTE]
> Some Powerline and Nerd Font symbols may not render correctly without a Nerd Font. This affects the appearance of the prompt, not the functionality of Zsh, Starship, fzf, or tmux.

## Zsh History

Command history is stored in:

```text
~/.zsh_history
```

The included configuration retains up to 50,000 commands.

Press:

```text
Ctrl+R
```

to search your command history interactively using fzf.

## Zsh Autosuggestions

Previously used commands are suggested automatically as you type.

Press the **Right Arrow** key to accept the current suggestion.

## Starship and Catppuccin Mocha

The Starship configuration is included with this repository:

```text
config/starship.toml
```

During installation it is copied to:

```text
~/.config/starship.toml
```

The included configuration is based on the Catppuccin Mocha Powerline theme.

Starship is initialized from `~/.zshrc` with:

```zsh
eval "$(starship init zsh)"
```

Because `starship.toml` is already included in the repository, you **do not** need to generate or download the Catppuccin preset separately.

## Repository Structure

```text
zsh-setup/
├── setup.sh
├── config/
│   ├── zshrc
│   ├── starship.toml
│   └── tmux.conf
└── README.md
```

The installer maps the configuration files as follows:

```text
config/zshrc
    → ~/.zshrc

config/starship.toml
    → ~/.config/starship.toml

config/tmux.conf
    → ~/.tmux.conf
```

## Existing Configuration

Existing configuration files are backed up before being replaced.

Timestamped backups prevent a later run of `setup.sh` from overwriting an earlier backup.

Examples:

```text
~/.zshrc.bak.20261203-153500
~/.tmux.conf.bak.20261203-153500
~/.config/starship.toml.bak.20261203-153500
```

## Restoring Previous Configuration

To restore an earlier configuration, copy the appropriate timestamped backup over the installed file.

For example:

```bash
cp ~/.zshrc.bak.<timestamp> ~/.zshrc
```

Then start a new shell session.



