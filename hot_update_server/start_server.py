#!/usr/bin/env python3
"""
简单的HTTP服务器，用于模拟热更新服务器
运行方式: python3 start_server.py
访问地址: http://localhost:8000
"""

import http.server
import socketserver
import json
import os
from urllib.parse import urlparse, parse_qs

PORT = 8000

class HotUpdateHandler(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        parsed_path = urlparse(self.path)
        
        # 添加CORS头
        self.send_response(200)
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        self.send_header('Content-Type', 'application/json; charset=utf-8')
        self.end_headers()
        
        if parsed_path.path == '/api/check_update':
            # 检查更新API
            with open('versions/version_info.json', 'r', encoding='utf-8') as f:
                version_info = json.load(f)
            
            # 模拟延迟
            import time
            time.sleep(1)
            
            response = json.dumps(version_info, ensure_ascii=False, indent=2)
            self.wfile.write(response.encode('utf-8'))
            
        elif parsed_path.path.startswith('/bundles/'):
            # 下载bundle文件
            file_path = parsed_path.path[1:]  # 移除开头的'/'
            try:
                with open(file_path, 'r', encoding='utf-8') as f:
                    bundle_data = json.load(f)
                
                # 模拟下载延迟
                import time
                time.sleep(2)
                
                response = json.dumps(bundle_data, ensure_ascii=False, indent=2)
                self.wfile.write(response.encode('utf-8'))
            except FileNotFoundError:
                self.send_error(404, "Bundle not found")
        else:
            # 其他请求返回服务器状态
            status = {
                "server": "Hot Update Server",
                "status": "running",
                "port": PORT,
                "endpoints": {
                    "check_update": "/api/check_update",
                    "download_bundle": "/bundles/{bundle_file}"
                }
            }
            response = json.dumps(status, ensure_ascii=False, indent=2)
            self.wfile.write(response.encode('utf-8'))

    def do_OPTIONS(self):
        # 处理预检请求
        self.send_response(200)
        self.send_header('Access-Control-Allow-Origin', '*')
        self.send_header('Access-Control-Allow-Methods', 'GET, POST, OPTIONS')
        self.send_header('Access-Control-Allow-Headers', 'Content-Type')
        self.end_headers()

if __name__ == "__main__":
    os.chdir(os.path.dirname(os.path.abspath(__file__)))
    
    # 获取本机IP地址
    import socket
    hostname = socket.gethostname()
    local_ip = socket.gethostbyname(hostname)
    
    with socketserver.TCPServer(("0.0.0.0", PORT), HotUpdateHandler) as httpd:
        print(f"🚀 热更新服务器启动成功！")
        print(f"📍 本地访问: http://localhost:{PORT}")
        print(f"📱 移动设备访问: http://{local_ip}:{PORT}")
        print(f"🔍 检查更新: http://{local_ip}:{PORT}/api/check_update")
        print(f"📦 Bundle下载: http://{local_ip}:{PORT}/bundles/bundle_x.x.x.json")
        print(f"⏹️  按 Ctrl+C 停止服务器")
        print("-" * 50)
        
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            print(f"\n🛑 服务器已停止")