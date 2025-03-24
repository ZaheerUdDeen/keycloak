FROM redhat/ubi9:9.5
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk wget -y && \
    wget https://github.com/keycloak/keycloak/releases/download/26.1.2/keycloak-26.1.2.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-26.1.2.tar.gz -C /opt/ && ln -s /opt/keycloak-26.1.2/ /opt/keycloak && \
    dnf remove -y python3-setuptools python3-urllib3 python3-requests python3-idna wget

COPY files/keycloak.conf /opt/keycloak/conf/
ADD files/providers/ /opt/keycloak/providers/
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/* && /opt/keycloak/bin/kc.sh build
WORKDIR /opt/keycloak/

ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start","--optimized", "--http-port=8080", "--verbose"]