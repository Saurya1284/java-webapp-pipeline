FROM tomcat:11.0-jdk25-temurin

COPY target/java-webapp-pipeline.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
