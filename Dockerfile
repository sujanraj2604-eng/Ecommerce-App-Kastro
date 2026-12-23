# Use Maven-based image for building
FROM maven:3.8.7-eclipse-temurin-17 AS builder

WORKDIR /usr/src/app

COPY pom.xml ./
RUN mvn dependency:go-offline -B

COPY src ./src

RUN mvn clean package -DskipTests

# Use Tomcat image for deployment
FROM tomcat:9.0

WORKDIR /usr/local/tomcat/webapps/

COPY --from=builder /usr/src/app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# SQLite database
COPY mydatabase.db /usr/local/tomcat/data/mydatabase.db

EXPOSE 8080

CMD ["catalina.sh", "run"]
