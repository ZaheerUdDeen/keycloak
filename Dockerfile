FROM redhat/ubi9:9.5
LABEL name="Sohail Meer<smeer@globalrescue.com>"

RUN dnf update -y && dnf install java-21-openjdk wget mysql -y && \
    wget https://github.com/keycloak/keycloak/releases/download/25.0.6/keycloak-25.0.6.tar.gz -P /tmp && \
    tar xvf /tmp/keycloak-25.0.6.tar.gz -C /opt/ && ln -s /opt/keycloak-25.0.6/ /opt/keycloak && \
    rm -f /opt/keycloak/lib/lib/main/com.mysql.mysql-connector-j-8.3.0.jar
COPY files/keycloak.conf /opt/keycloak/conf/
COPY files/providers/mysql-connector-j-8.4.0.jar /opt/keycloak/lib/lib/main/com.mysql.mysql-connector-j-8.3.0.jar
ADD files/providers/ /opt/keycloak/providers/
RUN dnf clean all && rm -rf /var/tmp/ /tmp/* /var/cache/dnf/* && rm /opt/keycloak/conf/cache-ispn.xml
WORKDIR /opt/keycloak/
ENV KC_DB=mysql
ENV KC_DB_URL=jdbc:mysql://10.20.1.50:3306/keycloak?useSSL=false
ENV KC_DB_USERNAME=gr
ENV KC_DB_PASSWORD=gr
ENV JAVA_OPTS_APPEND="-Dquarkus.datasource.jdbc.driver=com.mysql.cj.jdbc.Driver"


ENTRYPOINT ["/opt/keycloak/bin/kc.sh", "start", "--optimized", "--http-port=8080", "--verbose"]
