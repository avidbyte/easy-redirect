# 1. 编译阶段
FROM golang:1.23-alpine AS builder
WORKDIR /app

# 配置 Go 代理加速
ENV GOPROXY=https://goproxy.cn,direct
ENV CGO_ENABLED=0

COPY go.mod go.sum ./
RUN go mod download

COPY . .
# 编译出静态二进制文件
RUN go build -ldflags="-s -w" -o easy-redirect-app cmd/app/main.go

# 2. 运行阶段
FROM alpine:latest
WORKDIR /app

# 安装基础库，防止时区等问题
RUN apk --no-cache add ca-certificates tzdata && \
    cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && \
    echo "Asia/Shanghai" > /etc/timezone

# 复制编译好的二进制文件
COPY --from=builder /app/easy-redirect-app .

# 复制配置文件和国际化翻译文件夹
COPY --from=builder /app/config.yaml ./config.yaml
COPY --from=builder /app/i18n ./i18n

# 设置环境变量指向容器内路径
ENV EASY_REDIRECT_CONFIG_PATH=/app/config.yaml
ENV EASY_REDIRECT_I18N_PATH=/app/i18n

EXPOSE 8080
CMD ["./easy-redirect-app"]