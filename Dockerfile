
FROM python:3.13-alpine

RUN apk add --no-cache \
    zip unzip ffmpeg whois openssh \
    bash bash-completion git build-base binutils \
    shadow openssl

RUN mkdir -p /var/run/sshd && chmod 0755 /var/run/sshd

RUN ssh-keygen -A

RUN sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PermitRootLogin.*/PermitRootLogin no/' /etc/ssh/sshd_config

RUN cat > /entrypoint.sh <<'EOF'
#!/bin/sh

USERNAME="stoom$(openssl rand -hex 3)"
PASSWORD="$(openssl rand -hex 16)"
PORT=$(awk 'BEGIN{srand(); print int(20000+rand()*40000)}')

adduser -D -s /bin/sh "$USERNAME"
echo "${USERNAME}:${PASSWORD}" | chpasswd

echo "• SSH Server Started"
echo "• Username: ${USERNAME}"
echo "• Password: ${PASSWORD}"
echo "• Port: ${PORT}"
echo "• Status: Online"

exec /usr/sbin/sshd -D -e -p "$PORT"
EOF

RUN chmod +x /entrypoint.sh

CMD ["/entrypoint.sh"]
