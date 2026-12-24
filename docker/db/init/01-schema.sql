-- postgres イメージの初回起動時 (データディレクトリが空のとき) のみ実行される。
-- DB (netpro) とユーザーは POSTGRES_DB / POSTGRES_USER で作成済み。
-- DB_dump/db_create.sql (pg_dump) からテーブル定義のみを抜粋し、OWNER 指定等を除いたもの。
-- スキーマを変更したら DB_dump 側とこのファイルの両方を更新すること。

CREATE TABLE public.users (
    user_id character varying(21) NOT NULL,
    CONSTRAINT users_pkey PRIMARY KEY (user_id)
);

CREATE TABLE public.points (
    point_id  character varying(21) NOT NULL,
    latitude  double precision NOT NULL,
    longitude double precision NOT NULL,
    CONSTRAINT points_pkey PRIMARY KEY (point_id)
);

CREATE TABLE public.posts (
    post_id     character varying(21) NOT NULL,
    user_id     character varying(21) NOT NULL,
    point_id    character varying(21) NOT NULL,
    content     text NOT NULL,
    posted_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT posts_pkey PRIMARY KEY (post_id),
    CONSTRAINT posts_point_id_fkey FOREIGN KEY (point_id) REFERENCES public.points(point_id),
    CONSTRAINT posts_user_id_fkey  FOREIGN KEY (user_id)  REFERENCES public.users(user_id)
);

CREATE TABLE public.goods (
    post_id character varying(21) NOT NULL,
    user_id character varying(21) NOT NULL,
    CONSTRAINT goods_pkey PRIMARY KEY (post_id, user_id),
    CONSTRAINT goods_post_id_fkey FOREIGN KEY (post_id) REFERENCES public.posts(post_id),
    CONSTRAINT goods_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id)
);
