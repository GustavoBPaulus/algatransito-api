# Etapa de build
FROM maven:3.9.4-amazoncorretto-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Etapa final com uma imagem menor
FROM amazoncorretto:21
WORKDIR /app
#ENV JAR_NAME=algatransito-api.jar
#COPY --from=build /app/target/$JAR_NAME $JAR_NAME
COPY --from=build /app/target/algatransito-api.jar app.jar

# Instalar pacotes necessários e criar usuário não-root
RUN yum update -y && yum install -y shadow-utils && \
    groupadd -r appuser && useradd -r -g appuser appuser && \
    yum clean all

USER appuser
CMD ["java", "-jar", "app.jar"]
#CMD java -jar $JAR_NAME
