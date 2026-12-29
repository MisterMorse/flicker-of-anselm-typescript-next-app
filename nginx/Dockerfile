# nginx reverse proxy image: listens on port 80, forwards to the "app" container.
# Ultimately , I may add more functionality here, so I added the wiring; also,
# I want the name of the app itself to be variable so that the proxy configuration
# can be an argument or environment variable.
#
#   Example, using the flicker-nginx tag.
#   docker build -t flicker-nginx nginx
#   docker run -d --name nginx --network flicker --restart unless-stopped -p 80:80 flicker-nginx

FROM nginx:alpine
COPY default.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
