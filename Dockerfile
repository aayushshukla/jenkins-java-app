# Use Java 17 JDK image
FROM eclipse-temurin:17-jdk

# Create application directory
WORKDIR /app

# Copy Java source code
COPY Hello.java .

# Compile Java application
RUN javac Hello.java

# Execute Java application
CMD ["java", "Hello"]
