FROM alpine:latest

WORKDIR /app

RUN apk add --no-cache wget unzip

RUN wget https://github.com/pocketbase/pocketbase/releases/latest/download/pocketbase_0.22.12_linux_amd64.zip \
    && unzip pocketbase_0.22.12_linux_amd64.zip \
    && rm pocketbase_0.22.12_linux_amd64.zip \
    && chmod +x pocketbase

COPY . .

EXPOSE 10000

CMD ["./pocketbase", "serve", "--http=0.0.0.0:10000"]
