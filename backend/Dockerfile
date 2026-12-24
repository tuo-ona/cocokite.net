# syntax=docker/dockerfile:1

# ---- ビルド -----------------------------------------------------------------
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build

# 依存関係を先に解決してレイヤーキャッシュを効かせる
COPY pom.xml ./
RUN --mount=type=cache,target=/root/.m2 mvn -B -q dependency:go-offline

COPY src ./src
RUN --mount=type=cache,target=/root/.m2 mvn -B -q package -DskipTests

# ---- 実行 -------------------------------------------------------------------
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

RUN addgroup -S app && adduser -S -G app app

COPY --from=build /build/target/*.jar /app/app.jar

USER app
EXPOSE 8080

# DB 接続情報などは環境変数 (SPRING_DATASOURCE_* 等) で渡す。docker-compose.yml 参照
ENV JAVA_OPTS="-XX:MaxRAMPercentage=75"
ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar /app/app.jar"]
