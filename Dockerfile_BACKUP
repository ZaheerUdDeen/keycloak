FROM redhat/ubi9:latest
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk wget -y && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak

COPY files/keycloak.conf /opt/keycloak/conf/
COPY files/infinispan.xml /opt/keycloak/conf/

# Correct JAR Copy Path and Remove Conflicting JAR
COPY files/providers/mysql-connector-j-9.2.0.jar /opt/keycloak/lib/lib/main/
RUN rm /opt/keycloak/lib/lib/main/com.mysql.mysql-connector-j-8.3.0.jar 2>/dev/null || true  # Remove other MySQL driver
RUN rm /opt/keycloak/lib/lib/main/io.quarkus.quarkus-jdbc-mysql-3.8.5.jar 2>/dev/null || true # Remove Quarkus driver

ADD files/providers/ /opt/keycloak/providers/

RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*

ENV KEYCLOAK_LOG_LEVEL=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_LIQUIBASE=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_HIBERNATE_SQL=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_SESSIONS=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_EVENTS=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_AUTHENTICATION=DEBUG
WORKDIR /opt/keycloak/
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start", "--optimized", "--http-port=8080"]