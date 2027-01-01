# nginx reverse proxy image: serves HTTPS on port 443 and forwards to the "app"
# container; port 80 redirects to HTTPS and answers Let's Encrypt renewal checks.
# Ultimately, I may add more functionality here, so I added the wiring; also,
# I want the name of the app itself to be variable so that the proxy configuration
# can be an argument or environment variable.
#
#   Example, using the flicker-nginx tag.
#   docker build -t flicker-nginx nginx
#   docker run -d --name nginx --network flicker --restart unless-stopped \
#     -p 80:80 -p 443:443 \
#     -v /etc/letsencrypt:/etc/letsencrypt:ro \
#     -v /var/www/certbot:/var/www/certbot:ro \
#     flicker-nginx

FROM nginx:alpine
COPY default.conf /etc/nginx/conf.d/default.conf
EXPOSE 80 443
