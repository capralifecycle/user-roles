FROM azul/zulu-openjdk-alpine:21-jre-headless@sha256:0751dd3fbfe81b77a888e680b58478ba96c2926a5bbb9b1f0c58d1921b4e13a9

RUN set -eux; \
    adduser -S app

COPY target/app.jar /app.jar

EXPOSE 8080

USER app
WORKDIR /

CMD ["java", "-Dlogback.configurationFile=logback-container.xml", "-jar", "/app.jar"]
