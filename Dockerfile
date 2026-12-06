# Stage 1: Build the application
FROM maven:3.10.0-amazoncorretto-27 AS builder
LABEL authors="hendisantika"

# Copy the project files to the container
COPY ./pom.xml ./pom.xml

# Download all required dependencies into one layer
RUN mvn dependency:go-offline -B

# Copy your other files
COPY ./src ./src

# Build the application
RUN mvn package -DskipTests

# Stage 2: Create the runtime image
FROM amazoncorretto:25-alpine

# Copy the built artifact from the builder stage
COPY --from=builder /target/*.jar /app/spring-app.jar

EXPOSE 8080

# Run the application
ENTRYPOINT ["java", "-jar", "/app/spring-app.jar"]