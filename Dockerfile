FROM quay.io/centos/centos:stream9
LABEL maintainer="Sohail Meer<smeer@globalrescue.com>"
RUN dnf update -y && dnf install java-11-openjdk-devel telnet net-tools vim mysql bash wget -y && \
wget https://github.com/keycloak/keycloak/releases/download/19.0.3/keycloak-19.0.3.tar.gz -P /tmp && \
tar xvf /tmp/keycloak-19.0.3.tar.gz -C /opt/ && ln -s /opt/keycloak-19.0.3/ /opt/keycloak
COPY files/keycloak.conf files/cache-ispn.xml /opt/keycloak/conf/
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*
ADD files/providers/ /opt/keycloak/providers/
ENV JAVA_HOME=/usr/lib/jvm/jre-openjdk
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080"]
