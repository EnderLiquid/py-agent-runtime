# py-agent-runtime

面向 Agent 脚本的共享 Python 运行环境。项目按 Python 3.13 管理依赖，可在 Windows、macOS 和 Linux 上分别创建本机虚拟环境。

## 环境与依赖

- `pyproject.toml` 声明直接依赖，`uv.lock` 锁定解析结果；二者应提交到 GitHub。
- `.venv` 是每台机器各自生成的环境，不要提交或跨操作系统复制。
- `pywin32` 仅在 Windows 上安装，依赖声明使用 PEP 508 平台标记；Linux/macOS 上 `uv` 会跳过它。
- 本机 Office 的 COM 自动化只适用于 Windows。Linux/macOS 可用 `python-docx`、`openpyxl`、`python-pptx` 等库处理文档；若还需要本机渲染、转换或公式计算，可另外安装 LibreOffice 并调用其命令行工具。

安装 [uv](https://docs.astral.sh/uv/) 后，在项目目录为当前操作系统创建或同步环境：

```sh
uv sync --locked
```

`pyproject.toml` 和 `uv.lock` 可以跨操作系统共用。每台机器应在本机运行 `uv sync --locked`，让 uv 为当前操作系统、CPU 和 Python 版本安装合适的包；不要复制 `.venv`。原生扩展包需要有对应平台的 wheel，或在本机具备编译条件。新增依赖后运行 `uv add 包名`（开发依赖用 `uv add --dev 包名`），并提交更新的项目配置和锁文件。

## Agent 命令 `pyar`

项目根目录包含两个启动器：Windows CMD/PowerShell 使用 `pyar.cmd`，Linux/macOS/Git Bash 使用 `pyar`。启动器会根据自身位置找到项目环境，因此无论当前工作目录在哪儿，传入的 Python 脚本都可以位于项目外部。

```text
pyar -c "import sys; print(sys.executable)"
pyar <script-path> arg1
```

将项目根目录加入用户 PATH 后，即可从任意工作目录调用 `pyar`；更新 PATH 后，重启终端或 Agent 进程。`pyar.cmd` 供 Windows CMD/PowerShell 使用，`pyar` 供 Linux/macOS/Git Bash 使用。POSIX 系统若启动器没有可执行权限，可运行 `chmod +x pyar`，或通过 `sh pyar ...` 调用。

项目中的 `.gitattributes` 配置了启动器的换行格式。

## 依赖范围

- Office 文件：`python-docx`、`openpyxl`、`python-pptx`、`xlsxwriter`
- 表格、图片和 PDF：`pandas`、`Pillow`、`pypdf`、`PyMuPDF`
- 文本、网络、配置和命令行：`lxml`、`httpx`、`beautifulsoup4`、`PyYAML`、`python-dotenv`、`Jinja2`、`Rich`、`Typer`、`jsonschema`
- 开发检查：`ruff`、`pytest`（开发依赖）
