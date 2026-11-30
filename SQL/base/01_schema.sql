CREATE TABLE IF NOT EXISTS public.customers
(
    id uuid NOT NULL,
    name text COLLATE pg_catalog."default" NOT NULL,
    email text COLLATE pg_catalog."default" NOT NULL,
    city text COLLATE pg_catalog."default" NOT NULL,
    is_active boolean NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_pkey PRIMARY KEY (id),
    CONSTRAINT customers_email_unique UNIQUE (email),
    CONSTRAINT customers_name_not_blank CHECK (btrim(name) <> ''::text) NOT VALID,
    CONSTRAINT customers_email_contains_at CHECK (email LIKE '%@%'::text) NOT VALID
);

CREATE TABLE IF NOT EXISTS public.products
(
    id uuid NOT NULL,
    title text COLLATE pg_catalog."default" NOT NULL,
    category text COLLATE pg_catalog."default" NOT NULL,
    price numeric(12,2) NOT NULL DEFAULT 0.00,
    product_quantity bigint NOT NULL DEFAULT 0,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (id),
    CONSTRAINT products_price_nonnegative CHECK (price >= 0::numeric) NOT VALID,
    CONSTRAINT products_title_not_blank CHECK (btrim(title) <> ''::text) NOT VALID
);