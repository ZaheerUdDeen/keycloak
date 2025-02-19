FROM quay.io/centos/centos:stream9
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk telnet net-tools vim iputils bash wget -y && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak

# Install MySQL Connector/J using RPM (adjust version if needed)
RUN wget https://dev.mysql.com/get/Downloads/Connector-J/mysql-connector-j-8.0.33-1.el9.noarch.rpm -P /tmp && \
    dnf install -y /tmp/mysql-connector-j-8.0.33-1.el9.noarch.rpm && \
    rm /tmp/mysql-connector-j-8.0.33-1.el9.noarch.rpm  # Clean up RPM after install

COPY files/keycloak.conf /opt/keycloak/conf/
COPY files/infinispan.xml /opt/keycloak/conf/
ADD files/providers/ /opt/keycloak/providers/

RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*

ENV KEYCLOAK_CONF=/opt/keycloak/conf/keycloak.conf

# Set environment variables for logging (as before)
ENV KEYCLOAK_LOG_LEVEL=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_LIQUIBASE=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_HIBERNATE_SQL=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_SESSIONS=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_EVENTS=DEBUG
ENV KEYCLOAK_LOG_LEVEL_ORG_KEYCLOAK_AUTHENTICATION=DEBUG

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start", "--optimized", "--http-port=8080"]