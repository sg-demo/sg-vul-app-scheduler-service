# syntax=docker/dockerfile:1
# Service: scheduler-service
# Owner: team-platform
ARG APP_VERSION=1.7.0
FROM eclipse-temurin:21.0.13.1_2-jdk-jammy
LABEL org.opencontainers.image.title="scheduler-service-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
