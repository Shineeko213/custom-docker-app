# =========================
# BUILD STAGE
# =========================
FROM node:20-alpine AS builder

WORKDIR /app

COPY package.json ./

RUN npm install

COPY src ./src
COPY index.html ./

# create output folder
RUN mkdir dist

# build JS bundle
RUN npm run build

# copy HTML into dist
RUN cp index.html dist/index.html


# =========================
# PRODUCTION STAGE
# =========================
FROM nginx:alpine

# remove default nginx files
RUN rm -rf /usr/share/nginx/html/*

# copy built app
COPY --from=builder /app/dist /usr/share/nginx/html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]