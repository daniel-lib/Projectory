FROM maven:3.8.3-openjdk-11 AS build
COPY  . .
RUN mvn clean package -DskipTests

FROM eclipse-temurin:11-jdk-jammy
COPY --from=build /target/Projectory-0.0.1-SNAPSHOT.jar Projectory.jar
EXPOSE 8080
ENTRYPOINT [ "java","-jar","Projectory.jar" ]