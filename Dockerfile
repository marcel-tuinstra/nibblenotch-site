FROM nginx:1.30.8-alpine

RUN apk upgrade --no-cache && apk add --no-cache curl

COPY nginx/default.conf /etc/nginx/conf.d/default.conf
COPY public/ /usr/share/nginx/html/
RUN chmod -R a+rX /usr/share/nginx/html

EXPOSE 80

# A release waits for two healthy probes of the new container, twice (candidate, then live):
# a first probe right after the start and one every 10 seconds keep that wait short.
HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --start-interval=1s --retries=3 \
  CMD curl -fsS http://127.0.0.1:80/health || exit 1

CMD ["nginx", "-g", "daemon off;"]
