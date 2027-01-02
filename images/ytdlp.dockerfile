FROM docker.io/library/alpine:3.25.1

RUN apk update && apk add yt-dlp

VOLUME /download
WORKDIR /download

ENTRYPOINT ["yt-dlp", "--no-cache-dir"]
CMD ["--help"]