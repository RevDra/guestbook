# Use the official Nginx image as the base
FROM nginx:alpine

# Copy the web files into the container
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 80

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
