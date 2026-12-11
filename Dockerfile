FROM azul/zulu-openjdk-alpine:21-jre-headless@sha256:504a04be27a94726303f67b7d4606f2f32a44248214db739f82350a8efdf52f0

RUN set -eux; \
    adduser -S app

COPY target/app.jar /app.jar

EXPOSE 8080

USER app
WORKDIR /

CMD ["java", "-Dlogback.configurationFile=logback-container.xml", "-jar", "/app.jar"]
