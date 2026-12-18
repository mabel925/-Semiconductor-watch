#!/bin/bash
set -euo pipefail
cd -- "$(dirname -- "$0")"

if [ ! -x .venv/bin/python ]; then
  echo "请先创建虚拟环境并安装依赖，详见 README.md。"
  exit 1
fi

# Python.org 的 macOS 安装可能没有配置根证书，使用项目依赖提供的 CA。
export SSL_CERT_FILE="${SSL_CERT_FILE:-$(.venv/bin/python -m certifi)}"
PORT="${PORT:-8000}"
echo "韩国半导体观察：http://127.0.0.1:${PORT}/"
echo "按 Control+C 停止服务。"
exec .venv/bin/python -m uvicorn app.service:app --host 127.0.0.1 --port "$PORT" --workers 1
