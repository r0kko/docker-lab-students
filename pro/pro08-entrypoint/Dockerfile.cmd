FROM python:3.8-slim
WORKDIR /app
COPY --chmod=755 app.sh .
CMD ["./app.sh"]
