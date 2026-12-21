# Tmux 配置

这是一份适用于 **Linux** 和 **macOS** 的个人 [Tmux](https://github.com/tmux/tmux) 配置方案。

基于 [Catppuccin](https://github.com/catppuccin/tmux) 主题，采用手动管理插件的方式，结合自定义状态栏模块和 Shell 脚本，提供统一的跨平台终端工作环境。

## 功能特性

- 使用 Catppuccin Mocha 主题及圆角窗口样式。
- 自定义前缀键、面板拆分及会话、窗口重命名快捷键。
- 支持 Tmux 面板与 Vim / Neovim 窗口之间的快捷导航。
- 根据终端宽度自动显示或隐藏状态栏模块。
- 跨平台获取宿主机 IPv4 地址。
- 实时显示 CPU 和内存使用率，支持高负载颜色提醒。

## 项目结构

```text
~/.config/tmux/
├── tmux.conf               # 主配置
├── dynamic-stat.conf       # 动态状态栏配置
├── modules/                # 自定义状态栏模块
│   └── host-ip.conf        # 宿主机 IPv4 地址模块
├── scripts/                # 自定义脚本
│   └── host-ip.sh          # 获取宿主机 IPv4 地址
└── plugins/                # 手动安装的插件
```

## 安装

### 系统依赖

#### Ubuntu

以 Ubuntu 26.04 为例。

```sh
sudo apt update

sudo apt install -y \
    tmux \
    git \
    bash \
    sysstat \
    procps \
    iproute2
```

#### macOS

使用 [Homebrew](https://brew.sh/) 安装依赖。

```sh
brew install tmux git
```

macOS 使用系统自带的 `route`、`ifconfig`、`iostat` 和 `vm_stat` 获取网络及系统资源信息。

### 字体

状态栏图标及分隔符依赖 [Nerd Fonts](https://www.nerdfonts.com/font-downloads)。

推荐使用 `JetBrainsMono Nerd Font`。

macOS 用户可以通过 Homebrew 安装。

```sh
brew install --cask font-jetbrains-mono-nerd-font
```

安装完成后，在终端模拟器中启用对应字体。

### 下载配置

```sh
git clone https://github.com/Shuheng-Zhang/tmux-config.git \
    ~/.config/tmux
```

> [!IMPORTANT]
> 安装前请备份已有的 `~/.tmux.conf` 和 `~/.config/tmux/` 配置，避免配置冲突。

### 安装插件

本项目采用手动方式管理插件，无需安装 TPM。

| 插件                                                                    | 功能                          |
| ----------------------------------------------------------------------- | ----------------------------- |
| [Catppuccin](https://github.com/catppuccin/tmux)                        | 主题及状态栏模块              |
| [tmux-cpu](https://github.com/tmux-plugins/tmux-cpu)                    | CPU 和内存使用率监控          |
| [tmux-sensible](https://github.com/tmux-plugins/tmux-sensible)          | 常用基础配置                  |
| [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) | Tmux 与 Vim / Neovim 面板导航 |

```sh
# 创建插件目录
mkdir -p ~/.config/tmux/plugins

# Catppuccin
git clone --depth 1 --branch v2.3.2 \
    https://github.com/catppuccin/tmux.git \
    ~/.config/tmux/plugins/catppuccin/tmux

# tmux-cpu
git clone --depth 1 \
    https://github.com/tmux-plugins/tmux-cpu.git \
    ~/.config/tmux/plugins/tmux-cpu

# tmux-sensible
git clone --depth 1 \
    https://github.com/tmux-plugins/tmux-sensible.git \
    ~/.config/tmux/plugins/tmux-sensible

# vim-tmux-navigator
git clone --depth 1 \
    https://github.com/christoomey/vim-tmux-navigator.git \
    ~/.config/tmux/plugins/vim-tmux-navigator
```

## 使用

启动 Tmux。

```sh
tmux
```

创建指定名称的会话。

```sh
tmux new-session -s development
```

重新加载配置。

```sh
tmux source-file ~/.config/tmux/tmux.conf
```

也可以在 Tmux 中使用 `Prefix + R` 重新加载配置。

更多基础操作请参考 [Tmux 官方使用指南](https://github.com/tmux/tmux/wiki/Getting-Started)。

## 个性化配置

### 快捷键

配置文件：[tmux.conf](tmux.conf)

将默认前缀键 `Ctrl+b` 修改为 `Ctrl+q`，下文使用 `Prefix` 表示。

| 快捷键       | 功能           |
| ------------ | -------------- |
| `Prefix + v` | 上下拆分面板   |
| `Prefix + h` | 左右拆分面板   |
| `Prefix + S` | 重命名当前会话 |
| `Prefix + W` | 重命名当前窗口 |
| `Prefix + R` | 重新加载配置   |
| `Ctrl+h`     | 切换到左侧面板 |
| `Ctrl+j`     | 切换到下方面板 |
| `Ctrl+k`     | 切换到上方面板 |
| `Ctrl+l`     | 切换到右侧面板 |

窗口和面板编号从 `1` 开始，使用自定义快捷键拆分面板时自动继承当前工作目录。

### 主题

配置文件：[tmux.conf](tmux.conf)

```tmux
# 主题配色
set -g @catppuccin_flavor "mocha"

# 窗口样式
set -g @catppuccin_window_status_style "rounded"

# 窗口编号位置
set -g @catppuccin_window_number_position "left"
```

更多主题配置请参考 [Catppuccin 官方文档](https://github.com/catppuccin/tmux/tree/v2.3.2/docs)。

### 动态状态栏

配置文件：[dynamic-stat.conf](dynamic-stat.conf)

状态栏位于终端顶部，每 3 秒定时刷新一次。

左侧显示窗口列表，右侧根据终端宽度动态调整模块的显示状态。

```text
[1 zsh] [2 nvim]    [Session] [Hostname] [Host-IP] [CPU] [RAM] [Date & Time]
```

当终端宽度低于指定阈值时自动隐藏对应模块，宽度恢复后自动显示。

| 模块           | 配置项                    | 最小显示宽度 |
| -------------- | ------------------------- | -----------: |
| 会话名称       | `@status_width_session`   |        30 列 |
| 主机名称       | `@status_width_host`      |       140 列 |
| 主机 IPv4 地址 | `@status_width_host_ip`   |       105 列 |
| CPU 使用率     | `@status_width_cpu`       |        70 列 |
| 内存使用率     | `@status_width_ram`       |        85 列 |
| 日期和时间     | `@status_width_date_time` |        55 列 |

通过修改以下配置调整模块的显示优先级。

```tmux
set -g @status_width_session 30
set -g @status_width_host 140
set -g @status_width_host_ip 105
set -g @status_width_cpu 70
set -g @status_width_ram 85
set -g @status_width_date_time 55
```

阈值越小，模块的显示优先级越高。

模块的排列顺序由配置文件末尾的 `set -ag status-right` 命令顺序决定。

### 负载提醒

配置文件：[dynamic-stat.conf](dynamic-stat.conf)

CPU 和内存使用率达到高负载阈值时，文字自动变为红色，保持状态栏背景色统一。

```tmux
# CPU 负载阈值
set -g @cpu_medium_thresh 30
set -g @cpu_high_thresh 80

# 内存负载阈值
set -g @ram_medium_thresh 30
set -g @ram_high_thresh 80
```

阈值单位为百分比。

更多监控配置请参考 [tmux-cpu 官方文档](https://github.com/tmux-plugins/tmux-cpu)。

### Host-IP 自定义模块

- 模块配置：[modules/host-ip.conf](modules/host-ip.conf)
- 获取脚本：[scripts/host-ip.sh](scripts/host-ip.sh)

借助 Catppuccin 提供的模块生成器创建与原生模块风格一致的状态栏模块。

脚本根据操作系统选择对应的命令，查询访问 `1.1.1.1` 时使用的出口 IPv4 地址。

| 平台  | 实现方式                                                  |
| ----- | --------------------------------------------------------- |
| Linux | 使用 `ip route get` 获取源 IPv4 地址                      |
| macOS | 使用 `route` 查询出口网卡，通过 `ifconfig` 获取 IPv4 地址 |

可以独立运行脚本进行测试。

```sh
~/.config/tmux/scripts/host-ip.sh
```

示例输出：

```text
192.168.0.115
```

更多自定义模块配置请参考 [Catppuccin Status Line](https://github.com/catppuccin/tmux/blob/v2.3.2/docs/reference/status-line.md)。

## 注意事项

- 本项目使用 `~/.config/tmux/` 作为配置根目录，更改安装位置时需要同步调整相关路径。
- `plugins/` 目录未纳入版本管理，克隆项目后需要单独安装插件。
- Catppuccin 固定使用 `v2.3.2`，升级前请确认自定义模块生成器及相关配置的兼容性。
- 自定义状态栏模块需要在 Catppuccin 主题初始化完成后加载。
- 动态状态栏采用固定宽度阈值，可根据主机名、会话名称及终端使用习惯自行调整。
- Host-IP 显示出口网卡的 IPv4 地址，使用 VPN 或分流路由时可能显示虚拟网卡地址。
- 如需在 Tmux 与 Vim / Neovim 之间自由切换，需要在编辑器中同时安装 [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator)。
- 如果 `Ctrl+q` 与终端软件流量控制发生冲突，可以使用 `stty -ixon` 关闭软件流量控制。

## 参考文档

- [Tmux Wiki](https://github.com/tmux/tmux/wiki)
- [Tmux Manual](https://man.openbsd.org/tmux.1)
- [Catppuccin for Tmux](https://github.com/catppuccin/tmux)
- [tmux-cpu](https://github.com/tmux-plugins/tmux-cpu)
- [tmux-sensible](https://github.com/tmux-plugins/tmux-sensible)
- [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator)
- [Nerd Fonts](https://www.nerdfonts.com/)
