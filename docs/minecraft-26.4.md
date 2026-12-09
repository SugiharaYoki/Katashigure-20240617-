# Minecraft Java 26.4

本分支面向 Minecraft Java 26.4，数据包格式为 `129.0`（仅声明支持该版本）。
`26.3` 分支保留合并主线后的 `121.0` 版本；升级改动单独保存在 `26.4`。

## 打包与安装

在仓库中生成只包含运行内容的 ZIP：

```sh
git archive --format=zip --output=/tmp/TokumeinoMiyako-26.4.zip 26.4 -- pack.mcmeta data
```

停止服务器，备份世界和旧包。将 Git 工作副本移出世界的 `datapacks/`，
然后将 ZIP 安装到 `datapacks/`；不要同时保留新旧两份包。如果世界没有启用
新文件名，启动后用 `/datapack list` 检查，并按需要启用
`file/TokumeinoMiyako-26.4.zip`。26.4 世界文件升级会检查可写性；
Git 的只读对象不应放在该目录中。旧世界若已被服务器升级，在降级前应恢复世界备份，
不能只替换数据包。

`archive/` 保留未启用的旧版图书馆 ZIP 和旧版编辑器配置。
旧档是历史素材，并非此数据包启用的命名空间。
