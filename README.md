# Tmux 配置

这是一份针对 **Tmux** 的自用配置方案。方案采用 **手动管理** 的方式安装/更新/卸载插件, 并借助自定义脚本提供额外功能。

方案提供以下功能：

- Capttuccin 主题
- 使用 `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` 实现窗口内面板间切换, 支持在 Neovim 和面板间自由跳转
- 能够在状态栏中显示 `会话名称` / `主机名` / `主机 IP 地址` / `CPU 使用率` / `内存使用率` 及 `日期和时间`

## 依赖需求

系统依赖(以 Ubuntu 26.04 为例):

1. `tmux`
2. `git`
3. `sysstat`
4. `procps`

运行以下命令安装依赖:

```sh
sudo apt install git sysstat procps tmux
```

Tmux 扩展依赖:

1. `Catppuccin`
2. `tmux-sensible`
3. `tmux-cpu`
4. `vim-tmux-navigator`

运行以下命令安装扩展依赖:

```sh

# 创建扩展目录

mkdir -p ~/.config/tmux/plugins

# 安装 Capttuccin
git clone --depth 1 --branch v2.3.2 \
    https://github.com/catppuccin/tmux.git \
    ~/.config/tmux/plugins/catppuccin/tmux

# 安装 tmux-sensible
git clone --depth 1 \
    https://github.com/tmux-plugins/tmux-sensible.git \
    ~/.config/tmux/plugins/tmux-sensible

# 安装 tmux-cpu
git clone --depth 1 \
    https://github.com/tmux-plugins/tmux-cpu \
    ~/.config/tmux/plugins/tmux-cpu

# 安装 vim-tmux-navigator
git clone --depth 1 \
    https://github.com/christoomey/vim-tmux-navigator.git \
    ~/.config/tmux/plugins/vim-tmux-navigator

```

> ⚠️ 注意:
>
> `vim-tmux-navigator` 需要搭配 Neovim 插件 `christoomey/vim-tmux-navigator` 才能实现 Tmux 与 Neovim 间的自由跳转。
