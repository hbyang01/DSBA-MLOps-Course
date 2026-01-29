# 使用轻量级 Python 镜像
FROM python:3.9-slim

# 设置工作目录
WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

# 复制所有代码到容器
COPY . .

# 暴露容器内部端口
EXPOSE 8080

# 启动程序
CMD ["python", "main.py"]