# ===== Build stage =====
FROM eclipse-temurin:21-jdk AS build
WORKDIR /app

# copy config + pom ก่อนเพื่อ cache dependency
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw -q -DskipTests dependency:go-offline

# copy source code แล้ว build
COPY src ./src
RUN ./mvnw -q -DskipTests package

# ===== Run stage =====
FROM gcr.io/distroless/java21-debian12
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=75.0"
ENTRYPOINT ["java","-jar","/app/app.jar"]