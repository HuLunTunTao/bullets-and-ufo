# 子弹与飞碟 3 · 黑洞

一款用 Godot 4.3 重制的纵向射击小游戏。驾驶飞机左右移动，击落飞碟和骷髅，看看能撑多久。

![游戏开始界面](docs/media/start.png)

## 下载和运行

在 [Releases](https://github.com/HuLunTunTao/bullets-and-ufo/releases) 下载对应系统的压缩包并解压：

- Windows：运行 `bullets-and-ufo.exe`，不要把它和旁边的 `.pck` 文件分开。
- Linux：运行 `./bullets-and-ufo.x86_64`。
- macOS：打开 `bullet_and_ufo.app`。应用没有 Apple 开发者证书，如果首次打开时被拦截，可以在「系统设置 → 隐私与安全性」中选择仍要打开，或按住 Control 点按应用并选择「打开」。

## 怎么玩

在主菜单点击「开始玩」，选好飞机就能出发。

| 按键 | 操作 |
| --- | --- |
| A / ← | 向左移动 |
| D / → | 向右移动 |
| 空格 | 射击 |

飞碟值 1 分，骷髅值 3 分。被击中后可以留下名字，成绩保存在本机。

![选择飞机](docs/media/planes.png)

三架飞机的武器各不相同：普通飞机射速快，黄金飞机一次发射三颗子弹，蓝色飞机使用需要充能的激光。

![普通飞机战斗画面](docs/media/combat.png)

![黄金飞机的三连发](docs/media/vip.png)

![蓝色飞机的激光](docs/media/laser.png)

![游戏画面](docs/media/gameplay.gif)

## 从源码运行

安装 [Godot 4.3](https://godotengine.org/download/archive/4.3-stable/)，打开本目录下的 `project.godot`，按 F5 运行。

项目附带 Windows、Linux 和 macOS 的导出预设。安装 Godot 4.3 导出模板后，可以用下面的命令打包：

```bash
bash scripts/ci/export_release.sh dist v1.0.1
```

打包结果保存在 `dist/`。推送 `v*` 标签也会触发 GitHub Actions 打包并创建 Release；在 Actions 中手动运行则只打包，不发布。

想改代码可以看看 [开发文档](开发文档.md)，待完成的内容记在 [todo.md](todo.md)。
