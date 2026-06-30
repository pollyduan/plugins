# Oh My Zsh 插件集合

这是一个收录了多个实用 Oh My Zsh 插件的集合仓库，包含自定义插件以及常用的第三方插件。

## 包含的插件

### 自定义插件

| 插件 | 描述 |
|------|------|
| `example` | 示例插件，用于参考学习插件编写规范 |
| `ghproxy` | GitHub 代理插件 |
| `opencode` | OpenCode 相关插件 |

### 第三方插件

| 插件 | 描述 |
|------|------|
| `zsh-autosuggestions` | 命令自动建议插件，根据历史命令提供智能补全建议 |
| `zsh-syntax-highlighting` | 命令语法高亮插件，对输入的命令进行语法高亮显示 |

## 安装方法

### 使用 Oh My Zsh 安装

将插件复制到 `~/.oh-my-zsh/custom/plugins/` 目录下：

```bash
# 克隆插件到自定义插件目录
git clone https://gitee.com/pollyduan/ohmyzsh-plugins.git ~/oh-my-zsh/custom/plugins/my-plugins
```

然后在 `.zshrc` 中启用插件：

```bash
plugins=(git zsh-autosuggestions zsh-syntax-highlighting ghproxy opencode)
```

### 使用插件管理器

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

## 插件说明

### zsh-autosuggestions

智能命令建议插件，会根据你的命令历史自动提供建议。默认使用 `Ctrl + F` 键接受建议。

主要特性：
- 基于历史命令的智能建议
- 支持多种建议策略
- 可自定义高亮样式
- 支持异步模式

### zsh-syntax-highlighting

命令语法高亮插件，对输入的 Shell 命令进行实时语法高亮。

主要特性：
- 命令语法高亮
- 路径高亮
- 选项高亮
- 可自定义高亮样式

### ghproxy

GitHub 代理插件，提供 GitHub 资源的代理访问。

### opencode

OpenCode 平台相关插件。

## 相关链接

- [Oh My Zsh](https://github.com/ohmyzsh/ohmyzsh)
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting)

## 推荐官方优秀插件

以下插件来自 Oh My Zsh 官方仓库，功能实用，推荐安装使用：

| 插件 | 描述 |
|------|------|
| `sudo` | 在命令历史中选中普通命令，双击 `Esc` 即可自动在命令前添加 `sudo` 重新执行 |
| `extract` | 提供统一的解压命令 `x` 或 `extract`，支持 tar、gz、zip、rar、7z 等常见格式，所有压缩文件都自动解压到当前目录 |
| `z` | 智能目录跳转插件，记录访问历史，输入部分路径即可快速 cd 到目标目录 |
| `tmux` | 提供 tmux 快捷键增强|

## 许可证

各插件采用其各自的许可证。详情请参阅各插件目录下的 LICENSE 文件。
