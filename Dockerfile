FROM quay.io/centos/centos:stream9
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk telnet net-tools vim iputils bash wget -y && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak && \
    /opt/keycloak/bin/kc.sh build --cache-redis && \
    dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/*

COPY files/keycloak.conf /opt/keycloak/conf/
ADD files/providers/ /opt/keycloak/providers/

# # Set Redis environment variables
# ENV KC_CACHE=redis
# ENV KC_CACHE_STACK=redis
# ENV KC_CACHE_CONFIG_URI=redis://10.20.1.50:6379  # Replace with actual Redis host

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080"]
