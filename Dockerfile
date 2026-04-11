# Dockerfile pour Spring Boot Timesheet
FROM eclipse-temurin:17-jdk

# Copier le jar compilé
COPY target/*.jar /app/timesheet.jar

# Exposer le port utilisé par ton application (vérifie application.properties)
EXPOSE 8082

# Commande pour démarrer l'application
ENTRYPOINT ["java", "-jar", "/app/timesheet.jar"]
