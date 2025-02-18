FROM quay.io/centos/centos:stream9
LABEL name="Sohail Meer<smeer@globalrescue.com>"

# Combine all steps into a single RUN command to reduce layers
RUN dnf update -y && \
    dnf install -y java-21-openjdk telnet net-tools vim iputils bash wget && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && \
    ln -s /opt/keycloak-25.0.6/ /opt/keycloak && \
    mkdir -p /opt/keycloak/conf && \
    dnf clean all && \
    rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*

# Copy configuration and providers
COPY files/keycloak.conf /opt/keycloak/conf/keycloak.conf
COPY files/infinispan.xml /opt/keycloak/conf/infinispan.xml
COPY files/providers/ /opt/keycloak/providers/

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080", "--cache-config-file=conf/infinispan.xml"]
