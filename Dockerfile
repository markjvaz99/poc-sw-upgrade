FROM tomcat:9-jdk11

# Remove default apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy app (initial version placeholder)
COPY app_new.war /usr/local/tomcat/webapps/app.war

# Create config directory
RUN mkdir -p /config

EXPOSE 8080
