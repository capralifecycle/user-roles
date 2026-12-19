FROM azul/zulu-openjdk-alpine:21-jre-headless@sha256:a610ff045490079e596622bffd8614aaff8a579e0b07b2122475e6e176da42a5

RUN set -eux; \
    adduser -S app

COPY target/app.jar /app.jar

EXPOSE 8080

USER app
WORKDIR /

CMD ["java", "-Dlogback.configurationFile=logback-container.xml", "-jar", "/app.jar"]
