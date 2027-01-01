# homebrew-tap

[![CI](https://github.com/steamplus-kit/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/steamplus-kit/homebrew-tap/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

SteamPlus 官方 **Homebrew Tap** 与 **Scoop 软件桶**，提供一键安装 SteamPlus 命令行工具与周边软件。

> English: Official Homebrew tap and Scoop bucket for SteamPlus tools. All formula SHA256 checksums are verified against the actual GitHub Release archives.

## 包含的软件

| 软件 | 说明 | 平台 | 安装入口 |
|---|---|---|---|
| `steamplus` | SteamPlus 命令行工具：查价格 / 观测史低 / 促销 / 库存时长 / 成就 / 愿望单筛选 | macOS (Intel/Apple Silicon)、Linux (amd64/arm64)、Windows (amd64) | `Formula/steamplus.rb`、`steamplus.json` |
| `steam-insight` | （规划中，后续版本加入本 tap 后补充） | - | - |

## 安装 `steamplus`

### Homebrew（macOS / Linux）

一条命令安装：

```bash
brew install steamplus-kit/tap/steamplus
```

或分步执行：

```bash
brew tap steamplus-kit/tap
brew install steamplus
```

安装后验证：

```bash
steamplus --version
# steamplus version 0.1.0 (commit ..., built ...)
steamplus price 550
```

升级与卸载：

```bash
brew upgrade steamplus
brew uninstall steamplus
```

### Scoop（Windows）

标准 bucket 方式安装（本仓库同时提供根目录 `steamplus.json` 与 `bucket/steamplus.json` 以兼容不同 Scoop 版本）：

```powershell
scoop bucket add steamplus-kit https://github.com/steamplus-kit/homebrew-tap
scoop install steamplus-kit/steamplus
```

不添加 bucket 也可通过完整 manifest URL 直接安装：

```powershell
scoop install https://raw.githubusercontent.com/steamplus-kit/homebrew-tap/main/steamplus.json
```

### 其他安装方式

- `go install github.com/steamplus-kit/steamplus@v0.1.0`
- GitHub Releases 直接下载：<https://github.com/steamplus-kit/steamplus/releases>

## 目录结构

```
Formula/steamplus.rb      Homebrew Formula（按 macOS/Linux 与 Intel/ARM 分别指定预编译包与 SHA256）
steamplus.json            Scoop manifest（根目录副本，支持直接 URL 安装）
bucket/steamplus.json     Scoop manifest（标准 bucket 目录副本）
```

## 如何更新 Formula / Scoop 清单

发布新的 CLI 版本后：

1. 确认 `steamplus` 对应版本的 GitHub Release 已上传全部归档与 `checksums.txt`。
2. **从线上 Release 重新下载**对应平台的归档文件（不要只凭本地构建猜测），用 `shasum -a 256 <file>` 或 `sha256sum <file>` 计算实际 SHA256，并确认与 Release 的 `checksums.txt` 一致。
3. 更新 `Formula/steamplus.rb` 中的 `version`、各平台 `url`（含 `vX.Y.Z`）与 `sha256`，以及 `test` 块中的版本断言。
4. 同步更新根目录 `steamplus.json` 与 `bucket/steamplus.json` 的 `version`、`url`、`hash` 和 `autoupdate`。
5. 本地有 Ruby 时执行 `ruby -c Formula/steamplus.rb` 做语法检查；提交后 CI 会自动校验 JSON 合法性、Formula 语法与所有下载 URL 可达性（HTTP 200）。

## SteamPlus 生态

- [steamplus CLI](https://github.com/steamplus-kit/steamplus)
- [steamplus-price-action](https://github.com/steamplus-kit/steamplus-price-action)
- [steam-sdk](https://github.com/steamplus-kit/steam-sdk)
- [steam-price-alert](https://github.com/steamplus-kit/steam-price-alert)
- [steam-mcp-server](https://github.com/steamplus-kit/steam-mcp-server)

## License

MIT License — Copyright (c) 2027 steamplus-kit
