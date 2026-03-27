# Stage 1 – Build
FROM maven:3.9.13-eclipse-temurin-21 AS build

WORKDIR /app

# Copy only necessary files first for caching
COPY pom.xml .
COPY src ./src

# Build the Spring Boot app (skip tests for faster build)
RUN mvn clean package -DskipTests

# Stage 2 – Runtime
FROM eclipse-temurin:21-jre-alpine AS runtime

WORKDIR /app

# Copy the built JAR from build stage
# Replace 'myapp-0.0.1-SNAPSHOT.jar' with your actual JAR name
COPY --from=build /app/target/*.jar app.jar

# Expose the port your Spring Boot app will run on
EXPOSE 8082

# Run the Spring Boot application
ENTRYPOINT ["java", "-jar", "/app/app.jar"]