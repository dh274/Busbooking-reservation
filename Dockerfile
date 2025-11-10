# Multi-stage build for Bus Reservation System
FROM maven:3.9-eclipse-temurin-11 AS build
WORKDIR /app

# Copy pom.xml and download dependencies
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy source code and build
COPY src ./src
RUN mvn clean package -DskipTests

# Runtime stage with Tomcat
FROM tomcat:9.0-jre11-temurin
WORKDIR /usr/local/tomcat

# Copy WAR file to Tomcat webapps
COPY --from=build /app/target/*.war ./webapps/ROOT.war

# Expose port 8082
EXPOSE 8082

# Update server.xml to change port to 8082
# Using a more reliable method that works on all platforms
RUN sed -i.bak 's/port="8080"/port="8082"/g' conf/server.xml && \
    rm -f conf/server.xml.bak || \
    perl -i -pe 's/port="8080"/port="8082"/g' conf/server.xml

# Start Tomcat
CMD ["catalina.sh", "run"]

