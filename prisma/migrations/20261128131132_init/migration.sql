-- CreateEnum
CREATE TYPE "public"."users_role_enum" AS ENUM ('مشتری', 'ادمین');

-- CreateTable
CREATE TABLE "public"."address" (
    "id" BIGSERIAL NOT NULL,
    "user_id" BIGINT NOT NULL,
    "province" VARCHAR NOT NULL DEFAULT '100',
    "city" VARCHAR NOT NULL DEFAULT '60',
    "address" TEXT NOT NULL,
    "plate" VARCHAR NOT NULL DEFAULT '10',
    "unit" VARCHAR NOT NULL DEFAULT '5',
    "Postal code" VARCHAR DEFAULT '30',
    "receiver" VARCHAR NOT NULL DEFAULT '200',
    "phone_number" VARCHAR DEFAULT '15',

    CONSTRAINT "address_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."cart" (
    "id" BIGSERIAL NOT NULL,
    "user_id" BIGINT,
    "created_at" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "cart_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."cart_items" (
    "id" BIGSERIAL NOT NULL,
    "cart_id" BIGINT,
    "product_id" BIGINT,
    "quantity" BIGINT,
    "price" TEXT,
    "size" VARCHAR,
    "unit_price" TEXT,

    CONSTRAINT "cart_items_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."orders" (
    "id" BIGSERIAL NOT NULL,
    "total_price" VARCHAR DEFAULT '30',
    "user_id" BIGINT,
    "address_id" BIGINT,
    "order_date" DATE NOT NULL,
    "order_time" TIME(6) NOT NULL,

    CONSTRAINT "orders_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."orders_item" (
    "id" BIGSERIAL NOT NULL,
    "order_id" BIGINT,
    "product_id" BIGINT,
    "quantity" VARCHAR DEFAULT '3',
    "price" VARCHAR DEFAULT '30',
    "size" TEXT,

    CONSTRAINT "orders_item_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."products" (
    "id" BIGSERIAL NOT NULL,
    "name" VARCHAR NOT NULL DEFAULT '100',
    "category" VARCHAR DEFAULT '60',
    "description" TEXT,
    "image_url" TEXT,

    CONSTRAINT "products_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."submit_address" (
    "id" BIGSERIAL NOT NULL,
    "province" VARCHAR(100) NOT NULL,
    "city" VARCHAR(50) NOT NULL,
    "address" TEXT NOT NULL,
    "plate" VARCHAR(10) NOT NULL,
    "unit" VARCHAR(5) NOT NULL,
    "postal_code" VARCHAR(20),
    "receiver" VARCHAR(50) NOT NULL,
    "phone_number" VARCHAR(15) NOT NULL,

    CONSTRAINT "submit_address_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."users" (
    "id" BIGSERIAL NOT NULL,
    "name" VARCHAR NOT NULL DEFAULT '50',
    "phone_number" VARCHAR NOT NULL DEFAULT '15',
    "password" VARCHAR NOT NULL DEFAULT '30',
    "role" "public"."users_role_enum" DEFAULT 'مشتری',
    "gmail" TEXT,
    "born_date" DATE,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."refresh_token" (
    "id" BIGSERIAL NOT NULL,
    "created_at" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "token" TEXT,
    "user_id" BIGINT NOT NULL,
    "expires_at" TIMESTAMP(6),

    CONSTRAINT "refresh_token_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "public"."products_size" (
    "id" BIGSERIAL NOT NULL,
    "product_id" BIGINT NOT NULL,
    "size" TEXT NOT NULL,
    "price" TEXT NOT NULL,

    CONSTRAINT "products_size_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_phone_number_key" ON "public"."users"("phone_number");

-- CreateIndex
CREATE UNIQUE INDEX "refresh_token_user_id_key" ON "public"."refresh_token"("user_id");

-- AddForeignKey
ALTER TABLE "public"."address" ADD CONSTRAINT "address_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."cart" ADD CONSTRAINT "cart_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."cart_items" ADD CONSTRAINT "cart_items_cart_id_fkey" FOREIGN KEY ("cart_id") REFERENCES "public"."cart"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."cart_items" ADD CONSTRAINT "cart_items_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."orders" ADD CONSTRAINT "orders_address_id_fkey" FOREIGN KEY ("address_id") REFERENCES "public"."submit_address"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."orders" ADD CONSTRAINT "orders_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."orders_item" ADD CONSTRAINT "orders_item_order_id_fkey" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."orders_item" ADD CONSTRAINT "orders_item_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."refresh_token" ADD CONSTRAINT "refresh_token_user_id_fkey" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "public"."products_size" ADD CONSTRAINT "products_size_product_id_fkey" FOREIGN KEY ("product_id") REFERENCES "public"."products"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
