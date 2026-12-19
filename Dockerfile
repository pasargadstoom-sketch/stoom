
FROM python:3.13-alpine

RUN apk add --no-cache \
    zip \
    unzip \
    ffmpeg \
    whois \
    openssh \
    bash \
    bash-completion \
    git \
    build-base \
    binutils \
    shadow \
    openssl

RUN adduser -D -s /bin/sh stoom

RUN mkdir -p /var/run/sshd && chmod 0755 /var/run/sshd

RUN ssh-keygen -A

RUN sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config

RUN cat > /entrypoint.sh <<'EOF'
#!/bin/sh

PASSWORD=$(openssl rand -hex 16)

echo "stoom:${PASSWORD}" | chpasswd

echo "• SSH Server Started"
echo "• Username: stoom"
echo "• Password: ${PASSWORD}"
echo "• Port: 8080"
echo "• Status: Online"

exec /usr/sbin/sshd -D -e -o Port=8080
EOF

RUN chmod +x /entrypoint.sh

EXPOSE 8080

CMD ["/entrypoint.sh"]
