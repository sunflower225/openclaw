#!/bin/bash
# 保持网络活跃脚本
# 每5分钟 ping 一次关键服务，防止网络休眠

while true; do
    # Ping 飞书 API
    ping -c 1 open.feishu.cn > /dev/null 2>&1
    
    # Ping Google API  
    ping -c 1 generativelanguage.googleapis.com > /dev/null 2>&1
    
    # 等待5分钟
    sleep 300
done
