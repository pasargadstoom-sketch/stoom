
FROM python:3.13-alpine

RUN apk add --no-cache \
    zip unzip ffmpeg whois openssh \
    bash bash-completion git build-base binutils shadow

RUN echo "root:rootpassword" | chpasswd

RUN mkdir -p /var/run/sshd && chmod 0755 /var/run/sshd

RUN ssh-keygen -A

RUN sed -i 's/#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config

RUN cat > /entrypoint.sh <<'EOF'
#!/bin/sh

echo "• SSH Server Started"
echo "• Username: root"
echo "• Password: Configured"
echo "• Port: 8080"
echo "• Status: Online"

exec /usr/sbin/sshd -D -e -o Port=8080
EOF

RUN chmod +x /entrypoint.sh

EXPOSE 8080

CMD ["/entrypoint.sh"]
