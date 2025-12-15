FROM python:3.13-alpine

ARG BUILD_ENV
ARG IMAGE_VERSION

ENV TZ="Asia/Shanghai"
ENV UID=1000
ENV GID=1000
ENV WEBDAV_HOST="0.0.0.0"
ENV WEBDAV_PORT="8000"
ENV WEBDAV_CONFIGFILE="/data/webdav.toml"
ENV WEBDAV_LOGGING_LEVEL="INFO"

# Alpine镜像源 + pip镜像（仅在rex环境启用）
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.tuna.tsinghua.edu.cn/g' /etc/apk/repositories 

# 复制应用文件
WORKDIR /app
COPY docker/entrypoint.sh /app/entrypoint.sh
COPY requirements.d /app/requirements.d
COPY asgi_webdav /app/asgi_webdav

# 安装依赖 + 优化镜像内容
RUN \
    # Dev build dependencies
    apk add --no-cache --virtual .build-deps build-base libffi-dev \
    openldap-dev krb5-dev \
    # Python deps
    && pip install --no-cache-dir -r /app/requirements.d/docker.txt \
    # Remove build deps
    && apk del .build-deps \
    # Cleanup PIP cache
    && rm -rf /root/.cache \
    # Cleanup Python bytecode
    && find /usr/local/lib/python*/ -type f -name '*.py[cod]' -delete \
    && find /usr/local/lib/python*/ -type d -name "__pycache__" -delete \
    # Runtime deps for LDAP
    && apk add --no-cache libldap libsasl krb5-libs \
    # Add runner user
    && apk add --no-cache shadow su-exec tzdata dos2unix \
    && addgroup -S -g $GID runner \
    && adduser -S -D -G runner -u $UID -s /bin/sh runner \
    # Fix entrypoint formatting (CRLF→LF)
    && dos2unix /app/entrypoint.sh \
    && chmod +x /app/entrypoint.sh \
    # Fix XML expat bug
    && apk add 'expat>2.4.7' \
    # Prepare data dir
    && mkdir /data

VOLUME /data
EXPOSE 8000

CMD ["/app/entrypoint.sh"]
