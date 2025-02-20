FROM redhat/ubi9:9.5
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk wget mariadb -y && \
    wget https://github.com/keycloak/keycloak/releases/download/26.1.2/keycloak-26.1.2.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-26.1.2.tar.gz -C /opt/ && ln -s /opt/keycloak-26.1.2/ /opt/keycloak

COPY files/keycloak.conf /opt/keycloak/conf/
ADD files/providers/ /opt/keycloak/providers/
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/* && rm -f /opt/keycloak/conf/cache-ispn.xml

WORKDIR /opt/keycloak/

# 🔹 Perform the initial build step
RUN /opt/keycloak/bin/kc.sh build

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start","--optimized", "--http-port=8080", "--verbose"]
