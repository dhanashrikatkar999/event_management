# Use a minimal nginx image to serve static files
FROM nginx:stable-alpine

n# Remove default nginx static content
RUN rm -rf /usr/share/nginx/html/*

# Copy website files into nginx html directory
COPY . /usr/share/nginx/html

# Expose default HTTP port
EXPOSE 80

# Start nginx (default command)
CMD ["nginx", "-g", "daemon off;"]
