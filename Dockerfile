# FROM quay.io/centos/centos:stream9
# LABEL name="Sohail Meer<smeer@globalrescue.com>"

# RUN dnf update -y && dnf install java-21-openjdk telnet net-tools vim iputils bash wget -y && \
# wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
# tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak
# COPY ["files/keycloak.conf", "files/infinispan.xml", "/opt/keycloak/conf/"]
# ADD files/providers/ /opt/keycloak/providers/
# RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*
# ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080", "--cache-config-file=/opt/keycloak/conf/infinispan.xml"]
FROM quay.io/centos/centos:stream9
LABEL name="Sohail Meer<smeer@globalrescue.com>"

# Install required packages
RUN dnf update -y && \
    dnf install java-21-openjdk telnet net-tools vim iputils bash wget -y && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && \
    ln -s /opt/keycloak-25.0.6/ /opt/keycloak

# Copy configuration files
COPY files/keycloak.conf /opt/keycloak/conf/keycloak.conf
COPY files/infinispan.xml /opt/keycloak/conf/infinispan.xml

# Copy provider files if needed
ADD files/providers/ /opt/keycloak/providers/

# Set correct permissions
RUN chown -R 1001:1001 /opt/keycloak && chmod -R 755 /opt/keycloak

# Clean up
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*

# Entrypoint command
ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080", "--cache-config-file=/opt/keycloak/conf/infinispan.xml"]
