# FROM redhat/ubi9:9.5
# LABEL name="Sohail Meer<smeer@globalrescue.com>"

# RUN dnf update -y && dnf install java-21-openjdk wget mariadb -y && \
#     wget https://github.com/keycloak/keycloak/releases/download/26.1.2/keycloak-26.1.2.tar.gz -P /tmp && \
#     tar xvf /tmp/keycloak-26.1.2.tar.gz -C /opt/ && ln -s /opt/keycloak-26.1.2/ /opt/keycloak

# COPY files/keycloak.conf /opt/keycloak/conf/
# ADD files/providers/ /opt/keycloak/providers/
# RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/* && /opt/keycloak/bin/kc.sh build
# WORKDIR /opt/keycloak/

# ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start","--optimized", "--http-port=8080", "--verbose"]
FROM redhat/ubi9:9.5
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk wget mariadb -y && \
    wget https://github.com/keycloak/keycloak/releases/download/26.1.2/keycloak-26.1.2.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-26.1.2.tar.gz -C /opt/ && ln -s /opt/keycloak-26.1.2/ /opt/keycloak && \
    curl -o /opt/keycloak/lib/quarkus/quarkus-smallrye-health.jar \
    https://repo1.maven.org/maven2/io/quarkus/quarkus-smallrye-health/3.2.0.Final/quarkus-smallrye-health-3.2.0.Final.jar


# Copy configuration before building
COPY files/keycloak.conf /opt/keycloak/conf/
ADD files/providers/ /opt/keycloak/providers/

# Run build AFTER copying keycloak.conf
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/* && /opt/keycloak/bin/kc.sh build

WORKDIR /opt/keycloak/

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start", "--optimized", "--http-port=8080", "--verbose"]