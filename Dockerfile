FROM redhat/ubi9:latest
LABEL name="Sohail Meer<smeer@globalrescue.com>"

COPY files/packages/mysql-connector-j-9.2.0-1.el9.noarch.rpm /tmp/jdbc-connector.rpm
RUN dnf update -y && dnf install java-21-openjdk telnet net-tools vim iputils bash wget -y && dnf install -y /tmp/jdbc-connector.rpm && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak

COPY files/keycloak.conf /opt/keycloak/conf/
COPY files/infinispan.xml /opt/keycloak/conf/
ADD files/providers/ /opt/keycloak/providers/

RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*

ENV KEYCLOAK_LOG_LEVEL=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_LIQUIBASE=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_HIBERNATE_SQL=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_SESSIONS=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_EVENTS=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_AUTHENTICATION=DEBUG

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start", "--optimized", "--http-port=8080"]