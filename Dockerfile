# Use official Nginx image
FROM nginx:alpine

# Remove default Nginx page
RUN rm /usr/share/nginx/html/*

# Copy our website files
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80
EXPOSE 90

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]

