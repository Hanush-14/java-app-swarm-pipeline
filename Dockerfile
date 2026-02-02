# Use a concrete OpenJDK 17 image
FROM eclipse-temurin:17-jdk-jammy

WORKDIR /app

# Copy Maven build artifact
COPY target/java-app-1.0-SNAPSHOT.jar app.jar

# Expose Spark default port
EXPOSE 4567

# Run the app
CMD ["java", "-jar", "app.jar"]

