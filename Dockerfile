# Workswith Claw Docker

FROM python:3.10-slim

WORKDIR /app

# 安装依赖
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 复制代码
COPY . .

# 创建目录
RUN mkdir -p /app/config

# 环境变量
ENV HA_URL=http://homeassistant.local:8123
ENV HA_TOKEN=
ENV WORKSWITH_CLAW_API_KEY=
ENV PORT=8080

# 暴露端口
EXPOSE 8080

# 启动
CMD ["python", "-m", "uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8080"]
