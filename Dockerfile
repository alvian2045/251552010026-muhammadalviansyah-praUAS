# Menggunakan base image nginx:alpine sesuai ketentuan soal
FROM nginx:alpine

# Menyalin direktori html lokal ke dalam direktori default Nginx
COPY html/index.html /usr/share/nginx/html/index.html
COPY html/style.css /usr/share/nginx/html/style.css

# Mendefinisikan ARG yang akan menerima data dari docker-compose
ARG FULL_NAME
ARG ROLE
ARG UNIVERSITY
ARG SEMESTER
ARG EMAIL
ARG LOCATION
ARG BIO
ARG SKILLS

# Mengganti placeholder di dalam file index.html menggunakan perintah sed
RUN sed -i "s/FULL_NAME_PLACEHOLDER/${FULL_NAME}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/ROLE_PLACEHOLDER/${ROLE}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/UNIVERSITY_PLACEHOLDER/${UNIVERSITY}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/SEMESTER_PLACEHOLDER/${SEMESTER}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/EMAIL_PLACEHOLDER/${EMAIL}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/LOCATION_PLACEHOLDER/${LOCATION}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/BIO_PLACEHOLDER/${BIO}/g" /usr/share/nginx/html/index.html && \
    sed -i "s/SKILLS_PLACEHOLDER/${SKILLS}/g" /usr/share/nginx/html/index.html

# Expose port default web server
EXPOSE 80
