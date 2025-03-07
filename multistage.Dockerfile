FROM maven:3.9.4-amazoncorretto-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests


FROM maven:3.9.4-amazoncorretto-21
WORKDIR /alga
ENV JAR_NAME=algatransito-api.jar
COPY --from=build /app/target/$JAR_NAME $JAR_NAME
CMD java -jar $JAR_NAME