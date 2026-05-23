FROM nginx:alpine
LABEL maintainer="Java面试研究社"
LABEL description="一键部署：Java面试弹药库·简历生成器·题库·模拟器·押题密卷"

COPY . /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
HEALTHCHECK --interval=30s --timeout=3s \
  CMD wget -qO- http://localhost/ || exit 1

CMD ["nginx", "-g", "daemon off;"]
