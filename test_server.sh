#!/bin/bash

# 创建测试目录
mkdir -p /tmp/etsy-mcp-test

# 进入测试目录
cd /tmp/etsy-mcp-test

# 创建一个简单的测试脚本
cat > test.sh << 'EOF'
#!/bin/bash

# 启动MCP服务器
timeout 10s node /Users/hanyepeng/Desktop/Code库/auto-L1-7/auto-mcp-upload/data/etsy-mcp-server/build/index.js &
SERVER_PID=$!

# 等待服务器启动
sleep 2

# 检查进程是否仍在运行
if ps -p $SERVER_PID > /dev/null; then
    echo "服务器启动成功"
    # 发送initialize请求
    echo '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{"tools":{}},"clientInfo":{"name":"test-client","version":"1.0.0"}}}'
    # 杀死服务器进程
    kill $SERVER_PID
else
    echo "服务器启动失败"
fi
EOF

# 给测试脚本添加执行权限
chmod +x test.sh

# 运行测试
./test.sh