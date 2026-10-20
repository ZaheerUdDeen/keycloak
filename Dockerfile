FROM quay.io/keycloak/keycloak:25.0.6

COPY files/keycloak.conf /opt/keycloak/conf/keycloak.conf
COPY files/providers/ /opt/keycloak/providers/

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start-dev", "--http-port=8080"]
