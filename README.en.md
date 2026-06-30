# Oh My Zsh Plugin Collection

This is a collection repository that gathers multiple practical Oh My Zsh plugins, including custom plugins and commonly used third-party plugins.

## Included Plugins

### Custom Plugins

| Plugin | Description |
|--------|-------------|
| `example` | Example plugin for reference and learning plugin development standards |
| `ghproxy` | GitHub proxy plugin |
| `opencode` | OpenCode-related plugin |

### Third-party Plugins

| Plugin | Description |
|--------|-------------|
| `zsh-autosuggestions` | Command auto-suggestion plugin that provides intelligent completion suggestions based on command history |
| `zsh-syntax-highlighting` | Command syntax highlighting plugin that highlights syntax of entered commands |

## Installation Methods

### Install via Oh My Zsh

Copy the plugins to the `~/.oh-my-zsh/custom/plugins/` directory:

```bash
# Clone plugins into the custom plugins directory
git clone https://gitee.com/pollyduan/ohmyzsh-plugins.git ~/oh-my-zsh/custom/plugins/my-plugins
```

Then enable the plugins in your `.zshrc` file:

```bash
plugins=(git zsh-autosuggestions zsh-syntax-highlighting ghproxy opencode)
```

### Install via Plugin Managers

#### Antigen

```bash
antigen bundle zsh-users/zsh-autosuggestions
antigen bundle zsh-users/zsh-syntax-highlighting
```

#### Zinit

```bash
zinit light zsh-users/zsh-autosuggestions
zinit light zsh-users/zsh-syntax-highlighting
```

## Plugin Descriptions

### zsh-autosuggestions

An intelligent command suggestion plugin that automatically suggests commands based on your history. By default, use `Ctrl + F` to accept suggestions.

Key features:
- Intelligent suggestions based on command history
- Support for multiple suggestion strategies
- Customizable highlight styles
- Supports asynchronous mode

### zsh-syntax-highlighting

A command syntax highlighting plugin that provides real-time syntax highlighting for Shell commands.

Key features:
- Command syntax highlighting
- Path highlighting
- Option highlighting
- Customizable highlight styles

### ghproxy

A GitHub proxy plugin that provides proxy access to GitHub resources.

### opencode

Plugins related to the OpenCode platform.

## Related Links

- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

## Recommended Official Plugins

The following plugins are from the official Oh My Zsh repository and are highly recommended:

| Plugin | Description |
|--------|-------------|
| `sudo` | When viewing command history, double-tap `Esc` on a command to automatically prepend `sudo` and re-execute it |
| `extract` | Provides a unified extraction command `x` or `extract`, supporting tar, gz, zip, rar, 7z, and other common formats; all archives are extracted to the current directory |
| `z` | Smart directory jump plugin that tracks visited directories, allowing fast `cd` with partial path input |
| `tmux` | Provides tmux shortcut key enhancements |

## License

Each plugin is licensed under its respective license. Please refer to the LICENSE file in each plugin's directory for details.