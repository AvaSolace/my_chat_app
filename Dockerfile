FROM debian:stable-slim

WORKDIR /app

COPY . .

RUN chmod +x pocketbase.exe

EXPOSE 10000

CMD ["./pocketbase.exe", "serve", "--http=0.0.0.0:10000"]