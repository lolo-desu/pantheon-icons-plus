> [!IMPORTANT]
> **Migrated to [pantheon-plus](https://github.com/lolo-desu/pantheon-plus):** The `elementary-pantheon-milo` SVG icon pack (`theme/icons/`) and native Fcitx5 light/dark themes (`input/fcitx5-themes/`) are now consolidated and actively maintained in **[lolo-desu/pantheon-plus](https://github.com/lolo-desu/pantheon-plus)** with full **Arch Linux & Debian** support.
>
> **项目已整合迁移至 [pantheon-plus](https://github.com/lolo-desu/pantheon-plus)**：本仓库的 `elementary-pantheon-milo` 半拟物图标包（`theme/icons/`）与 Fcitx5 亮/暗主题（`input/fcitx5-themes/`）现已统一整合至 **[lolo-desu/pantheon-plus](https://github.com/lolo-desu/pantheon-plus)**（支持 Arch 与 Debian）。本仓库文件保持原样供历史参考。

# Pantheon Icons Plus

为 **elementary OS 8 / Pantheon 8**（及 Arch / CachyOS + Pantheon 桌面环境）打造的半拟物矢量图标扩展包（25 款常用应用）与原生风格 **Fcitx5 亮/暗双色主题**。

A semi-skeuomorphic SVG icon pack (25 desktop apps) and matching native **Fcitx5 Light & Dark themes** crafted to elementary OS 8 / Pantheon 8 visual specifications.

![Pantheon Icons Plus Showcase](assets/showcase.png)

---

## 特性亮点 / Highlights

- **严格遵循 Pantheon 8 图标规范**：继承 `elementary,hicolor`，仅覆盖第三方/缺失应用，不破坏系统原生图标体系。
- **像素级底部基线与投影对齐**：所有 128×128 矢量图标均采用与原生 `io.elementary.music.svg` 完全一致的地面投影（verbatim Pantheon 8 ground shadow）与统一底部基线（`y = 118.5`），在 Dock 与应用启动器中与原生图标严丝合缝。
- **全尺寸符号链接支持**：覆盖 `16 / 24 / 32 / 48 / 64 / 128` 及其 `@2x` HiDPI 目录与 `scalable`，同时内置常用 Flatpak / AUR / Desktop ID 别名链接。
- **配套 Fcitx5 亮/暗主题**：基于 elementary OS Blueberry 强调色与原生圆角阴影语言设计的 `elementary-pantheon`（浅色）与 `elementary-pantheon-dark`（深色）候选框主题，支持 DPI 缩放。
- **附带设计基准工具**：提供 `tools/pantheon_tile_base.svg` 模板与 `tools/pantheon_standardize.py` 标准化/校验脚本，方便继续扩展新图标。

---

## 快速安装 / Quick Install

```bash
git clone https://github.com/lolo-desu/pantheon-icons-plus.git
cd pantheon-icons-plus
./install.sh
```

`install.sh` 仅在用户目录（`~/.local/share`）操作，无需 `sudo`，会自动完成：

1. 将图标主题安装至 `~/.local/share/icons/elementary-pantheon-milo` 并执行 `gtk-update-icon-cache -f -t`。
2. 若系统存在微信桌面快捷方式（`/usr/share/applications/wechat.desktop`），自动在 `~/.local/share/applications/wechat.desktop` 中将硬编码路径修正为 `Icon=wechat`（可用 `--no-wechat-patch` 跳过）。
3. 将 Fcitx5 浅色 / 深色主题安装至 `~/.local/share/fcitx5/themes/`。
4. 通过 `gsettings set org.gnome.desktop.interface icon-theme 'elementary-pantheon-milo'` 立即启用图标主题。

可选参数 / Optional flags：

```bash
./install.sh --no-wechat-patch   # 不修改 wechat.desktop
./install.sh --no-fcitx5         # 仅安装图标主题
./install.sh --no-gsettings      # 不自动修改 gsettings
./install.sh --help              # 查看全部选项
```

安装 Fcitx5 主题后，可在 `fcitx5-configtool` → **附加组件 (Addons)** → **经典用户界面 (Classic User Interface)** → **主题 (Theme)** 中选择 **Elementary Pantheon Light** 或 **Elementary Pantheon Dark**。

---

## 已覆盖的 25 款应用图标 / 25 Covered Applications

> 主题同时包含全部常用 Flatpak / 发行版别名符号链接，并继承 `elementary,hicolor`。

| # | 应用 / App | 主图标 SVG | 内置别名 / Aliases |
| :-: | :--- | :--- | :--- |
| 1 | **Antigravity** | `antigravity.svg` | — |
| 2 | **Discord** | `discord.svg` | `com.discordapp.Discord` |
| 3 | **Faugus Launcher** | `io.github.Faugus.faugus-launcher.svg` | `faugus-launcher` |
| 4 | **Fcitx5** | `fcitx.svg` | `fcitx5`, `org.fcitx.Fcitx5` |
| 5 | **Firefox** | `firefox.svg` | `org.mozilla.firefox`, `firefox-esr`, `firefox-developer-edition` |
| 6 | **GOverlay** | `io.github.benjamimgois.goverlay.svg` | `goverlay` |
| 7 | **gVim / Vim** | `gvim.svg` | `vim` |
| 8 | **Heroic Games Launcher** | `com.heroicgameslauncher.hgl.svg` | `heroic` |
| 9 | **htop** | `htop.svg` | — |
| 10 | **hwloc / lstopo** | `hwloc.svg` | `lstopo` |
| 11 | **lsfg-vk UI** | `gay.pancake.lsfg-vk-ui.svg` | `lsfg-vk` |
| 12 | **Lutris** | `net.lutris.Lutris.svg` | `lutris` |
| 13 | **MangoJuice** | `io.github.radiolamp.mangojuice.svg` | `mangojuice` |
| 14 | **NVIDIA Settings** | `nvidia-settings.svg` | — |
| 15 | **ProtonPlus** | `com.vysp3r.ProtonPlus.svg` | `protonplus` |
| 16 | **PulseAudio Volume Control** | `org.pulseaudio.pavucontrol.svg` | `pavucontrol` |
| 17 | **QQ (LinuxQQ)** | `qq.svg` | `com.qq.QQ`, `linuxqq` |
| 18 | **Qt V4L2 Test Utility** | `qv4l2.svg` | — |
| 19 | **Qt V4L2 Video Capture** | `qvidcap.svg` | — |
| 20 | **Rygel** | `rygel.svg` | — |
| 21 | **Steam** | `steam.svg` | `com.valvesoftware.Steam`, `steam_icon_default` |
| 22 | **Sunshine** | `dev.lizardbyte.app.Sunshine.svg` | `sunshine` |
| 23 | **WeChat (微信)** | `wechat.svg` | `com.tencent.WeChat`, `wechat-universal`, `wechat-browser` |
| 24 | **Wine / Protontricks** | `wine.svg` | `protontricks` |
| 25 | **Winetricks** | `winetricks.svg` | — |

---

## Fcitx5 原生风格主题 / Fcitx5 Themes

位于 [`fcitx5-themes/`](fcitx5-themes/)：

- **`elementary-pantheon` (Light)** — 纯净浅灰面板、柔和底部阴影、`#0d52bf` Blueberry 强调色高亮候选条目。
- **`elementary-pantheon-dark` (Dark)** — 深灰磨砂风格面板、`#64baff` 高亮强调色与高对比度浅色文字，适配 Pantheon 暗色模式。
- 两套主题均启用 `ScaleWithDPI=True`，全矢量 SVG 九宫格（`panel.svg`, `highlight.svg`, `arrow.svg`, `prev.svg`, `next.svg`, `radio.svg`）。

---

## 设计规范与工具 / Design Specification & Tooling

所有图标均遵循 elementary OS 8 Pantheon 128×128 规范：

- **画布 / Canvas**：`128×128` (`viewBox="0 0 128 128"`)
- **标准圆角方形瓦片 / Standard Tile**：`x=12.5`, `y=15.5..118.5`, `width=103`, `height=103`, `rx=10`
- **内高光与外描边 / Native Bevel & Hairline**：
  - `1px` 内倒角高光框（`x=13.5, y=16.5, 101×101, rx=9`, `p8_native_bevel`, `opacity=0.50`）
  - `1px` 半透明外描边（`#000000`, `stroke-opacity=0.45`）
- **原生底部投影 / Verbatim Pantheon 8 Ground Shadow**：完整复用自 elementary OS 8 `io.elementary.music.svg`（基线 `y=118.0`，含径向地面柔和阴影与水平接触阴影条）
- **非方形轮廓视觉补偿 / Optical Alignment**：圆形/角色类轮廓（如 Firefox、QQ）底部同样对齐 `y=118.5`，并按主体宽窄缩放接触阴影宽度。

### 扩展新图标 / Adding New Icons

- 使用 [`tools/pantheon_tile_base.svg`](tools/pantheon_tile_base.svg) 作为新图标底板。
- 使用 [`tools/pantheon_standardize.py`](tools/pantheon_standardize.py) 自动注入原生投影并检查渲染包围盒与阴影指标：

```bash
# 仅校验已有图标的基线与阴影对齐（需安装 rsvg-convert、pillow、numpy）
python3 tools/pantheon_standardize.py --verify-only icons/elementary-pantheon-milo/apps/scalable/steam.svg

# 为新绘制的 128x128 方形瓦片注入原生投影并校验
python3 tools/pantheon_standardize.py --mode tile --verify path/to/new-icon.svg
```

---

## 仓库结构 / Repository Layout

```text
pantheon-icons-plus/
├── assets/
│   └── showcase.png                    # 图标总览与 Dock 预览图
├── fcitx5-themes/
│   ├── elementary-pantheon/            # Fcitx5 亮色主题
│   └── elementary-pantheon-dark/       # Fcitx5 暗色主题
├── icons/
│   └── elementary-pantheon-milo/       # 完整图标主题（含 index.theme 与全尺寸符号链接）
├── tools/
│   ├── pantheon_tile_base.svg          # Pantheon 8 103x103 标准瓦片底板
│   └── pantheon_standardize.py         # 投影注入与对齐校验工具
├── install.sh                          # 一键用户级安装脚本
├── LICENSE                             # MIT License
└── README.md
```

---

## License

Released under the [MIT License](LICENSE) © 2026 `lolo-desu`.
