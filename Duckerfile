FROM python:3.13-alpine
#چیزی میخوای نصب کنی
RUN apk add --no-cache zip unzip ffmpeg whois openssh bash-completion bash git build-base binutils

#root یوزر
#rootpassword رمز
RUN echo "root:rootpassword" | chpasswd

RUN mkdir -p /var/run/sshd && chmod 0755 /var/run/sshd
RUN ssh-keygen -A

RUN sed -i 's/#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

RUN echo -e '#!/bin/sh\n\
exec /usr/sbin/sshd -D -o Port=8080' > /entrypoint.sh && chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
