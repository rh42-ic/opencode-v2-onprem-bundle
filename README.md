# opencode v2 内网离线 bundle

为 air-gap 内网环境打包的 [opencode](https://github.com/anomalyco/opencode) v2 离线整合包：
单二进制 + 全部离线依赖，装好即用，运行时不需要任何外网访问。

## 下载

GitHub [Releases](../../releases) —— 每个 opencode 上游版本一个 `bundle-vX.Y.Z` Release：

| 附件                                             | 说明                                                             |
| ------------------------------------------------ | ---------------------------------------------------------------- |
| `opencode-vX.Y.Z-onprem-bundle-linux-x64.tar.xz` | Linux x64（glibc/AVX2）                                          |
| `opencode-vX.Y.Z-onprem-bundle-win32-x64.7z`    | Windows x64 |
| `*.sha256`                                       | 对应校验和                                                       |

## 安装

```bash
# Linux
tar xJf opencode-v*-onprem-bundle-linux-x64.tar.xz
# Windows：用 7-Zip 解压 opencode-v*-onprem-bundle-win32-x64.7z
cd opencode-v*-onprem-<platform>
sudo ./install.sh                 # 只做拷贝，默认 /opt/opencode（--prefix 可改）
source /opt/opencode/env.sh       # PATH + 离线开关（随包静态文件）
/opt/opencode/seed.sh             # per-user 缓存种子：语法高亮 + 全部 vendored 插件（幂等）
```

## 包里有什么

```
opencode-<ver>-onprem-<platform>/
├── bin/opencode(.exe)              # opencode 二进制（官方 release 件，官方 SHA256SUMS 核对）
├── bin/rg(.exe)                    # ripgrep（linux = musl 静态版；win = msvc 版）
├── assets/tree-sitter/…            # TUI 语法高亮：34 语言 wasm + 查询文件（离线种子）
├── assets/npm/…                    # vendored 插件完整依赖树（离线种子）
├── config/opencode.airgap.jsonc    # 内网配置模板
├── schema/…                        # JSON schema 目录（opencode config / models.dev / omo-slim，外部引用已本地化）
├── config/opencode-litellm.example.jsonc  # LiteLLM 插件配置样板
├── env.sh / env.ps1                # 随包静态环境文件：PATH + 离线开关（linux=.sh / win=.ps1，各平台只带自己的脚本）
├── install.sh / install.ps1        # 安装脚本（只做拷贝）
├── seed.sh / seed.ps1              # per-user 缓存种子（语法高亮 + 插件，幂等）
├── README.md                       # 目标机版使用说明
└── MANIFEST.json                   # 版本/平台/来源/资产清单/sha256
```

内置插件：默认启用 oh-my-opencode-slim、billion-context、opencode-auto-permissions（构建时注入模板）；superpowers、opencode-litellm 只打包不默认启用（`seed.sh` 照种缓存，在 config `plugins` 加 spec 即启用，样板见 `config/opencode-litellm.example.jsonc`）。

## 能力与限制

✅ 本地 LLM 推理（openai-compatible / Ollama / vLLM）、文件与 shell 工具、TUI 高亮、vendored 插件离线加载
❌ 云端模型（已隐藏）、自动更新与目录刷新（已关闭）、websearch

完整行为表与验收项见 `doc/design.md`。
