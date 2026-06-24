# =============================================================================
# Backend Despachos — Spring Boot 3.4.4 / Java 17
# Multi-stage: build con Maven -> runtime con JRE slim
# =============================================================================

# ---- Stage 1: build ----
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
# Cachea dependencias: copia primero el pom y resuelve dependencias
COPY pom.xml .
RUN mvn -B -q dependency:go-offline || true
# Copia el código y empaqueta (los tests se ejecutan en el CI, no en la imagen)
COPY src ./src
RUN mvn -B -q clean package -DskipTests

# ---- Stage 2: runtime ----
FROM eclipse-temurin:17-jre
WORKDIR /app
# Usuario no-root por seguridad
RUN useradd -r -u 1001 spring
COPY --from=build /app/target/*.jar app.jar
USER spring
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
