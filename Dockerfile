FROM maven:3.9.4-amazoncorretto-21
WORKDIR /app
ENV JAR_NAME=algatransito-api.jar
COPY target/$JAR_NAME $JAR_NAME
CMD java -jar $JAR_NAME