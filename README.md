# netpro_project
https://coco-kite.net

### メンバー

- 佐藤直弥
- 綱島優太
- 辻颯斗
(50音順)

## 概要

3 年前期**ネットワークプログラミングと演習**の最終課題のプロジェクトレポジトリです。

昨今のSNSの、動画の料理を見て店に行った気になるといった**体験を軽視した**状態に危機感を持ち、
実際にその場所に行かないと投稿を閲覧できないSNSというコンセプトで作成したシステムになります。

『あのお店みんなにも知ってほしいけど大勢に知られたくない』
『ここから見える景色がきれいだから、実際に訪れた人と共有したい』
といったユースケースを想定しています。

## 技術スタック

- **Vite + React + TypeScript** (フロントエンド)
- **Spring + Java** (バックエンド)

## 注意事項

- こまめにコミットをして PR を上げてね
- 各自命名規則等は意識してね
  - [TypeScript 命名規則](https://qiita.com/mistylady/items/21843c01f0b7289a6c83)
  - [React+@ 命名規則](https://note.com/m0t0_taka/n/n059f233429f2)
  - [Java 命名規則](https://qiita.com/rkonno/items/1b30daf83854fecbb814)
  - [Java Spring 命名規則](https://qiita.com/masterpiecehack/items/89bd70a3eacfec9cf166)

### 連絡事項

- フロントエンドとバックエンドを 1 つのレポジトリで管理しているため、全般的なものを除き`.gitignore`ファイルは`/frontend/`, `/backend/`内に各自用意してね

## デプロイ (Docker)

nginx / backend / PostgreSQL を `docker compose` でまとめて起動する。TLS 終端は nginx の前段で行う前提(nginx は平文 HTTP のみ)。

```
cp .env.example .env   # POSTGRES_PASSWORD などを編集
docker compose up -d --build
```

- 受け入れポートは `NGINX_PORT`(デフォルト `24680`)。前段のプロキシはここへ転送する
  - 前段が同一ホストなら `NGINX_BIND=127.0.0.1` を推奨
  - 前段は `Host` と `X-Forwarded-Proto` / `X-Forwarded-For` を付けて転送すること
- `/api/*` は backend(Spring Boot)へ、それ以外はビルド済みフロントエンド(SPA)を nginx が返す。設定は [nginx/default.conf](nginx/default.conf)
- backend / DB のポートはホストに公開しない。DB の初期スキーマは [docker/db/init/01-schema.sql](docker/db/init/01-schema.sql)(ボリューム `db-data` が空の初回起動時のみ実行。スキーマをやり直すときは `docker compose down -v`)
- backend の設定は `backend/src/main/resources/application.properties` ではなく環境変数で渡す(イメージには入らない)

## 環境構築法

多分やらなくて大丈夫だと思う...

### フロントエンド

**履歴**

```
npm create vite@latest
  Project name: frontend
  Select a framework: › React
  Select a variant: › TypeScript
cd frontend
npm install
npm install tailwindcss @tailwindcss/vite
```

**多分こっちだけすればいいかな**

```
cd frontend
npm install
npm run dev
```

### バックエンド

```
Spring Boot Extension Packが入っていることを確認
上部の検索欄で
java: Create Java Project
Spring Boot
Maven Project
3.5.0
Java
jp.ac.dendai
backend
Jar
21
Spring Webs
net_projectディレクトリを選択

cd backend
mvn clean install
mvn spring-boot:run
```
