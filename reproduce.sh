#!/usr/bin/env bash
set -euo pipefail

# First build the WAR file
./mvnw -DskipTests clean package

# Start a Tomcat container with the built WAR file mounted to webapps directory
docker run --name sentry-demo \
  -d \
  -p 8080:8080 \
  -v "$(pwd)/target/sentry-thread-demo-0.0.1-SNAPSHOT.war:/usr/local/tomcat/webapps/ROOT.war" \
  tomcat:10.1-jdk25

# Follow the logs to see the error
docker logs -f sentry-demo &

# Wait a while for the application to start
sleep 5

# Stop Tomcat, this will trigger a graceful shutdown, triggering the error
docker stop sentry-demo

# Cleanup
docker rm -f sentry-demo