FROM nginx:alpine

# ARG untuk placeholder
ARG KAMPUS_PLACEHOLDER
ARG JURUSAN_PLACEHOLDER
ARG SEMESTER_PLACEHOLDER

# Copy nginx config
COPY nginx/default.conf /etc/nginx/conf.d/default.conf

# Copy semua file HTML
COPY html/ /usr/share/nginx/html/

# Copy entrypoint script
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Replace placeholder di semua file HTML (gunakan delimiter |)
RUN find /usr/share/nginx/html -name "*.html" -type f -exec sed -i \
    -e "s|KAMPUS_PLACEHOLDER|${KAMPUS_PLACEHOLDER}|g" \
    -e "s|JURUSAN_PLACEHOLDER|${JURUSAN_PLACEHOLDER}|g" \
    -e "s|SEMESTER_PLACEHOLDER|${SEMESTER_PLACEHOLDER}|g" {} +

ENTRYPOINT ["/entrypoint.sh"]
