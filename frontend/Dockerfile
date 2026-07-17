# 1. 编译阶段
FROM node:18-alpine AS builder
WORKDIR /app

# 启用 npm 镜像加速并安装依赖
COPY package*.json ./
RUN npm config set registry https://registry.npmmirror.com && \
    npm install

COPY . .
RUN npm run build

# 2. 运行阶段：使用轻量 nginx 镜像托管前端静态文件
FROM nginx:alpine
# 将构建出来的 dist 复制到 nginx 的默认静态资源目录
COPY --from=builder /app/dist /usr/share/nginx/html

# 拷贝自定义 nginx 路由配置（解决 Vue Router History 模式刷新 404）
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]