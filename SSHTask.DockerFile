FROM ubuntu:24.04

ARG pass
ARG pubkey

RUN apt-get update && apt-get install openssh-server -y
RUN useradd -ms /bin/bash arisusanto
RUN echo "arisusanto:${pass}" | chpasswd
RUN mkdir -m 700 /home/arisusanto/.ssh && touch /home/arisusanto/.ssh/authorized_keys && chmod 600 /home/arisusanto/.ssh/authorized_keys
RUN chown arisusanto:arisusanto -R /home/arisusanto/.ssh/
RUN echo "${pubkey}" >> /home/arisusanto/.ssh/authorized_keys
RUN sed -i 's|#PasswordAuthentication yes|PasswordAuthentication no|g' /etc/ssh/sshd_config
RUN sed -i 's|#PermitRootLogin prohibit-password|PermitRootLogin prohibit-password|g' /etc/ssh/sshd_config
RUN mkdir -p /run/sshd

CMD [ "/usr/sbin/sshd","-D" ]
