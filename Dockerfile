FROM azul-zulu:27-jre-headless-alpine@sha256:1485ac6ea429e61fad25da368a91267095dcd96453e70b97ffa159408bf496d0

RUN set -eux; \
    adduser -S app

COPY target/app.jar /app.jar

EXPOSE 8080

USER app
WORKDIR /

CMD ["java", "-Dlogback.configurationFile=logback-container.xml", "-jar", "/app.jar"]
