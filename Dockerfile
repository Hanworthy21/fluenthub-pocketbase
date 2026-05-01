FROM alpine:3.19

ARG PB_VERSION=0.22.21

RUN apk add --no-cache ca-certificates unzip wget

WORKDIR /pb

# Download PocketBase (linux amd64 binary)
RUN wget https://github.com/pocketbase/pocketbase/releases/download/v${PB_VERSION}/pocketbase_${PB_VERSION}_linux_amd64.zip \
    && unzip pocketbase_${PB_VERSION}_linux_amd64.zip \
    && rm pocketbase_${PB_VERSION}_linux_amd64.zip

# Render injects $PORT; default to 8080 locally
ENV PORT=8080
EXPOSE 8080

CMD sh -c "/pb/pocketbase serve --http=0.0.0.0:${PORT} --dir=/pb/pb_data"
