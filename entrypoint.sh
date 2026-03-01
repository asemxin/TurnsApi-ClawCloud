#!/bin/sh
set -e

# 如果环境变量 TURNSAPI_CONFIG_BASE64 存在，则解码并覆盖写入 config.yaml
if [ -n "$TURNSAPI_CONFIG_BASE64" ]; then
    echo "Detected TURNSAPI_CONFIG_BASE64, decoding to config/config.yaml..."
    
    # 将 base64 字符串解码写入文件。兼容不同版本的 base64 解码参数 (-d)
    echo "$TURNSAPI_CONFIG_BASE64" | base64 -d > config/config.yaml
    
    echo "Config file generated successfully."
fi

# 确保配置文件必定存在，否则用示例配置兜底
if [ ! -f "config/config.yaml" ] && [ -f "config/config.example.yaml" ]; then
    echo "Warning: config/config.yaml not found. Using config.example.yaml as fallback."
    cp config/config.example.yaml config/config.yaml
fi

# 执行 Dockerfile 传进来的命令 (即 CMD 参数 "./turnsapi -config ...")
exec "$@"
