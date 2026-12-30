FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
# Store listings (Google Play Data safety + App Store Privacy) both require a publicly reachable
# privacy policy URL, and nginx rewrites unknown paths to index.html — so the file must be in the image.
COPY privacy.html /usr/share/nginx/html/privacy.html
COPY assets/ /usr/share/nginx/html/assets/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
