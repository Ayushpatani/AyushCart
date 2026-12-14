FROM maven:3.9-eclipse-temurin-25 AS build

WORKDIR /app

COPY pom.xml .
COPY ayushcart-app/pom.xml ayushcart-app/pom.xml
COPY ayushcart-app/src ayushcart-app/src

RUN mvn -pl ayushcart-app -am clean package -DskipTests

FROM eclipse-temurin:25-jre

WORKDIR /app

COPY --from=build /app/ayushcart-app/target/*.jar app.jar

EXPOSE 8080

CMD ["sh", "-c", "java -jar app.jar --server.port=${PORT:-8080}"]
