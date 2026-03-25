#!/bin/bash
# OpenClaw 启动脚本
# GitHub Codespaces

set -e

echo "🦞 OpenClaw Codespaces 启动脚本"
echo "==============================="

# 检查环境变量
if [ -z "$SILICONFLOW_API_KEY" ]; then
    echo "❌ 错误：SILICONFLOW_API_KEY 未设置"
    echo ""
    echo "请在 GitHub Codespaces Secrets 中设置："
    echo "1. 进入 https://github.com/YOUR/REPO/settings/secrets/actions"
    echo "2. 添加 New repository secret"
    echo "3. Name: SILICONFLOW_API_KEY"
    echo "4. Value: sk-your-api-key"
    exit 1
fi

echo "✅ 环境变量检查通过"

# 启动 OpenClaw Gateway
echo "🚀 启动 OpenClaw Gateway..."
openclaw gateway start --port 8080 &
GATEWAY_PID=$!

echo "✅ Gateway 已启动 (PID: $GATEWAY_PID)"

# 等待 Gateway 启动
sleep 5

# 检查 Gateway 状态
echo "检查 Gateway 状态..."
if curl -s http://localhost:8080/health > /dev/null; then
    echo "✅ Gateway 运行正常"
else
    echo "❌ Gateway 启动失败"
    exit 1
fi

# 显示访问信息
echo ""
echo "==============================="
echo "✅ OpenClaw 已启动！"
echo ""
echo "📊 状态:"
echo "   Gateway PID: $GATEWAY_PID"
echo "   端口：8080"
echo ""
echo "🔗 访问地址:"
echo "   本地：http://localhost:8080"
echo "   Codespaces 公网：https://YOUR-REPO-8080.app.github.dev"
echo ""
echo "📝 停止服务:"
echo "   kill $GATEWAY_PID"
echo ""
echo "📖 文档：https://docs.openclaw.ai"

# 保持进程运行
wait $GATEWAY_PID
