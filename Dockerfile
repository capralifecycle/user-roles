FROM azul-zulu:25-jre-headless-alpine@sha256:668eb9149588e2b0321fac071c254626087c7d373f574d395954cfa6d4aa50db

RUN set -eux; \
    adduser -S app

COPY target/app.jar /app.jar

EXPOSE 8080

USER app
WORKDIR /

CMD ["java", "-Dlogback.configurationFile=logback-container.xml", "-jar", "/app.jar"]
