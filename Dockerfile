# ---------- Build stage ----------
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

# copy pom.xml and download dependencies first
COPY pom.xml .
RUN mvn -B -DskipTests dependency:go-offline

# copy source code and build
COPY src ./src
RUN mvn -B -DskipTests clean package

# ---------- Run stage ----------
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# copy the built jar (assuming your pom.xml builds a jar)
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.jar"]
