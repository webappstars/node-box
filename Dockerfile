FROM node:20-slim

# 如果需要 /ps 接口正常执行 ps aux，建议安装 procps
RUN apt-get update \
    && apt-get install -y --no-install-recommends procps ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# 复制项目文件
COPY package.json ./
COPY index.js ./
# 若有自定义 index.html，可取消下一行注释
# COPY index.html ./

# 确保应用目录可读写（用于下载二进制文件和生成订阅目录）
RUN chmod 755 /app

ENV NODE_ENV=production
ENV PORT=3000

EXPOSE 3000

CMD ["node", "index.js"]
