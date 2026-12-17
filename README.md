# 子弹与飞碟 3 · 黑洞

Godot 4.3 重制的纵向弹幕小游戏。飞机只能左右移动，朝上方的飞碟和骷髅射击，活得越久，敌人来得越快。

![开始界面](docs/media/start.png)

## 怎么玩

主菜单点「开始玩」，然后选一架飞机。

| 按键 | 作用 |
| --- | --- |
| A / ← | 向左 |
| D / → | 向右 |
| 空格 | 射击 |

| 飞机 | 武器 |
| --- | --- |
| 普通飞机 | 单发子弹，射速快 |
| 黄金飞机 | 一次打出三发 |
| 蓝色飞机 | 一道激光，打完需要充能 |

飞碟每架 1 分，骷髅 3 分。被打中后可以留下名字，成绩记在本机。

![选飞机](docs/media/planes.png)

![普通飞机](docs/media/combat.png)

![黄金飞机的三连发](docs/media/vip.png)

![蓝色飞机的激光](docs/media/laser.png)

![一局普通飞机](docs/media/gameplay.gif)

## 下载

推送 `v*` 标签后，GitHub Actions 会用 Godot 4.3 导出三个系统的可运行包，并发布到 [Releases](https://github.com/HuLunTunTao/bullets-and-ufo/releases)。在 `master` 上提交一条以 `Release vX.Y.Z` 开头的说明，效果相同。

| 系统 | 文件 | 打开方式 |
| --- | --- | --- |
| Windows x86_64 | `bullets-and-ufo-v0.1.0-windows-x86_64.zip` | 解压后运行 `bullets-and-ufo.exe`。`.exe` 和 `.pck` 必须在同一目录 |
| Linux x86_64 | `bullets-and-ufo-v0.1.0-linux-x86_64.tar.gz` | `tar -xzf bullets-and-ufo-v0.1.0-linux-x86_64.tar.gz`，然后 `./bullets-and-ufo.x86_64` |
| macOS（Intel 和 Apple 芯片） | `bullets-and-ufo-v0.1.0-macos-universal.zip` | 解压后打开 `bullet_and_ufo.app` |

文件名和包内的 `VERSION.txt` 都是这次的标签，例如 `v0.1.0`。解压后的目录名是 `bullets-and-ufo-v0.1.0`。

macOS 包没有 Apple 开发者证书。第一次打开如果被拦住，到「系统设置 → 隐私与安全性」里选择仍要打开，或按住 Control 点应用再选「打开」。

发一个版本：

```bash
git tag v0.1.0
git push origin v0.1.0
```

只导出、不发 Release：在 Actions 里打开 “Release”，选 “Run workflow”。

## 从源码运行

安装 [Godot 4.3](https://godotengine.org/download/archive/4.3-stable/)，用它打开本目录的 `project.godot`，按 F5。

三个平台的导出预设已经写在 `export_presets.cfg` 里。命令行导出和 CI 用的是同一份脚本，需要先装好 4.3 的导出模板：

```bash
bash scripts/ci/export_release.sh dist v0.1.0
```

产物在 `dist/`。

参与改代码可以先看 [开发文档.md](开发文档.md)。还没做的飞机和模式在 [todo.md](todo.md)。
