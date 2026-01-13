# Service: scheduler-service
# Owner: team-platform
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
# Image: registry.sg-vul-app.example/scheduler-service
FROM amazoncorretto:21 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:21
WORKDIR /opt/app
COPY --from=build /src/target/scheduler-service.jar /opt/app/scheduler-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/scheduler-service.jar"]
