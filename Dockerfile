FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build
COPY pom.xml ./
RUN mvn -B -q dependency:go-offline
COPY src ./src
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre
RUN groupadd --system foodloop && useradd --system --gid foodloop --home-dir /app foodloop
WORKDIR /app
COPY --from=build --chown=foodloop:foodloop /build/target/*.jar /app/foodloop.jar
USER foodloop
ENV PORT=8080
EXPOSE 8080
ENTRYPOINT ["java","-XX:MaxRAMPercentage=75.0","-jar","/app/foodloop.jar"]
