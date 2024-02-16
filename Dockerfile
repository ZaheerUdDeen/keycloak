FROM centos

RUN sed -i 's/mirrorlist/#mirrorlist/g' /etc/yum.repos.d/CentOS-* && \
sed -i 's|#baseurl=http://mirror.centos.org|baseurl=http://vault.centos.org|g' /etc/yum.repos.d/CentOS-* && \
dnf update -y && dnf install java-11-openjdk-devel telnet net-tools vim mysql bash wget  -y && \
wget https://github.com/keycloak/keycloak/releases/download/19.0.3/keycloak-19.0.3.tar.gz -P /tmp && \
tar xvf /tmp/keycloak-19.0.3.tar.gz -C /opt/ && ln -s /opt/keycloak-19.0.3/ /opt/keycloak
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*
ENV JAVA_HOME=/usr/lib/jvm/jre-openjdk
ADD files/keycloak.conf /opt/keycloak/conf/keycloak.conf
ADD files/providers/ /opt/keycloak/providers/
Add files/providers/grid.com-sso-authenticator-1.0-SNAPSHOT.jar /opt/keycloak/providers/
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8086"]
EXPOSE 8086
