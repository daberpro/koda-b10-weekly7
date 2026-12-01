FROM node:24.22.3-trixie AS builder

WORKDIR /var/WargaReport
COPY . .
RUN npm install -g pnpm && pnpm install --frozen-lockfile && pnpm run build

FROM nginx:stable-alpine3.24-perl

WORKDIR /var/WargaReport
RUN mkdir /etc/nginx/sites-available && mkdir /etc/nginx/sites-enabled
COPY --from=builder /var/WargaReport/dist .
COPY --from=builder /var/WargaReport/nginx/ /etc/nginx/sites-available
RUN ln -s /etc/nginx/sites-available/public.conf /etc/nginx/sites-enabled/public.conf
RUN sed -i 's|include /etc/nginx/conf\.d/\*\.conf;|include /etc/nginx/sites-enabled/*.conf;|g' /etc/nginx/nginx.conf


CMD [ "nginx", "-g", "daemon off;" ]
