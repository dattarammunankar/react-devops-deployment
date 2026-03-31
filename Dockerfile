# Use Nginx to serve the pre-built files
FROM nginx:stable-alpine

# Copy the 'build' directory content into the Nginx html folder
COPY ./build /usr/share/nginx/html

# Expose port 80
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
