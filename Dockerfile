FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn clean package -DskipTests

FROM tomcat:10.1-jdk17
RUN rm -rf /usr/local/tomcat/webapps/ROOT
COPY --from=build /app/target/ricemill.war /usr/local/tomcat/webapps/ROOT.war
RUN sed -i 's/port="8080"/port="10000"/' /usr/local/tomcat/conf/server.xml
EXPOSE 10000
CMD ["catalina.sh", "run"]
