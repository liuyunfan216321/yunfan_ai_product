# 使用Node.js官方镜像作为基础镜像
FROM node:18-alpine

# 设置工作目录
WORKDIR /app

# 复制package.json和package-lock.json
COPY package*.json ./

# 安装所有依赖（包括开发依赖，用于构建）
RUN npm install

# 全局安装TypeScript和构建工具
RUN npm install -g typescript

# 复制源代码
COPY . .

# 构建项目
RUN npm run build

# 安装serve用于提供静态文件
RUN npm install -g serve

# 暴露端口
EXPOSE 3000

# 启动服务
CMD ["serve", "-s", "dist", "-l", "3000"]