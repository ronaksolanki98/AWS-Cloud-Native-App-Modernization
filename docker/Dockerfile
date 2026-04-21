FROM tomcat:9.0-jdk17-temurin

ARG APP_WAR=app/artifacts/ROOT.war

RUN rm -rf /usr/local/tomcat/webapps/*

COPY ${APP_WAR} /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=45s --retries=3 \
  CMD bash -c ': > /dev/tcp/127.0.0.1/8080' || exit 1
