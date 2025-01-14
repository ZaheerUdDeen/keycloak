FROM quay.io/centos/centos:stream9
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk telnet net-tools vim iputils bash wget -y && \
wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*
ADD files/keycloak.conf /opt/keycloak/conf/keycloak.conf
ADD files/providers/ /opt/keycloak/providers/
Add files/providers/grid.com-sso-authenticator-1.0-SNAPSHOT.jar /opt/keycloak/providers/
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8086"]
EXPOSE 8086
