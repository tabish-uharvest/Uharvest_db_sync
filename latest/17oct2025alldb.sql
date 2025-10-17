--
-- PostgreSQL database cluster dump
--

\restrict MBnfRAuHxQGrJbbHfUbkoY0Xs7L0r5CwQNmV3yjEZSBbvyG3iCsaNUrDXEyQwHN

SET default_transaction_read_only = off;

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;

--
-- Roles
--

CREATE ROLE postgres;
ALTER ROLE postgres WITH SUPERUSER INHERIT CREATEROLE CREATEDB LOGIN REPLICATION BYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:q056v4WbmmI4kRLjxEJQ+A==$QNGpSEpd4Xv3riW7SjWBCNmQWTFO95x8G9KWV4HGwuM=:rDUq3UZvZAkk4ERl5hmT5m4i8bQRkvP4668jXr/jiQY=';
CREATE ROLE uharvest;
ALTER ROLE uharvest WITH NOSUPERUSER INHERIT NOCREATEROLE NOCREATEDB LOGIN NOREPLICATION NOBYPASSRLS PASSWORD 'SCRAM-SHA-256$4096:5eB0w3XUpZVoKAs5joZf7Q==$1hOrCur4d0W5hEIj4oOJbzI03Oyhzycngp6IymegLz0=:EHPnsM+25ue/Z4ge0cAJLrsGLs3GcazWMT9TCQ935nQ=';

--
-- User Configurations
--








\unrestrict MBnfRAuHxQGrJbbHfUbkoY0Xs7L0r5CwQNmV3yjEZSBbvyG3iCsaNUrDXEyQwHN

--
-- Databases
--

--
-- Database "template1" dump
--

\connect template1

--
-- PostgreSQL database dump
--

\restrict JB5MLsuY47VjubSRfYYooHP0PA7sHScJNbDwsjSHhSRrIxYlMH555LgllOcV54m

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

\unrestrict JB5MLsuY47VjubSRfYYooHP0PA7sHScJNbDwsjSHhSRrIxYlMH555LgllOcV54m

--
-- Database "postgres" dump
--

\connect postgres

--
-- PostgreSQL database dump
--

\restrict 2HKHe3FPzOOrb1bmkNyTSJsuKkpvRLel54O2epuQOf6ZKO6qBtZg9kh4B92EodG

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- PostgreSQL database dump complete
--

\unrestrict 2HKHe3FPzOOrb1bmkNyTSJsuKkpvRLel54O2epuQOf6ZKO6qBtZg9kh4B92EodG

--
-- Database "uharvest_db" dump
--

--
-- PostgreSQL database dump
--

\restrict 7tMNhPxf4ghcab7A58sVifafDpagavSfPaCghagpAFQxz6cSRnOrPam3G7bsDcA

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: uharvest_db; Type: DATABASE; Schema: -; Owner: uharvest
--

CREATE DATABASE uharvest_db WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'English_India.1252';


ALTER DATABASE uharvest_db OWNER TO uharvest;

\unrestrict 7tMNhPxf4ghcab7A58sVifafDpagavSfPaCghagpAFQxz6cSRnOrPam3G7bsDcA
\connect uharvest_db
\restrict 7tMNhPxf4ghcab7A58sVifafDpagavSfPaCghagpAFQxz6cSRnOrPam3G7bsDcA

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: addons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.addons (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    price numeric(10,2) DEFAULT 0.00,
    calories integer DEFAULT 0,
    icon text,
    CONSTRAINT addons_calories_check CHECK ((calories >= 0)),
    CONSTRAINT addons_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.addons OWNER TO postgres;

--
-- Name: ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ingredients (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    image text,
    min_qty_g integer DEFAULT 0,
    max_percent_limit integer DEFAULT 100,
    calories_per_g integer DEFAULT 0,
    emoji text,
    price_per_gram numeric(10,4) DEFAULT 0.00,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ingredients_calories_per_g_check CHECK ((calories_per_g >= 0)),
    CONSTRAINT ingredients_max_percent_limit_check CHECK (((max_percent_limit >= 0) AND (max_percent_limit <= 100))),
    CONSTRAINT ingredients_min_qty_g_check CHECK ((min_qty_g >= 0)),
    CONSTRAINT ingredients_price_per_gram_check CHECK ((price_per_gram >= (0)::numeric))
);


ALTER TABLE public.ingredients OWNER TO postgres;

--
-- Name: machine_addons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.machine_addons (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    machine_id uuid NOT NULL,
    addon_id uuid NOT NULL,
    qty_available integer DEFAULT 0,
    low_stock_threshold integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT machine_addons_low_stock_threshold_check CHECK ((low_stock_threshold >= 0)),
    CONSTRAINT machine_addons_qty_available_check CHECK ((qty_available >= 0))
);


ALTER TABLE public.machine_addons OWNER TO postgres;

--
-- Name: machine_ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.machine_ingredients (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    machine_id uuid NOT NULL,
    ingredient_id uuid NOT NULL,
    qty_available_g integer DEFAULT 0,
    low_stock_threshold_g integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT machine_ingredients_low_stock_threshold_g_check CHECK ((low_stock_threshold_g >= 0)),
    CONSTRAINT machine_ingredients_qty_available_g_check CHECK ((qty_available_g >= 0))
);


ALTER TABLE public.machine_ingredients OWNER TO postgres;

--
-- Name: order_addons; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_addons (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    order_id uuid NOT NULL,
    addon_id uuid,
    qty integer DEFAULT 1,
    calories integer DEFAULT 0,
    CONSTRAINT order_addons_calories_check CHECK ((calories >= 0)),
    CONSTRAINT order_addons_qty_check CHECK ((qty > 0))
);


ALTER TABLE public.order_addons OWNER TO postgres;

--
-- Name: order_items; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.order_items (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    order_id uuid NOT NULL,
    ingredient_id uuid,
    qty_ml integer DEFAULT 0,
    grams_used integer DEFAULT 0,
    calories integer DEFAULT 0,
    CONSTRAINT order_items_calories_check CHECK ((calories >= 0)),
    CONSTRAINT order_items_grams_used_check CHECK ((grams_used >= 0)),
    CONSTRAINT order_items_qty_ml_check CHECK ((qty_ml >= 0))
);


ALTER TABLE public.order_items OWNER TO postgres;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid,
    machine_id uuid,
    total_price numeric(10,2) DEFAULT 0.00,
    total_calories integer DEFAULT 0,
    status text DEFAULT 'processing'::text,
    session_id text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'processing'::text, 'completed'::text, 'failed'::text, 'cancelled'::text]))),
    CONSTRAINT orders_total_calories_check CHECK ((total_calories >= 0)),
    CONSTRAINT orders_total_price_check CHECK ((total_price >= (0)::numeric))
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- Name: preset_ingredients; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.preset_ingredients (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    preset_id uuid NOT NULL,
    ingredient_id uuid NOT NULL,
    percent integer NOT NULL,
    grams_used integer DEFAULT 0,
    calories integer DEFAULT 0,
    CONSTRAINT preset_ingredients_calories_check CHECK ((calories >= 0)),
    CONSTRAINT preset_ingredients_grams_used_check CHECK ((grams_used >= 0)),
    CONSTRAINT preset_ingredients_percent_check CHECK (((percent >= 0) AND (percent <= 100)))
);


ALTER TABLE public.preset_ingredients OWNER TO postgres;

--
-- Name: presets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.presets (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    category text NOT NULL,
    price numeric(10,2) DEFAULT 0.00,
    calories integer DEFAULT 0,
    description text,
    image text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT presets_calories_check CHECK ((calories >= 0)),
    CONSTRAINT presets_category_check CHECK ((category = ANY (ARRAY['smoothie'::text, 'salad'::text]))),
    CONSTRAINT presets_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.presets OWNER TO postgres;

--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text,
    email text,
    phone text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- Name: vending_machines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vending_machines (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    location text NOT NULL,
    status text DEFAULT 'active'::text,
    cups_qty integer DEFAULT 0,
    bowls_qty integer DEFAULT 0,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT vending_machines_bowls_qty_check CHECK ((bowls_qty >= 0)),
    CONSTRAINT vending_machines_cups_qty_check CHECK ((cups_qty >= 0)),
    CONSTRAINT vending_machines_status_check CHECK ((status = ANY (ARRAY['active'::text, 'maintenance'::text, 'inactive'::text])))
);


ALTER TABLE public.vending_machines OWNER TO postgres;

--
-- Name: v_machine_addon_inventory; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_machine_addon_inventory AS
 SELECT vm.id AS machine_id,
    vm.location AS machine_location,
    vm.status AS machine_status,
    a.id AS addon_id,
    a.name AS addon_name,
    a.icon AS addon_icon,
    a.price AS addon_price,
    a.calories AS addon_calories,
    ma.qty_available,
    ma.low_stock_threshold,
        CASE
            WHEN (ma.qty_available = 0) THEN 'OUT_OF_STOCK'::text
            WHEN (ma.qty_available <= ma.low_stock_threshold) THEN 'LOW_STOCK'::text
            ELSE 'AVAILABLE'::text
        END AS stock_status,
    round((((ma.qty_available)::numeric / (NULLIF(ma.low_stock_threshold, 0))::numeric) * (100)::numeric), 2) AS stock_percentage,
    ma.created_at AS inventory_updated_at
   FROM ((public.machine_addons ma
     JOIN public.vending_machines vm ON ((ma.machine_id = vm.id)))
     JOIN public.addons a ON ((ma.addon_id = a.id)))
  ORDER BY vm.location, a.name;


ALTER VIEW public.v_machine_addon_inventory OWNER TO postgres;

--
-- Name: v_machine_ingredient_inventory; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_machine_ingredient_inventory AS
 SELECT vm.id AS machine_id,
    vm.location AS machine_location,
    vm.status AS machine_status,
    i.id AS ingredient_id,
    i.name AS ingredient_name,
    i.emoji AS ingredient_emoji,
    i.price_per_gram,
    i.calories_per_g,
    i.max_percent_limit,
    mi.qty_available_g,
    mi.low_stock_threshold_g,
        CASE
            WHEN (mi.qty_available_g = 0) THEN 'OUT_OF_STOCK'::text
            WHEN (mi.qty_available_g <= mi.low_stock_threshold_g) THEN 'LOW_STOCK'::text
            ELSE 'AVAILABLE'::text
        END AS stock_status,
    round((((mi.qty_available_g)::numeric / (NULLIF(mi.low_stock_threshold_g, 0))::numeric) * (100)::numeric), 2) AS stock_percentage,
    mi.created_at AS inventory_updated_at,
    i.min_qty_g
   FROM ((public.machine_ingredients mi
     JOIN public.vending_machines vm ON ((mi.machine_id = vm.id)))
     JOIN public.ingredients i ON ((mi.ingredient_id = i.id)))
  ORDER BY vm.location, i.name;


ALTER VIEW public.v_machine_ingredient_inventory OWNER TO postgres;

--
-- Name: v_complete_machine_inventory; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_complete_machine_inventory AS
 SELECT v_machine_ingredient_inventory.machine_id,
    v_machine_ingredient_inventory.machine_location,
    v_machine_ingredient_inventory.machine_status,
    'ingredient'::text AS item_type,
    v_machine_ingredient_inventory.ingredient_id AS item_id,
    v_machine_ingredient_inventory.ingredient_name AS item_name,
    v_machine_ingredient_inventory.ingredient_emoji AS item_icon,
    v_machine_ingredient_inventory.price_per_gram AS item_price,
    v_machine_ingredient_inventory.calories_per_g AS item_calories,
    v_machine_ingredient_inventory.qty_available_g AS quantity_available,
    v_machine_ingredient_inventory.low_stock_threshold_g AS low_stock_threshold,
    v_machine_ingredient_inventory.stock_status,
    v_machine_ingredient_inventory.stock_percentage,
    v_machine_ingredient_inventory.inventory_updated_at,
    v_machine_ingredient_inventory.max_percent_limit
   FROM public.v_machine_ingredient_inventory
UNION ALL
 SELECT v_machine_addon_inventory.machine_id,
    v_machine_addon_inventory.machine_location,
    v_machine_addon_inventory.machine_status,
    'addon'::text AS item_type,
    v_machine_addon_inventory.addon_id AS item_id,
    v_machine_addon_inventory.addon_name AS item_name,
    v_machine_addon_inventory.addon_icon AS item_icon,
    v_machine_addon_inventory.addon_price AS item_price,
    v_machine_addon_inventory.addon_calories AS item_calories,
    v_machine_addon_inventory.qty_available AS quantity_available,
    v_machine_addon_inventory.low_stock_threshold,
    v_machine_addon_inventory.stock_status,
    v_machine_addon_inventory.stock_percentage,
    v_machine_addon_inventory.inventory_updated_at,
    NULL::integer AS max_percent_limit
   FROM public.v_machine_addon_inventory
  ORDER BY 2, 4, 6;


ALTER VIEW public.v_complete_machine_inventory OWNER TO postgres;

--
-- Name: v_available_items_per_machine; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_available_items_per_machine AS
 SELECT machine_id,
    machine_location,
    machine_status,
    item_type,
    item_id,
    item_name,
    item_icon,
    item_price,
    item_calories,
    quantity_available,
    max_percent_limit
   FROM public.v_complete_machine_inventory
  WHERE ((stock_status = 'AVAILABLE'::text) AND (machine_status = 'active'::text))
  ORDER BY machine_location, item_type, item_name;


ALTER VIEW public.v_available_items_per_machine OWNER TO postgres;

--
-- Name: v_complete_order_details; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_complete_order_details AS
 SELECT o.id AS order_id,
    o.session_id,
    o.status AS order_status,
    o.total_price,
    o.total_calories,
    o.created_at AS order_date,
    u.name AS customer_name,
    u.email AS customer_email,
    vm.location AS machine_location,
    string_agg(DISTINCT (((i.name || ' ('::text) || oi.grams_used) || 'g)'::text), ', '::text) AS ingredients_used,
    string_agg(DISTINCT (((a.name || ' (x'::text) || oa.qty) || ')'::text), ', '::text) AS addons_used,
    count(DISTINCT oi.id) AS total_ingredients,
    count(DISTINCT oa.id) AS total_addons,
    COALESCE(sum(DISTINCT oi.calories), (0)::bigint) AS calories_from_ingredients,
    COALESCE(sum(DISTINCT oa.calories), (0)::bigint) AS calories_from_addons,
    COALESCE(sum(DISTINCT ((oi.grams_used)::numeric * i.price_per_gram)), (0)::numeric) AS cost_from_ingredients,
    COALESCE(sum(DISTINCT (a.price * (oa.qty)::numeric)), (0)::numeric) AS cost_from_addons
   FROM ((((((public.orders o
     LEFT JOIN public.users u ON ((o.user_id = u.id)))
     LEFT JOIN public.vending_machines vm ON ((o.machine_id = vm.id)))
     LEFT JOIN public.order_items oi ON ((o.id = oi.order_id)))
     LEFT JOIN public.ingredients i ON ((oi.ingredient_id = i.id)))
     LEFT JOIN public.order_addons oa ON ((o.id = oa.order_id)))
     LEFT JOIN public.addons a ON ((oa.addon_id = a.id)))
  GROUP BY o.id, o.session_id, o.status, o.total_price, o.total_calories, o.created_at, u.name, u.email, vm.location
  ORDER BY o.created_at DESC;


ALTER VIEW public.v_complete_order_details OWNER TO postgres;

--
-- Name: v_low_stock_alerts; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_low_stock_alerts AS
 SELECT 'ingredient'::text AS item_type,
    vm.location AS machine_location,
    i.name AS item_name,
    i.emoji AS item_icon,
    mi.qty_available_g AS current_stock,
    mi.low_stock_threshold_g AS threshold,
    'grams'::text AS unit,
        CASE
            WHEN (mi.qty_available_g = 0) THEN 'CRITICAL - OUT OF STOCK'::text
            WHEN (mi.qty_available_g <= mi.low_stock_threshold_g) THEN 'WARNING - LOW STOCK'::text
            ELSE NULL::text
        END AS alert_level,
        CASE
            WHEN (mi.qty_available_g = 0) THEN 1
            ELSE 2
        END AS priority_order,
    mi.created_at AS last_updated
   FROM ((public.machine_ingredients mi
     JOIN public.vending_machines vm ON ((mi.machine_id = vm.id)))
     JOIN public.ingredients i ON ((mi.ingredient_id = i.id)))
  WHERE (mi.qty_available_g <= mi.low_stock_threshold_g)
UNION ALL
 SELECT 'addon'::text AS item_type,
    vm.location AS machine_location,
    a.name AS item_name,
    a.icon AS item_icon,
    ma.qty_available AS current_stock,
    ma.low_stock_threshold AS threshold,
    'units'::text AS unit,
        CASE
            WHEN (ma.qty_available = 0) THEN 'CRITICAL - OUT OF STOCK'::text
            WHEN (ma.qty_available <= ma.low_stock_threshold) THEN 'WARNING - LOW STOCK'::text
            ELSE NULL::text
        END AS alert_level,
        CASE
            WHEN (ma.qty_available = 0) THEN 1
            ELSE 2
        END AS priority_order,
    ma.created_at AS last_updated
   FROM ((public.machine_addons ma
     JOIN public.vending_machines vm ON ((ma.machine_id = vm.id)))
     JOIN public.addons a ON ((ma.addon_id = a.id)))
  WHERE (ma.qty_available <= ma.low_stock_threshold)
  ORDER BY 9, 2, 1, 3;


ALTER VIEW public.v_low_stock_alerts OWNER TO postgres;

--
-- Name: v_machine_dashboard; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_machine_dashboard AS
 SELECT vm.id AS machine_id,
    vm.location AS machine_location,
    vm.status AS machine_status,
    vm.cups_qty,
    vm.bowls_qty,
    count(DISTINCT mi.ingredient_id) AS total_ingredients,
    count(DISTINCT ma.addon_id) AS total_addons,
    count(DISTINCT mi.ingredient_id) FILTER (WHERE (mi.qty_available_g > mi.low_stock_threshold_g)) AS ingredients_in_stock,
    count(DISTINCT mi.ingredient_id) FILTER (WHERE ((mi.qty_available_g <= mi.low_stock_threshold_g) AND (mi.qty_available_g > 0))) AS ingredients_low_stock,
    count(DISTINCT mi.ingredient_id) FILTER (WHERE (mi.qty_available_g = 0)) AS ingredients_out_of_stock,
    count(DISTINCT ma.addon_id) FILTER (WHERE (ma.qty_available > ma.low_stock_threshold)) AS addons_in_stock,
    count(DISTINCT ma.addon_id) FILTER (WHERE ((ma.qty_available <= ma.low_stock_threshold) AND (ma.qty_available > 0))) AS addons_low_stock,
    count(DISTINCT ma.addon_id) FILTER (WHERE (ma.qty_available = 0)) AS addons_out_of_stock,
    count(DISTINCT o.id) FILTER (WHERE (o.created_at >= (CURRENT_DATE - '30 days'::interval))) AS orders_last_30_days,
    COALESCE(sum(o.total_price) FILTER (WHERE (o.created_at >= (CURRENT_DATE - '30 days'::interval))), (0)::numeric) AS revenue_last_30_days,
    max(o.created_at) AS last_order_date,
    count(DISTINCT o.id) FILTER (WHERE (o.created_at >= CURRENT_DATE)) AS orders_today
   FROM (((public.vending_machines vm
     LEFT JOIN public.machine_ingredients mi ON ((vm.id = mi.machine_id)))
     LEFT JOIN public.machine_addons ma ON ((vm.id = ma.machine_id)))
     LEFT JOIN public.orders o ON ((vm.id = o.machine_id)))
  GROUP BY vm.id, vm.location, vm.status, vm.cups_qty, vm.bowls_qty
  ORDER BY vm.location;


ALTER VIEW public.v_machine_dashboard OWNER TO postgres;

--
-- Name: v_order_addons_details; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_order_addons_details AS
 SELECT oa.id AS order_addon_id,
    o.id AS order_id,
    o.session_id,
    o.status AS order_status,
    o.created_at AS order_date,
    vm.location AS machine_location,
    a.id AS addon_id,
    a.name AS addon_name,
    a.icon AS addon_icon,
    a.price AS addon_unit_price,
    a.calories AS addon_unit_calories,
    oa.qty AS addon_quantity,
    oa.calories AS total_calories_from_addon,
    round((a.price * (oa.qty)::numeric), 2) AS total_addon_cost,
    u.name AS customer_name
   FROM ((((public.order_addons oa
     JOIN public.orders o ON ((oa.order_id = o.id)))
     LEFT JOIN public.addons a ON ((oa.addon_id = a.id)))
     LEFT JOIN public.users u ON ((o.user_id = u.id)))
     LEFT JOIN public.vending_machines vm ON ((o.machine_id = vm.id)))
  ORDER BY o.created_at DESC, oa.id;


ALTER VIEW public.v_order_addons_details OWNER TO postgres;

--
-- Name: v_order_items_details; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_order_items_details AS
 SELECT oi.id AS order_item_id,
    o.id AS order_id,
    o.session_id,
    o.status AS order_status,
    o.created_at AS order_date,
    vm.location AS machine_location,
    i.id AS ingredient_id,
    i.name AS ingredient_name,
    i.emoji AS ingredient_emoji,
    i.price_per_gram,
    oi.qty_ml,
    oi.grams_used,
    oi.calories AS calories_from_ingredient,
    round(((oi.grams_used)::numeric * i.price_per_gram), 4) AS ingredient_cost,
    u.name AS customer_name
   FROM ((((public.order_items oi
     JOIN public.orders o ON ((oi.order_id = o.id)))
     LEFT JOIN public.ingredients i ON ((oi.ingredient_id = i.id)))
     LEFT JOIN public.users u ON ((o.user_id = u.id)))
     LEFT JOIN public.vending_machines vm ON ((o.machine_id = vm.id)))
  ORDER BY o.created_at DESC, oi.id;


ALTER VIEW public.v_order_items_details OWNER TO postgres;

--
-- Name: v_order_summary; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_order_summary AS
 SELECT o.id AS order_id,
    o.session_id,
    o.status AS order_status,
    o.total_price,
    o.total_calories,
    o.created_at AS order_date,
    u.id AS user_id,
    u.name AS customer_name,
    u.email AS customer_email,
    u.phone AS customer_phone,
    vm.id AS machine_id,
    vm.location AS machine_location,
    vm.status AS machine_status
   FROM ((public.orders o
     LEFT JOIN public.users u ON ((o.user_id = u.id)))
     LEFT JOIN public.vending_machines vm ON ((o.machine_id = vm.id)))
  ORDER BY o.created_at DESC;


ALTER VIEW public.v_order_summary OWNER TO postgres;

--
-- Name: v_preset_availability_per_machine; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_preset_availability_per_machine AS
 SELECT DISTINCT vm.id AS machine_id,
    vm.location AS machine_location,
    p.id AS preset_id,
    p.name AS preset_name,
    p.category AS preset_category,
    p.price AS preset_price,
    p.calories AS preset_calories,
    p.description AS preset_description,
    p.image AS preset_image,
        CASE
            WHEN (count(pi.ingredient_id) = count(mi.ingredient_id) FILTER (WHERE (mi.qty_available_g >= pi.grams_used))) THEN 'AVAILABLE'::text
            ELSE 'UNAVAILABLE'::text
        END AS availability_status,
    string_agg(
        CASE
            WHEN ((mi.qty_available_g < pi.grams_used) OR (mi.qty_available_g IS NULL)) THEN i.name
            ELSE NULL::text
        END, ', '::text) AS missing_ingredients
   FROM ((((public.vending_machines vm
     CROSS JOIN public.presets p)
     JOIN public.preset_ingredients pi ON ((p.id = pi.preset_id)))
     JOIN public.ingredients i ON ((pi.ingredient_id = i.id)))
     LEFT JOIN public.machine_ingredients mi ON (((vm.id = mi.machine_id) AND (pi.ingredient_id = mi.ingredient_id))))
  WHERE (vm.status = 'active'::text)
  GROUP BY vm.id, vm.location, p.id, p.name, p.category, p.price, p.calories, p.description, p.image
  ORDER BY vm.location, p.category, p.name;


ALTER VIEW public.v_preset_availability_per_machine OWNER TO postgres;

--
-- Name: v_preset_details; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_preset_details AS
 SELECT p.id AS preset_id,
    p.name AS preset_name,
    p.category AS preset_category,
    p.price AS preset_price,
    p.calories AS preset_total_calories,
    p.description AS preset_description,
    p.image AS preset_image,
    p.created_at AS preset_created_at,
    i.id AS ingredient_id,
    i.name AS ingredient_name,
    i.emoji AS ingredient_emoji,
    i.price_per_gram AS ingredient_price_per_gram,
    i.calories_per_g AS ingredient_calories_per_g,
    pi.percent AS ingredient_percent,
    pi.grams_used AS ingredient_grams_used,
    pi.calories AS ingredient_calories_in_preset,
    round(((pi.grams_used)::numeric * i.price_per_gram), 4) AS ingredient_cost_in_preset
   FROM ((public.presets p
     JOIN public.preset_ingredients pi ON ((p.id = pi.preset_id)))
     JOIN public.ingredients i ON ((pi.ingredient_id = i.id)))
  ORDER BY p.name, pi.percent DESC;


ALTER VIEW public.v_preset_details OWNER TO postgres;

--
-- Data for Name: addons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.addons (id, name, price, calories, icon) FROM stdin;
7d93f409-5751-4011-a1f9-04d131b10486	Protein Powder	2.50	8	💪
f53592a6-c8a3-40ca-80b3-5a46534f88eb	Strawberries	1.00	0	🍓
f428d78f-93cb-4eef-a35b-ee43f2035e66	Blueberries	0.75	1	🫐
c40d256f-7832-4f6d-881d-cecb2dff07c3	Almonds	1.50	12	🥜
5a22f9e9-7af5-4216-9f17-32885c15f365	Cashew nuts	0.50	11	🌰
0dabaaf3-3abb-43d2-9444-c9c374d3838e	Chocolate	1.00	11	🍫
\.


--
-- Data for Name: ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ingredients (id, name, image, min_qty_g, max_percent_limit, calories_per_g, emoji, price_per_gram, created_at) FROM stdin;
3a0b1590-8601-4925-bb00-21f1fb24bfc5	Banana	\N	24	40	1	🍌	0.0015	2025-07-02 17:05:38.661504
36632178-e7e3-41ad-8e35-ea87cb76037f	Blueberry	\N	24	30	1	🫐	0.0025	2025-07-02 17:05:38.661504
e02995f0-de4a-4f37-91a5-db7fff6771f0	Coconut Water	\N	24	50	0	🥥	0.0008	2025-07-02 17:05:38.661504
adf39c14-3889-4b92-8107-3e35bc37393e	Almond Milk	\N	24	60	0	🥛	0.0010	2025-07-02 17:05:38.661504
2a748988-3600-4022-b82a-a7f80b2ca414	Greek Yogurt	\N	24	40	1	🥛	0.0016	2025-07-02 17:05:38.661504
4ece7947-e53d-4f29-9ba9-553639e5c9a8	Mixed Greens	\N	24	40	0	🥗	0.0020	2025-07-02 17:05:38.661504
d4105b37-017b-4ae8-826d-08f4802a6d49	Cherry Tomatoes	\N	24	30	0	🍅	0.0025	2025-07-02 17:05:38.661504
6e37e51e-e87a-4f3d-8f77-f48a468edb82	Carrots	\N	24	30	0	🥕	0.0018	2025-07-02 17:05:38.661504
707bb543-4cfb-4dc3-99e3-574aee9f633c	Red Onion	\N	24	20	0	🧅	0.0014	2025-07-02 17:05:38.661504
eb19a024-8421-4e43-bd40-2ad9a1aac673	Chickpeas	\N	24	30	2	🫘	0.0028	2025-07-02 17:05:38.661504
b028ed10-419c-4fe4-9ec9-0f206cf58cff	Pineapple	\N	24	40	1	🍍	0.0018	2025-07-02 17:05:38.661504
fdea02c2-8b1e-42c2-973b-e2689be84183	Strawberry	\N	24	30	1	🍓	0.0020	2025-07-02 17:05:38.661504
31fb9bd3-7f3d-4f4c-a668-e33f36e8b43b	Kale	\N	24	20	0	🥬	0.0014	2025-07-02 17:05:38.661504
784f94b7-40f5-402b-ba5a-1976b7a1fcb9	Cucumber	\N	24	30	0	🥒	0.0015	2025-07-02 17:05:38.661504
d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	Bell Peppers	\N	24	30	0	🫑	0.0022	2025-07-02 17:05:38.661504
68b3b360-f1d3-4d22-8eee-cd29af453d13	Feta Cheese	\N	24	20	3	🧀	0.0035	2025-07-02 17:05:38.661504
bd41b0b8-a23e-4371-91fc-a8eea5ff4135	Olive Oil	\N	24	10	9	🫒	0.0050	2025-07-02 17:05:38.661504
d540529b-0333-4e78-94a7-ec098cb32b2b	Avocado	\N	24	30	2	🥑	0.0040	2025-07-02 17:05:38.661504
03358de9-e462-4549-ad88-37701bbe7f73	Mango	\N	24	40	1	🥭	0.0022	2025-07-02 17:05:38.661504
d60fdcf9-b25c-4c7e-98be-85de96b58f1d	Spinach	\N	24	30	0	🥬	0.0012	2025-07-02 17:05:38.661504
\.


--
-- Data for Name: machine_addons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.machine_addons (id, machine_id, addon_id, qty_available, low_stock_threshold, created_at) FROM stdin;
805a00a8-cf3b-436e-bdff-e442ccec7e66	aa45858d-3d2d-4099-95b6-39613e99484d	7d93f409-5751-4011-a1f9-04d131b10486	18	5	2025-07-04 06:02:49.233032
128aee19-79df-469d-b540-c0ba69ca921a	aa45858d-3d2d-4099-95b6-39613e99484d	f53592a6-c8a3-40ca-80b3-5a46534f88eb	28	8	2025-07-04 06:02:49.233032
7705aca3-e2cd-455d-82b6-1b535b82ba61	aa45858d-3d2d-4099-95b6-39613e99484d	f428d78f-93cb-4eef-a35b-ee43f2035e66	22	6	2025-07-04 06:02:49.233032
d77f7011-7a62-4e41-846c-d4f72c28f20a	aa45858d-3d2d-4099-95b6-39613e99484d	c40d256f-7832-4f6d-881d-cecb2dff07c3	26	7	2025-07-04 06:02:49.233032
babf57d3-f0e4-49ce-86d1-33d8955be397	aa45858d-3d2d-4099-95b6-39613e99484d	5a22f9e9-7af5-4216-9f17-32885c15f365	35	10	2025-07-04 06:02:49.233032
fdffad9f-7386-4871-bf68-48384c7d1185	c2d72758-ad10-4906-bea7-5b44530f036a	7d93f409-5751-4011-a1f9-04d131b10486	10	7	2025-07-04 06:02:49.233032
b738569d-b7db-4d12-b665-d18e660594b2	c2d72758-ad10-4906-bea7-5b44530f036a	f53592a6-c8a3-40ca-80b3-5a46534f88eb	23	8	2025-07-04 06:02:49.233032
3acf32bd-c027-446b-9414-482315bc72ee	c2d72758-ad10-4906-bea7-5b44530f036a	c40d256f-7832-4f6d-881d-cecb2dff07c3	10	7	2025-07-04 06:02:49.233032
72061bfc-2c64-4657-a094-ab0f93b93528	c2d72758-ad10-4906-bea7-5b44530f036a	f428d78f-93cb-4eef-a35b-ee43f2035e66	5	6	2025-07-04 06:02:49.233032
603c1f79-1a4d-4336-ba2b-01fa2b770cd4	c2d72758-ad10-4906-bea7-5b44530f036a	5a22f9e9-7af5-4216-9f17-32885c15f365	476	20	2025-07-04 06:02:49.233032
96e55750-b249-4d6f-aebf-2f9c3c16a48d	c2d72758-ad10-4906-bea7-5b44530f036a	0dabaaf3-3abb-43d2-9444-c9c374d3838e	480	20	2025-08-05 11:47:03.994142
\.


--
-- Data for Name: machine_ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.machine_ingredients (id, machine_id, ingredient_id, qty_available_g, low_stock_threshold_g, created_at) FROM stdin;
eebe4c24-b0e1-4c57-a9a8-1307d0fb5890	aa45858d-3d2d-4099-95b6-39613e99484d	fdea02c2-8b1e-42c2-973b-e2689be84183	2100	300	2025-07-04 06:02:49.233032
c3690f86-e40a-4e58-b5aa-c46d081a21fd	aa45858d-3d2d-4099-95b6-39613e99484d	36632178-e7e3-41ad-8e35-ea87cb76037f	1500	250	2025-07-04 06:02:49.233032
10c5330f-d380-4b8f-9a17-be7df41c407f	aa45858d-3d2d-4099-95b6-39613e99484d	03358de9-e462-4549-ad88-37701bbe7f73	1800	400	2025-07-04 06:02:49.233032
42759e94-3334-4d8b-82a4-79e5fa1f7ee1	aa45858d-3d2d-4099-95b6-39613e99484d	b028ed10-419c-4fe4-9ec9-0f206cf58cff	1600	350	2025-07-04 06:02:49.233032
cca57432-e644-421c-8b03-1f2fae470b8c	aa45858d-3d2d-4099-95b6-39613e99484d	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	1000	200	2025-07-04 06:02:49.233032
7e3c07aa-2b95-4a5e-b3dd-215f9f6b8127	aa45858d-3d2d-4099-95b6-39613e99484d	31fb9bd3-7f3d-4f4c-a668-e33f36e8b43b	900	200	2025-07-04 06:02:49.233032
bd8224ae-44db-4ef1-a3f8-058e5338c3c5	aa45858d-3d2d-4099-95b6-39613e99484d	e02995f0-de4a-4f37-91a5-db7fff6771f0	5500	1000	2025-07-04 06:02:49.233032
bd01e8ed-9b3c-4cff-a06a-09ef540acada	aa45858d-3d2d-4099-95b6-39613e99484d	adf39c14-3889-4b92-8107-3e35bc37393e	4200	1500	2025-07-04 06:02:49.233032
38ee96d4-b508-4b56-b6b8-0f1cc7ed8ba7	aa45858d-3d2d-4099-95b6-39613e99484d	2a748988-3600-4022-b82a-a7f80b2ca414	2100	500	2025-07-04 06:02:49.233032
9da40082-9a7d-409a-b7b1-a7b5a1753816	aa45858d-3d2d-4099-95b6-39613e99484d	4ece7947-e53d-4f29-9ba9-553639e5c9a8	1300	300	2025-07-04 06:02:49.233032
4cede85a-1dbb-4d91-bcd2-78c59f9b1e3b	aa45858d-3d2d-4099-95b6-39613e99484d	d4105b37-017b-4ae8-826d-08f4802a6d49	1100	250	2025-07-04 06:02:49.233032
a2c483a1-cdb9-4d48-a2b3-99b79fcdfa74	aa45858d-3d2d-4099-95b6-39613e99484d	784f94b7-40f5-402b-ba5a-1976b7a1fcb9	1400	300	2025-07-04 06:02:49.233032
b85104e5-fdcc-4315-b4c9-238b72edf441	aa45858d-3d2d-4099-95b6-39613e99484d	6e37e51e-e87a-4f3d-8f77-f48a468edb82	1200	250	2025-07-04 06:02:49.233032
6e80b550-5357-46e6-998c-f2c5fe21bda8	aa45858d-3d2d-4099-95b6-39613e99484d	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	800	200	2025-07-04 06:02:49.233032
18603ac2-da56-498d-b886-3391b3694397	aa45858d-3d2d-4099-95b6-39613e99484d	707bb543-4cfb-4dc3-99e3-574aee9f633c	550	150	2025-07-04 06:02:49.233032
d63af8ee-c077-470b-abae-ef9b978fd79b	aa45858d-3d2d-4099-95b6-39613e99484d	68b3b360-f1d3-4d22-8eee-cd29af453d13	700	200	2025-07-04 06:02:49.233032
1cdbb52b-f8d2-476b-ad8b-1e86c19681f0	aa45858d-3d2d-4099-95b6-39613e99484d	eb19a024-8421-4e43-bd40-2ad9a1aac673	1100	300	2025-07-04 06:02:49.233032
db8e732f-3e3b-4bb5-9b55-244cecd3945c	aa45858d-3d2d-4099-95b6-39613e99484d	d540529b-0333-4e78-94a7-ec098cb32b2b	850	250	2025-07-04 06:02:49.233032
06bbb008-cd6c-4dfe-b650-08d2d8c44dd2	aa45858d-3d2d-4099-95b6-39613e99484d	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	350	100	2025-07-04 06:02:49.233032
c486ba99-b957-4286-bff5-fe96703a5995	c2d72758-ad10-4906-bea7-5b44530f036a	707bb543-4cfb-4dc3-99e3-574aee9f633c	702	150	2025-07-04 06:02:49.233032
8aafc34f-4d77-4b5a-aba6-0667818793c6	c2d72758-ad10-4906-bea7-5b44530f036a	fdea02c2-8b1e-42c2-973b-e2689be84183	2728	300	2025-07-04 06:02:49.233032
adbff5a3-cc01-4c85-9da2-d112a7d4626c	c2d72758-ad10-4906-bea7-5b44530f036a	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	150	200	2025-07-04 06:02:49.233032
8809d04b-77ec-40e7-8720-cb18314c4c41	aa45858d-3d2d-4099-95b6-39613e99484d	3a0b1590-8601-4925-bb00-21f1fb24bfc5	3200	450	2025-07-04 06:02:49.233032
481971ec-ab71-4ab1-bb00-cf46c4c29116	c2d72758-ad10-4906-bea7-5b44530f036a	784f94b7-40f5-402b-ba5a-1976b7a1fcb9	1780	300	2025-07-04 06:02:49.233032
b47f24e3-fd20-4675-bd09-7f5bce71a491	c2d72758-ad10-4906-bea7-5b44530f036a	68b3b360-f1d3-4d22-8eee-cd29af453d13	732	200	2025-07-04 06:02:49.233032
7cb23460-aea1-4ba3-8dd6-36ac96d95881	c2d72758-ad10-4906-bea7-5b44530f036a	31fb9bd3-7f3d-4f4c-a668-e33f36e8b43b	1052	200	2025-07-04 06:02:49.233032
b1e2f652-01a9-4bec-b704-92eec52dcb63	c2d72758-ad10-4906-bea7-5b44530f036a	2a748988-3600-4022-b82a-a7f80b2ca414	2776	500	2025-07-04 06:02:49.233032
ac307198-9328-4617-9f3f-60f2042e22ed	c2d72758-ad10-4906-bea7-5b44530f036a	b028ed10-419c-4fe4-9ec9-0f206cf58cff	1186	350	2025-07-04 06:02:49.233032
be038048-5a7f-4f7e-97cb-3beb8ed8b638	c2d72758-ad10-4906-bea7-5b44530f036a	36632178-e7e3-41ad-8e35-ea87cb76037f	206	250	2025-07-04 06:02:49.233032
f0aa3df4-7ea3-4ff8-8153-4622228e16c8	c2d72758-ad10-4906-bea7-5b44530f036a	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	1083	200	2025-07-04 06:02:49.233032
0d0537e8-f79a-432e-a9f8-216428f8bae3	c2d72758-ad10-4906-bea7-5b44530f036a	adf39c14-3889-4b92-8107-3e35bc37393e	5356	1500	2025-07-04 06:02:49.233032
27007ace-2762-42cd-bd30-283ed5d177db	c2d72758-ad10-4906-bea7-5b44530f036a	03358de9-e462-4549-ad88-37701bbe7f73	1304	400	2025-07-04 06:02:49.233032
a88b0ccc-7ea5-4dc9-8105-9d15e96aeaee	c2d72758-ad10-4906-bea7-5b44530f036a	4ece7947-e53d-4f29-9ba9-553639e5c9a8	1464	300	2025-07-04 06:02:49.233032
ac850160-ff0c-4f29-93aa-8adff8e94ab5	c2d72758-ad10-4906-bea7-5b44530f036a	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	354	100	2025-07-04 06:02:49.233032
d9dc1119-4889-46e6-9163-0ebbb2b93bf8	c2d72758-ad10-4906-bea7-5b44530f036a	d4105b37-017b-4ae8-826d-08f4802a6d49	216	250	2025-07-04 06:02:49.233032
4b55bb7f-e334-408d-a61e-c76282689e69	c2d72758-ad10-4906-bea7-5b44530f036a	d540529b-0333-4e78-94a7-ec098cb32b2b	206	250	2025-07-04 06:02:49.233032
972350fc-6d3f-413f-8811-83bba497ec27	c2d72758-ad10-4906-bea7-5b44530f036a	e02995f0-de4a-4f37-91a5-db7fff6771f0	6636	1000	2025-07-04 06:02:49.233032
97f96e8e-6bcf-4473-9b5a-f4ab3d9b44cf	c2d72758-ad10-4906-bea7-5b44530f036a	eb19a024-8421-4e43-bd40-2ad9a1aac673	896	300	2025-07-04 06:02:49.233032
1cf77bda-c27f-4922-b661-cc08971668b7	c2d72758-ad10-4906-bea7-5b44530f036a	6e37e51e-e87a-4f3d-8f77-f48a468edb82	318	250	2025-07-04 06:02:49.233032
2f52cc26-b57a-41a9-bf60-65a40e82a97c	c2d72758-ad10-4906-bea7-5b44530f036a	3a0b1590-8601-4925-bb00-21f1fb24bfc5	1630	450	2025-07-04 06:02:49.233032
\.


--
-- Data for Name: order_addons; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_addons (id, order_id, addon_id, qty, calories) FROM stdin;
d52ff34c-ab6c-4a93-8539-878237fb6360	10a78cd1-6bf4-4358-b6cd-0f582af45651	7d93f409-5751-4011-a1f9-04d131b10486	1	95
2de3e6c4-9d0d-43ad-b9ab-c7a42db88e57	101bc4e8-9c55-4a35-a701-496ab68604a2	7d93f409-5751-4011-a1f9-04d131b10486	1	95
7fa410ed-42e7-48df-b1fc-fd5cca651645	6911fc00-6fb6-403a-9b27-f4ba849b3818	7d93f409-5751-4011-a1f9-04d131b10486	1	95
923b7c5b-84a2-45e6-88a0-111ef5137c40	8c8298ae-c902-4db9-ae98-372d291608f2	7d93f409-5751-4011-a1f9-04d131b10486	1	95
0f2b7064-6724-4e77-a469-b2cb1e9bec20	f895f042-da2e-4a48-a2de-4d10b83719e8	7d93f409-5751-4011-a1f9-04d131b10486	1	95
6c058588-cde1-4b24-a669-f8f454ee77fc	fda0c094-4a2c-4b93-b2dc-07549f35091d	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
822d069b-2e1c-4168-af86-e5ca2d0a0c53	fda0c094-4a2c-4b93-b2dc-07549f35091d	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	60
356ddc89-1ce1-40ea-a3e0-c56c080c7c50	fda0c094-4a2c-4b93-b2dc-07549f35091d	5a22f9e9-7af5-4216-9f17-32885c15f365	1	45
8b61ae9a-1c63-4ed7-99b6-9c5ea6d044be	fda0c094-4a2c-4b93-b2dc-07549f35091d	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	64
f93f185b-a308-4bf1-bbd7-23faca2df31e	fda0c094-4a2c-4b93-b2dc-07549f35091d	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	90
af49d17e-7b8a-4e7a-8de6-0068a835b403	fda0c094-4a2c-4b93-b2dc-07549f35091d	7d93f409-5751-4011-a1f9-04d131b10486	1	120
3d420cbf-e31d-4036-b21a-a52f9d599b27	fcd468f5-fe0e-4805-a92c-1797d365c4f3	f53592a6-c8a3-40ca-80b3-5a46534f88eb	2	120
ccb0c450-072a-48b8-842b-3c2c413bf63c	fcd468f5-fe0e-4805-a92c-1797d365c4f3	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	60
35becf1b-9c90-4a7c-9038-4fff42269f71	fcd468f5-fe0e-4805-a92c-1797d365c4f3	5a22f9e9-7af5-4216-9f17-32885c15f365	3	135
1910fc6f-272b-4862-8bd3-38b831409b33	4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
bdc9b1f8-8a7e-44b9-915a-2b0984138d3a	4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	60
e1949a1a-c6ff-4f41-887c-35f780a1d931	4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	f428d78f-93cb-4eef-a35b-ee43f2035e66	2	128
3538f6b1-406b-499d-8d42-8c15e96af41c	a9316883-de0c-4695-95a9-e9d98692f7cf	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	64
062d51af-e830-4189-a94c-26ac14e974a6	a9316883-de0c-4695-95a9-e9d98692f7cf	5a22f9e9-7af5-4216-9f17-32885c15f365	1	45
82b4c85e-ffe1-438b-9d49-40637645ed1f	a9316883-de0c-4695-95a9-e9d98692f7cf	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	60
fdd908ed-ade4-4df7-880f-ab11ebed132d	a9316883-de0c-4695-95a9-e9d98692f7cf	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
91619b65-5bae-4ffd-960b-dde59198ede3	a9316883-de0c-4695-95a9-e9d98692f7cf	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	90
e6184c7d-f4a4-4ff9-9e09-4649fa2a8867	a9316883-de0c-4695-95a9-e9d98692f7cf	7d93f409-5751-4011-a1f9-04d131b10486	1	120
b72770a8-f208-42c1-9b5d-dcfa5791f3c3	536541d1-927c-404e-b693-10ff2dd804ce	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
7a373869-60fd-47d1-a0c8-f66288261d1a	536541d1-927c-404e-b693-10ff2dd804ce	0dabaaf3-3abb-43d2-9444-c9c374d3838e	5	300
abc84688-7c74-4088-9c35-16d308e3f09a	5fc9e92f-13f4-4de5-978e-d12b73f7f262	7d93f409-5751-4011-a1f9-04d131b10486	2	240
24b97327-a12a-4971-b68b-fa626a7af8f1	be4e366f-71b6-4f1f-a8a3-e6aa4a32efa7	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
b01e90bc-ea3a-4132-95d4-c9a283e4d4c1	9337b7c3-934e-4b14-b3be-a4b1b97c0e02	f53592a6-c8a3-40ca-80b3-5a46534f88eb	2	120
17aa6770-a399-4708-9bef-b924c33d427c	b8076bcd-e21c-44b8-87f2-026ccd3e1738	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
e5504e27-0658-446c-884a-553638d41c7c	b8076bcd-e21c-44b8-87f2-026ccd3e1738	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	90
2f2eac1d-242d-4c4b-9e39-c731b69c116f	b8076bcd-e21c-44b8-87f2-026ccd3e1738	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	64
38f68993-0a47-45cc-8f4b-939b7a69d21a	34826691-d1bd-40cd-a0a9-cacdefb82c24	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	60
a787699c-73cf-4f0c-8cf6-66062abcff7a	34826691-d1bd-40cd-a0a9-cacdefb82c24	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	90
9ee3964f-8568-4cf3-9e89-3be7293dfc1c	34826691-d1bd-40cd-a0a9-cacdefb82c24	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	64
3455d8d7-dca7-4664-a375-6c4111496800	34826691-d1bd-40cd-a0a9-cacdefb82c24	5a22f9e9-7af5-4216-9f17-32885c15f365	1	45
aecb1186-cf13-4ab1-b7e2-bf0517032113	34826691-d1bd-40cd-a0a9-cacdefb82c24	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	60
e80c6267-a55d-4ffd-9a0e-05483a1b18e5	6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
b952e1ef-be85-4386-be40-07b253f60353	6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
4c4e8691-aeff-4825-a4db-6116a190aa9c	6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
6210c9db-38e9-4524-9d7b-55b9193aa474	3a3b6818-f0f8-4ecb-82d3-714f97577dc3	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
96969292-68cc-4eca-a94d-a2250ca84703	3a3b6818-f0f8-4ecb-82d3-714f97577dc3	f428d78f-93cb-4eef-a35b-ee43f2035e66	5	5
10877dd2-ffea-4479-82e0-c091a5b4c3de	ac4b2829-eca4-4a14-b95a-7557f3f603a1	5a22f9e9-7af5-4216-9f17-32885c15f365	2	22
8802919a-5948-4f5d-8a10-5d51ef197dff	ac4b2829-eca4-4a14-b95a-7557f3f603a1	c40d256f-7832-4f6d-881d-cecb2dff07c3	3	36
5b2eb7c3-5176-4608-9828-f22616816ac0	ac4b2829-eca4-4a14-b95a-7557f3f603a1	7d93f409-5751-4011-a1f9-04d131b10486	1	8
b10eb322-fdf8-4720-92eb-69ea0a115ca9	93635b7d-081d-4446-9177-9c857fd53c0c	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
428a875e-6a08-49cd-b51a-9d51767557f5	93635b7d-081d-4446-9177-9c857fd53c0c	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
e18968e6-78cd-4955-8197-0d53b023cbc6	93635b7d-081d-4446-9177-9c857fd53c0c	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
e2f4f31b-47ed-4890-883c-230a060aa0cb	93635b7d-081d-4446-9177-9c857fd53c0c	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
19a19ba5-5b63-4d71-b1d8-85251b47e3b6	93635b7d-081d-4446-9177-9c857fd53c0c	7d93f409-5751-4011-a1f9-04d131b10486	1	8
c935f8a9-d5e3-4f26-961a-06d30969c992	93635b7d-081d-4446-9177-9c857fd53c0c	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	0
4b2a4465-c893-4688-85b5-e14f930b149b	219ff559-15d0-46ce-bf5d-a716e26b39df	c40d256f-7832-4f6d-881d-cecb2dff07c3	2	24
cea5ba3b-c996-486e-94ef-d822e7fba9f7	219ff559-15d0-46ce-bf5d-a716e26b39df	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
d022f979-c345-488a-aec4-772ac870ed02	2120af00-1984-4cde-9c9f-8f4d1385d779	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
e205fe09-52c2-4632-af9e-83c03d7a1b79	f6e1f06d-cb7f-43be-8304-4f089d30fc77	c40d256f-7832-4f6d-881d-cecb2dff07c3	3	36
2c661703-c55e-4840-ab54-e9fa333d5111	d3da3b6c-25c0-4fdd-8469-d8124214b821	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
d44b05d7-462c-44d3-add6-728657273cc2	d3da3b6c-25c0-4fdd-8469-d8124214b821	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
9158f64b-cbe3-4730-aa0e-8e374beb3b26	d3da3b6c-25c0-4fdd-8469-d8124214b821	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
2041b565-aef5-42e5-8106-9fe6f7370097	d3da3b6c-25c0-4fdd-8469-d8124214b821	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
30161587-72ef-4cc9-9419-6d59fadb0514	d3da3b6c-25c0-4fdd-8469-d8124214b821	7d93f409-5751-4011-a1f9-04d131b10486	1	8
6c1d1c37-eff1-4eeb-ab59-84f4b1a49105	d3da3b6c-25c0-4fdd-8469-d8124214b821	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	0
a890e22e-0edf-4214-af41-e35928c15f4b	14d932cb-349b-44d6-b3e4-ddbde75b9659	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
ed1fe28b-569d-44f8-88ff-a0ac8c6fdbe3	14d932cb-349b-44d6-b3e4-ddbde75b9659	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
834dc30f-2427-4e5d-9813-fa853c932705	14d932cb-349b-44d6-b3e4-ddbde75b9659	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
a6d424ac-7625-42be-b168-d5b33b2ed63a	14d932cb-349b-44d6-b3e4-ddbde75b9659	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
1415d65a-6804-4898-a35d-f8a5808ecadd	14d932cb-349b-44d6-b3e4-ddbde75b9659	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	0
e5ed8ec7-c414-41ce-87ba-22a1cda315d7	c4e5c27d-1509-4b64-858b-9b9e97321c9e	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
d633569a-7534-4fe8-bc0f-63a9e53dc0f7	c4e5c27d-1509-4b64-858b-9b9e97321c9e	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
7b67298b-3765-4f9c-8400-50350bb5573a	c4e5c27d-1509-4b64-858b-9b9e97321c9e	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
1a4aad1d-1ca5-47cf-b695-18bfee17e529	c4e5c27d-1509-4b64-858b-9b9e97321c9e	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
d8637245-33aa-46bc-8bd7-521ca8378389	c4e5c27d-1509-4b64-858b-9b9e97321c9e	7d93f409-5751-4011-a1f9-04d131b10486	1	8
0d4f3ad1-5027-4491-b5f4-c3a3b0723ecd	c4e5c27d-1509-4b64-858b-9b9e97321c9e	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	0
2862d8ff-6009-4d1a-8f8d-b9df86612a5c	fc63046a-4942-4219-803b-666f04c07c5f	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
fc2f995b-44ea-46a6-aee2-a7c3d9c17ead	fc63046a-4942-4219-803b-666f04c07c5f	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
19335d4f-fe3e-4958-8ae4-7498f39f21fd	fc63046a-4942-4219-803b-666f04c07c5f	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
0a42826f-8422-4fe3-9fe6-4d97bb0fdbe9	fc63046a-4942-4219-803b-666f04c07c5f	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
e9d7aa17-7a4f-43e0-95ac-ea90b604f9ce	fc63046a-4942-4219-803b-666f04c07c5f	7d93f409-5751-4011-a1f9-04d131b10486	1	8
9091360b-836c-4f94-8bbe-a609d22d044b	fc63046a-4942-4219-803b-666f04c07c5f	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	0
bdd09a38-31aa-4f9d-b832-84fd3cea886b	2fd5f1b2-1e44-46eb-aa45-6ed1c6e156f9	7d93f409-5751-4011-a1f9-04d131b10486	5	40
2f240e1b-f9e4-465a-b7cf-9104a3057d46	f315953d-6def-4ce8-a0c9-c0a9086989f2	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
b610ecda-bf4f-44d2-9942-998f8b457fcd	f315953d-6def-4ce8-a0c9-c0a9086989f2	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
d7e1132d-1740-4bc0-ae2a-9496bb555209	f315953d-6def-4ce8-a0c9-c0a9086989f2	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
f351578e-5138-491a-ad11-c1288ffb2f0b	527d4c9a-1afd-437f-886d-58210ba47671	0dabaaf3-3abb-43d2-9444-c9c374d3838e	1	11
1c4b89dd-8bdd-45e2-959c-2e1fcd57a637	527d4c9a-1afd-437f-886d-58210ba47671	7d93f409-5751-4011-a1f9-04d131b10486	1	8
24a09b5f-9065-4800-985b-d37c2ffd9392	527d4c9a-1afd-437f-886d-58210ba47671	f53592a6-c8a3-40ca-80b3-5a46534f88eb	1	0
8f891632-3aa9-4352-9671-c1518ec50df7	32560f89-19da-43fd-a2b3-316528ee2c98	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
a012a8fc-7f4e-45af-b969-d372f4c89b2b	32560f89-19da-43fd-a2b3-316528ee2c98	5a22f9e9-7af5-4216-9f17-32885c15f365	4	44
54a4198d-f1e9-416c-814a-bfbab7a76eef	be3dec3c-2bb6-468e-961c-32d2706c7341	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
e85cfcfd-f119-453f-8f3d-905627b03d9c	be3dec3c-2bb6-468e-961c-32d2706c7341	5a22f9e9-7af5-4216-9f17-32885c15f365	5	55
30d2bf16-94a2-4063-b411-c2e82fb64a96	1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	c40d256f-7832-4f6d-881d-cecb2dff07c3	3	36
4dccd5f2-c172-4d3f-8d94-662a13b2e83e	1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	f428d78f-93cb-4eef-a35b-ee43f2035e66	3	3
6d29bd41-17bb-41fe-af99-653715ae0c8e	d8697c36-94ff-42e0-bdfa-8c398a95f474	c40d256f-7832-4f6d-881d-cecb2dff07c3	1	12
dfac7ffd-e2b4-45c3-ba6d-64dbae1678ee	d8697c36-94ff-42e0-bdfa-8c398a95f474	f428d78f-93cb-4eef-a35b-ee43f2035e66	1	1
c7337e54-5c9b-4512-837c-726592ba46f5	d8697c36-94ff-42e0-bdfa-8c398a95f474	5a22f9e9-7af5-4216-9f17-32885c15f365	1	11
0856452f-8323-4ec6-b7fd-ccc669694c66	d8697c36-94ff-42e0-bdfa-8c398a95f474	0dabaaf3-3abb-43d2-9444-c9c374d3838e	3	33
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.order_items (id, order_id, ingredient_id, qty_ml, grams_used, calories) FROM stdin;
fdb5f495-751d-436a-ab92-a04aebd63bbb	eb0c944a-15ac-4eb4-8581-be257a2452db	03358de9-e462-4549-ad88-37701bbe7f73	0	40	80
a378b540-cc21-4bc8-be7e-c136678bfab3	eb0c944a-15ac-4eb4-8581-be257a2452db	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	35	70
6e8544b8-1147-4ea3-b636-e314507871bb	eb0c944a-15ac-4eb4-8581-be257a2452db	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
56f99959-baaa-40ba-82e9-416ee6d5e4a9	10a78cd1-6bf4-4358-b6cd-0f582af45651	03358de9-e462-4549-ad88-37701bbe7f73	0	40	80
2bf9f3db-e380-4f23-8c25-80223f3bf9f9	10a78cd1-6bf4-4358-b6cd-0f582af45651	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	35	70
1e4d6be2-8687-44f4-a9c3-0dca7ea2c198	10a78cd1-6bf4-4358-b6cd-0f582af45651	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
c2fdf4b9-f38e-4b0c-a80a-fc3933dc43ab	101bc4e8-9c55-4a35-a701-496ab68604a2	03358de9-e462-4549-ad88-37701bbe7f73	0	40	80
122520d7-0375-452b-a12e-b381ef875d6a	101bc4e8-9c55-4a35-a701-496ab68604a2	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	35	70
4f0a9144-323e-44d6-8a8e-00ba3f82d11b	101bc4e8-9c55-4a35-a701-496ab68604a2	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
34da1e97-e216-4468-83e6-c0bffa693c8e	6911fc00-6fb6-403a-9b27-f4ba849b3818	03358de9-e462-4549-ad88-37701bbe7f73	0	40	80
74de1730-6278-4b74-9ded-1088174b585c	6911fc00-6fb6-403a-9b27-f4ba849b3818	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	35	70
119bc628-8774-4759-880c-c1b1b91125be	6911fc00-6fb6-403a-9b27-f4ba849b3818	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
6f0a55b2-95c4-46f3-9441-fb1adddc0625	8c8298ae-c902-4db9-ae98-372d291608f2	03358de9-e462-4549-ad88-37701bbe7f73	0	40	80
e4e2d777-394b-43e6-9009-8f3c57d6da62	8c8298ae-c902-4db9-ae98-372d291608f2	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	35	70
ab9ee2fa-23d0-4e25-aa59-386beb6813fd	8c8298ae-c902-4db9-ae98-372d291608f2	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
6701ed5f-38cc-4601-b123-b0a1aaa69e97	f895f042-da2e-4a48-a2de-4d10b83719e8	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	35	70
3077ee04-fe8c-4727-b043-0c4213f1b354	f895f042-da2e-4a48-a2de-4d10b83719e8	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
d4705c03-1fce-4505-9a4c-f92d709dbff5	f895f042-da2e-4a48-a2de-4d10b83719e8	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	35	95
0346a93c-5fc5-41b4-8eae-5a73e17270a1	15677dce-56af-485a-8b70-295c6dca2689	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	200	140
f1182ed7-1c7f-4796-a459-431747650998	15677dce-56af-485a-8b70-295c6dca2689	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	100	70
099a01ac-e892-4d6a-8848-3047495346bf	15677dce-56af-485a-8b70-295c6dca2689	36632178-e7e3-41ad-8e35-ea87cb76037f	0	50	35
89a6f1d3-fa58-4800-aea4-156d1959a8bf	15677dce-56af-485a-8b70-295c6dca2689	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	50	35
920f840c-ddf4-4727-975d-7296ad03bd85	15677dce-56af-485a-8b70-295c6dca2689	d540529b-0333-4e78-94a7-ec098cb32b2b	0	100	70
a5a6dc90-41e5-4ee5-81d8-2453c5d734cd	6ce51eac-e6f1-468b-9dcc-dac5502a37ae	d540529b-0333-4e78-94a7-ec098cb32b2b	0	50	35
83e2b452-4a55-42db-bc14-eaf547c5bb37	6ce51eac-e6f1-468b-9dcc-dac5502a37ae	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	100	70
29cf3ee6-1f6a-4bad-9e6c-9198f9d7bb54	6ce51eac-e6f1-468b-9dcc-dac5502a37ae	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	150	105
daa24e2d-605a-4ff2-af36-a515b3a0ea84	6ce51eac-e6f1-468b-9dcc-dac5502a37ae	36632178-e7e3-41ad-8e35-ea87cb76037f	0	100	70
bd31838c-c3d9-4ae6-95f0-42a38958f105	6ce51eac-e6f1-468b-9dcc-dac5502a37ae	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	100	70
c5b42131-f7a5-4a18-a9d5-6f5fbb82e068	6b68b5ba-9a3c-4ff6-a522-b04dad56434f	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	100	70
ad585f0c-1567-4277-9de5-24390e167c04	6b68b5ba-9a3c-4ff6-a522-b04dad56434f	36632178-e7e3-41ad-8e35-ea87cb76037f	0	100	70
326c9f64-8a75-4570-b5bb-e7c36269f049	6b68b5ba-9a3c-4ff6-a522-b04dad56434f	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	200	140
cf06b36a-ce73-4792-978c-192629fe0d29	6b68b5ba-9a3c-4ff6-a522-b04dad56434f	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	50	35
7b51c55e-311a-41db-ac45-e54633a08d9a	6b68b5ba-9a3c-4ff6-a522-b04dad56434f	d4105b37-017b-4ae8-826d-08f4802a6d49	0	50	35
776bbd97-fbf4-4611-9612-282e0b01963c	b09fa612-765b-477f-ad01-162d35e9fe93	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	200	200
51f0c86d-9c61-4921-be5c-1f218405600f	b09fa612-765b-477f-ad01-162d35e9fe93	d4105b37-017b-4ae8-826d-08f4802a6d49	0	150	0
d8018937-59c0-425a-bf49-b4ea8066dc70	b09fa612-765b-477f-ad01-162d35e9fe93	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	150	0
786c3dc7-f713-4c3c-8a20-39cbd7dc6b1f	c47fffa1-270a-4618-baa1-d9ccfa257992	adf39c14-3889-4b92-8107-3e35bc37393e	0	50	0
b7f83acd-a52c-4689-b32e-719029e69401	c47fffa1-270a-4618-baa1-d9ccfa257992	d540529b-0333-4e78-94a7-ec098cb32b2b	0	100	200
cfaf03f6-c2b9-4ac0-8c2b-cc8b3b867d85	c47fffa1-270a-4618-baa1-d9ccfa257992	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	50	50
58fecf91-415f-46ba-9126-bfb197d00716	c47fffa1-270a-4618-baa1-d9ccfa257992	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	150	0
336fd4b3-8cf5-42e7-8da0-e3294bb2b8ce	c47fffa1-270a-4618-baa1-d9ccfa257992	36632178-e7e3-41ad-8e35-ea87cb76037f	0	150	150
b4a156d2-a5c2-4137-bbde-fe9eaef8685b	2c41a581-3dfd-40bc-a36c-8aa0542ad47e	adf39c14-3889-4b92-8107-3e35bc37393e	0	50	0
d4e459c4-0b4e-4429-8327-5e2e7d1cc55e	2c41a581-3dfd-40bc-a36c-8aa0542ad47e	d540529b-0333-4e78-94a7-ec098cb32b2b	0	100	200
c5334b8a-c472-4a08-aa8b-601171dae74d	2c41a581-3dfd-40bc-a36c-8aa0542ad47e	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	50	50
360cefd7-da3c-44f7-b2fc-31c7adf9e68d	2c41a581-3dfd-40bc-a36c-8aa0542ad47e	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	150	0
705b8056-371b-4ce0-b267-bd6d93dccbb0	2c41a581-3dfd-40bc-a36c-8aa0542ad47e	36632178-e7e3-41ad-8e35-ea87cb76037f	0	150	150
ccc5ff1d-c734-47b4-9dcc-814a5030effc	a5dd6d7d-1e7a-4d23-aa18-e7767416ec3f	adf39c14-3889-4b92-8107-3e35bc37393e	0	50	0
ea85bf46-747b-4bdd-b6e2-e2f648ab9531	a5dd6d7d-1e7a-4d23-aa18-e7767416ec3f	d540529b-0333-4e78-94a7-ec098cb32b2b	0	100	200
87a78b86-d6f8-4b88-8dfb-4d006ec58e1a	a5dd6d7d-1e7a-4d23-aa18-e7767416ec3f	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	50	50
cfc0ef30-2c27-4be6-a088-fd1adb95d27f	a5dd6d7d-1e7a-4d23-aa18-e7767416ec3f	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	150	0
4e5c329f-fed6-4d9d-bfce-39da7543405d	a5dd6d7d-1e7a-4d23-aa18-e7767416ec3f	36632178-e7e3-41ad-8e35-ea87cb76037f	0	150	150
852db2e9-b349-4e71-8f2b-c6558cd241d6	88abdb6c-aea0-43c6-a7af-487fd0727d18	36632178-e7e3-41ad-8e35-ea87cb76037f	0	150	150
c59ca072-b9f5-451e-a3f5-79d14fce00be	88abdb6c-aea0-43c6-a7af-487fd0727d18	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	150	0
82929567-f155-41a4-be5e-93a43503df34	88abdb6c-aea0-43c6-a7af-487fd0727d18	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	200	200
43d9e576-2962-4312-b47e-1830a3ecee8d	06e25552-094b-48b1-9728-e34b25ac7cf9	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
40aaa7f8-acae-466a-b97b-69fc7e8dfe72	06e25552-094b-48b1-9728-e34b25ac7cf9	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
2484c1af-c740-40d6-80ae-7ed41fffa8e0	06e25552-094b-48b1-9728-e34b25ac7cf9	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
da77c8d1-6382-4b4c-a277-f173a57b6190	06e25552-094b-48b1-9728-e34b25ac7cf9	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	24	24
2144992d-8c6f-4adb-9a79-d0b2be65d855	0300571a-51e3-4d76-98cf-8b5ae7240ff7	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
f552ddfa-3047-40e8-89c4-ab2e23e4cf63	0300571a-51e3-4d76-98cf-8b5ae7240ff7	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
dedc131c-19e5-4483-9ae9-4928b09b6375	0300571a-51e3-4d76-98cf-8b5ae7240ff7	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
377fb877-11ba-41b9-b6c6-057933adb3c2	e324d2c7-5459-4b1d-b698-e630930e9675	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
4bfa28e0-f59a-4038-b851-020c0bd75645	e324d2c7-5459-4b1d-b698-e630930e9675	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
8027b922-d98e-4f93-8971-4c050710530c	e324d2c7-5459-4b1d-b698-e630930e9675	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
338b1f89-6d85-4eba-a8c1-bde7b0064f03	cd187ecb-caa5-4677-a46a-cdfd54d0638f	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
611fbea8-8958-4c7a-8f0a-5ede7f519cd4	cd187ecb-caa5-4677-a46a-cdfd54d0638f	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
6a4a2dcf-8dea-4323-82c5-3ea227a9b9aa	cd187ecb-caa5-4677-a46a-cdfd54d0638f	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
2ad61613-5e15-4dc4-a858-0da065029e2b	cd187ecb-caa5-4677-a46a-cdfd54d0638f	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
32088702-37bf-49d0-8182-0f9a04c74d9d	fda0c094-4a2c-4b93-b2dc-07549f35091d	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
51f1dad7-1a15-4af4-8762-d9bb6671f882	fda0c094-4a2c-4b93-b2dc-07549f35091d	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
4b3a6473-1df7-45ec-8f9f-f9046ca0a68c	fda0c094-4a2c-4b93-b2dc-07549f35091d	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	72	72
c2e40cf1-2d2f-4c9f-b0b4-f2c599c04cdd	fda0c094-4a2c-4b93-b2dc-07549f35091d	d540529b-0333-4e78-94a7-ec098cb32b2b	0	24	48
fd6f178f-6fc6-4b7e-8c76-427b054ffe7d	fcd468f5-fe0e-4805-a92c-1797d365c4f3	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
6d1b4263-7070-4e7a-a133-83bf1904e62a	fcd468f5-fe0e-4805-a92c-1797d365c4f3	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
9004a5ef-4370-41ea-aae0-1f3cc1be9567	fcd468f5-fe0e-4805-a92c-1797d365c4f3	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
c27c167a-f733-463b-988f-b3120938f430	fcd468f5-fe0e-4805-a92c-1797d365c4f3	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
65109d5d-4fb7-4ef3-8d62-264c0823c3ed	4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	03358de9-e462-4549-ad88-37701bbe7f73	0	72	72
871c4fea-5c16-4cf7-9fdd-ab12d6224307	4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	72	72
5cb84eb9-dd3e-4c84-810d-11e6d1d83533	4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
26f66b46-01ef-41c9-bfff-14d371abe211	a9316883-de0c-4695-95a9-e9d98692f7cf	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
55374d5f-ed9f-4337-a179-8f06e60f8d41	a9316883-de0c-4695-95a9-e9d98692f7cf	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	24	0
cb213f3c-671f-4d9d-80bd-20b4e150668b	a9316883-de0c-4695-95a9-e9d98692f7cf	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
d76ff645-d32d-42ef-9c27-f703045f169f	a9316883-de0c-4695-95a9-e9d98692f7cf	d4105b37-017b-4ae8-826d-08f4802a6d49	0	48	0
fc8505e9-9392-423e-9bd8-6e609396ee0a	536541d1-927c-404e-b693-10ff2dd804ce	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
e528b318-843e-4fb3-9841-d1c0b62f3a98	536541d1-927c-404e-b693-10ff2dd804ce	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
50d095b5-bb7f-4ed1-a963-c64df531b113	536541d1-927c-404e-b693-10ff2dd804ce	d4105b37-017b-4ae8-826d-08f4802a6d49	0	24	0
7bc26340-f648-48f7-b322-58a220f2dbfd	536541d1-927c-404e-b693-10ff2dd804ce	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
f6ac0c12-c126-43c8-b470-de328cd0e5f1	4b70db20-034a-41ac-bc1b-9bf359fc6e94	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
d1d902b6-9174-4c35-8ef9-f776a0df277f	4b70db20-034a-41ac-bc1b-9bf359fc6e94	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
7c9cbfc5-2378-49ea-9ca4-d5d86a839f12	4b70db20-034a-41ac-bc1b-9bf359fc6e94	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
c32f3fc9-972d-4f1e-b671-6256dc7f7944	4b70db20-034a-41ac-bc1b-9bf359fc6e94	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	24	24
51d575bb-8c8c-4f02-8e8c-75ede295d3f5	5fc9e92f-13f4-4de5-978e-d12b73f7f262	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
75caaaa3-315a-41bf-98da-a8fa3459fe79	5fc9e92f-13f4-4de5-978e-d12b73f7f262	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
0f0354c3-3121-4180-949a-c0fec815c6fa	5fc9e92f-13f4-4de5-978e-d12b73f7f262	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
ae261fc5-b52b-40d2-ba3c-5f6bd0aec882	5fc9e92f-13f4-4de5-978e-d12b73f7f262	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	24	0
d878f516-d6fe-41e1-a787-0d5e1127c8ba	be4e366f-71b6-4f1f-a8a3-e6aa4a32efa7	03358de9-e462-4549-ad88-37701bbe7f73	0	72	72
de538700-7494-456b-94e9-dfd643d993ba	be4e366f-71b6-4f1f-a8a3-e6aa4a32efa7	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	72	72
fdb0104e-c130-47e7-951b-0e025c255198	be4e366f-71b6-4f1f-a8a3-e6aa4a32efa7	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
d0429d12-7b72-4629-b484-8181ff295a8b	9337b7c3-934e-4b14-b3be-a4b1b97c0e02	4ece7947-e53d-4f29-9ba9-553639e5c9a8	0	96	0
88b35353-51e0-4a9b-be0e-d9205f254723	9337b7c3-934e-4b14-b3be-a4b1b97c0e02	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
f82a30de-fe37-417e-a161-167b08c73d30	9337b7c3-934e-4b14-b3be-a4b1b97c0e02	68b3b360-f1d3-4d22-8eee-cd29af453d13	0	48	144
4f5e4e93-6ce0-48b1-ac89-592b987185f9	9337b7c3-934e-4b14-b3be-a4b1b97c0e02	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	0	24	216
77eafed0-d8b7-46e7-b36d-92b02d238f4e	bc6e989e-d739-44ce-bd78-4d4f657e4682	fdea02c2-8b1e-42c2-973b-e2689be84183	0	72	72
88d8a224-a397-411c-b3f1-4fcc66889522	bc6e989e-d739-44ce-bd78-4d4f657e4682	d60fdcf9-b25c-4c7e-98be-85de96b58f1d	0	72	0
42929dfe-9734-4de6-9fc3-942fc7b559a5	bc6e989e-d739-44ce-bd78-4d4f657e4682	707bb543-4cfb-4dc3-99e3-574aee9f633c	0	48	0
04eab99c-1b46-4bcb-b6b2-27b3aa99fc8b	bc6e989e-d739-44ce-bd78-4d4f657e4682	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	48	48
cb07c5ef-4e62-40a1-bdff-c7efd97182ff	b8076bcd-e21c-44b8-87f2-026ccd3e1738	d540529b-0333-4e78-94a7-ec098cb32b2b	0	72	144
7336540c-7f6d-49b8-af3e-80743107553a	b8076bcd-e21c-44b8-87f2-026ccd3e1738	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
99654db5-d897-43ad-af4b-6ea65c72d1ed	b8076bcd-e21c-44b8-87f2-026ccd3e1738	d5e67b2e-fa1d-47c6-93ae-fe34f3d74264	0	72	0
6cbd3808-b375-4d3c-97e3-5c03d8a0351a	34826691-d1bd-40cd-a0a9-cacdefb82c24	adf39c14-3889-4b92-8107-3e35bc37393e	0	24	0
594dfb51-b99e-4391-bfe5-a034b4d2f434	34826691-d1bd-40cd-a0a9-cacdefb82c24	d540529b-0333-4e78-94a7-ec098cb32b2b	0	72	144
6a7c383f-1511-4793-865e-2261c91bc9bf	34826691-d1bd-40cd-a0a9-cacdefb82c24	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
db38e1dd-7e6c-426a-b725-8a0849187cc0	34826691-d1bd-40cd-a0a9-cacdefb82c24	36632178-e7e3-41ad-8e35-ea87cb76037f	0	48	48
743c661c-e9d5-4dd1-a858-a5909a066dcc	6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	03358de9-e462-4549-ad88-37701bbe7f73	0	72	72
0cbd59b9-35e0-43a7-bb7d-64748f43249a	6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	72	72
ce535d71-f1ec-46bc-8802-ab439f5af121	6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
4d0816f5-0881-4cc7-a1c3-f38925526b3f	3d4186fe-a2c4-40c3-9dfa-dd0a43822ea5	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
38df81f8-5556-498b-b092-100d861b600d	3d4186fe-a2c4-40c3-9dfa-dd0a43822ea5	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
b4ef441c-e76d-469e-bbf7-a627a6272055	3d4186fe-a2c4-40c3-9dfa-dd0a43822ea5	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
5e093d0f-4277-453d-bd81-6800014ff3d2	3d4186fe-a2c4-40c3-9dfa-dd0a43822ea5	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	24	24
87cff8ac-bd0b-40a0-9d60-97bee614529a	18621252-e2cd-43ba-a387-bb3e58c7628e	03358de9-e462-4549-ad88-37701bbe7f73	0	72	72
cb82752b-4239-47bc-9a3c-a71d97b5246d	18621252-e2cd-43ba-a387-bb3e58c7628e	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	72	72
44147c33-5384-4767-b1f5-fd00900a8067	18621252-e2cd-43ba-a387-bb3e58c7628e	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
a1c14c39-b385-4bcf-95d3-19efab23d3ae	3a3b6818-f0f8-4ecb-82d3-714f97577dc3	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
5ecb6128-4a66-4463-9f94-cf423b41a51f	3a3b6818-f0f8-4ecb-82d3-714f97577dc3	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
8916aba4-5a90-40d6-8947-c14d31337c3b	3a3b6818-f0f8-4ecb-82d3-714f97577dc3	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
9ca3560a-6521-48d1-8ff3-86a0961c330c	ac4b2829-eca4-4a14-b95a-7557f3f603a1	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
f1db75c1-ebf2-407c-808a-48a8474a8513	ac4b2829-eca4-4a14-b95a-7557f3f603a1	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
e33d42fa-f91f-49b8-bf5d-e91cc7137c1b	ac4b2829-eca4-4a14-b95a-7557f3f603a1	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
2b67982d-f951-4016-a9b3-357cb8bd02d3	ac4b2829-eca4-4a14-b95a-7557f3f603a1	d540529b-0333-4e78-94a7-ec098cb32b2b	0	24	48
5b5c6f0f-394e-41bc-aea0-622c90f668eb	93635b7d-081d-4446-9177-9c857fd53c0c	03358de9-e462-4549-ad88-37701bbe7f73	0	72	72
30a13565-5d21-444e-bfaa-2ba744dfd7b0	93635b7d-081d-4446-9177-9c857fd53c0c	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	72	72
0529b16b-bcd1-4d22-85bc-39582014e0a1	93635b7d-081d-4446-9177-9c857fd53c0c	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
384b0ff1-bac6-4850-96f4-74ab76e76743	219ff559-15d0-46ce-bf5d-a716e26b39df	03358de9-e462-4549-ad88-37701bbe7f73	0	72	72
340b7830-0463-4d43-8200-c3476903ede6	219ff559-15d0-46ce-bf5d-a716e26b39df	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	72	72
139d37a6-efeb-4a3b-bc39-2e48cc8d1a3b	219ff559-15d0-46ce-bf5d-a716e26b39df	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
0fe9eb2c-233f-4825-9cb1-541caca3ddab	2120af00-1984-4cde-9c9f-8f4d1385d779	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
f604f11e-93a7-466f-aa09-64c1f11108e8	2120af00-1984-4cde-9c9f-8f4d1385d779	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
60b264f2-e885-4cb1-abc6-c551257928b5	2120af00-1984-4cde-9c9f-8f4d1385d779	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
7548eaf2-e80b-4a6c-811b-c964bba140fe	2120af00-1984-4cde-9c9f-8f4d1385d779	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	24	24
2dec79a7-30f3-488c-8fd1-02aec940c2c1	f6e1f06d-cb7f-43be-8304-4f089d30fc77	4ece7947-e53d-4f29-9ba9-553639e5c9a8	0	96	0
fbd4b187-8cab-49bf-9ccb-cf724c764711	f6e1f06d-cb7f-43be-8304-4f089d30fc77	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
93fa1f80-f1ba-49df-bdbb-da255caa00a6	f6e1f06d-cb7f-43be-8304-4f089d30fc77	68b3b360-f1d3-4d22-8eee-cd29af453d13	0	48	144
3b570dde-ab92-47fd-80e5-8081960d630a	f6e1f06d-cb7f-43be-8304-4f089d30fc77	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	0	24	216
083bef48-517d-4110-a3b7-877dd106d0db	cc7dce2c-32d3-4b0d-9641-37dc60c473cb	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
6ea9cf74-8c44-4a5d-8786-f28286f63b1f	cc7dce2c-32d3-4b0d-9641-37dc60c473cb	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
8cea28c8-b828-464a-8703-e53c846b99de	cc7dce2c-32d3-4b0d-9641-37dc60c473cb	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
c652c305-1a4f-45f3-8d5a-4cacb5aba402	cc7dce2c-32d3-4b0d-9641-37dc60c473cb	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	24	24
79abfe62-57d0-496a-a65d-e2b7168cf5cc	254f5a8e-d032-458f-b210-17e01cedc6b5	d540529b-0333-4e78-94a7-ec098cb32b2b	0	72	144
f23f1fcd-b261-4b4a-8e11-0b75b179e839	254f5a8e-d032-458f-b210-17e01cedc6b5	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	72	72
023210e6-0264-4b78-bec7-b608a230aa72	254f5a8e-d032-458f-b210-17e01cedc6b5	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
64c14900-1cdd-4a74-b051-e64c235a0afd	254f5a8e-d032-458f-b210-17e01cedc6b5	68b3b360-f1d3-4d22-8eee-cd29af453d13	0	24	72
4aee5890-e8a1-4d91-8a5f-7b46bc9a8300	d3da3b6c-25c0-4fdd-8469-d8124214b821	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
ebc2fc9c-db99-4e0f-906c-2bc9a72446dc	d3da3b6c-25c0-4fdd-8469-d8124214b821	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	72	72
1a630a6b-8bb2-4757-a0be-d1304cecdca2	d3da3b6c-25c0-4fdd-8469-d8124214b821	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
86630865-0c6c-4770-bc37-1c29740660f0	d3da3b6c-25c0-4fdd-8469-d8124214b821	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	24	0
6d2318d7-5140-4862-9bed-a912d7d08baa	d3da3b6c-25c0-4fdd-8469-d8124214b821	d4105b37-017b-4ae8-826d-08f4802a6d49	0	24	0
ec34b6d8-2a6b-41b3-9c64-0cc32d2054ef	14d932cb-349b-44d6-b3e4-ddbde75b9659	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
7bcbfd3e-113c-403f-9088-9d3efb041ebe	14d932cb-349b-44d6-b3e4-ddbde75b9659	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	72	72
6ce3ed07-cb41-466f-9ecc-d36049239f21	14d932cb-349b-44d6-b3e4-ddbde75b9659	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
65e68b62-0083-4447-bb2a-b095fbd9e6a7	14d932cb-349b-44d6-b3e4-ddbde75b9659	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	24	0
f28a0ca2-0df5-4a43-bd8a-a56d3b2127c4	14d932cb-349b-44d6-b3e4-ddbde75b9659	d4105b37-017b-4ae8-826d-08f4802a6d49	0	24	0
7448e94c-f142-4adb-81ee-ae5adfbc6b8a	c4e5c27d-1509-4b64-858b-9b9e97321c9e	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
fc10919a-8112-47b7-9748-80ca936cdbbf	c4e5c27d-1509-4b64-858b-9b9e97321c9e	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
832f7f9a-7b81-4ac6-9e8f-38e5a5b0f345	c4e5c27d-1509-4b64-858b-9b9e97321c9e	4ece7947-e53d-4f29-9ba9-553639e5c9a8	0	72	0
b2c23b65-e14a-4dd7-9afb-d1c3d1a3e345	c4e5c27d-1509-4b64-858b-9b9e97321c9e	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	0	24	216
20b9febb-01db-41db-95ed-03eeba4e0bdc	c4e5c27d-1509-4b64-858b-9b9e97321c9e	03358de9-e462-4549-ad88-37701bbe7f73	0	48	48
3ee608c8-f069-4d86-9ad1-4854976589b1	fc63046a-4942-4219-803b-666f04c07c5f	68b3b360-f1d3-4d22-8eee-cd29af453d13	0	48	144
160f44bf-23da-459f-b38b-73a858cdf0d8	fc63046a-4942-4219-803b-666f04c07c5f	784f94b7-40f5-402b-ba5a-1976b7a1fcb9	0	48	0
a0134ebb-bb0b-4542-b05a-f18e39a0d2a3	fc63046a-4942-4219-803b-666f04c07c5f	31fb9bd3-7f3d-4f4c-a668-e33f36e8b43b	0	48	0
fb08f9d4-b448-484f-854b-2968ac5c72c2	fc63046a-4942-4219-803b-666f04c07c5f	03358de9-e462-4549-ad88-37701bbe7f73	0	24	24
b524ac5e-62d3-4177-a4a8-c1ddb588eef7	fc63046a-4942-4219-803b-666f04c07c5f	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	72	0
3b7a64eb-fcbc-4d04-bab3-3fe6df55a208	c16fa7cc-fd65-47f7-8d63-bec534509b57	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	96	96
295d7014-57d0-4065-981e-812ed16f4601	c16fa7cc-fd65-47f7-8d63-bec534509b57	2a748988-3600-4022-b82a-a7f80b2ca414	0	24	24
f41931ae-e3c6-4c81-8c50-f9791a845268	c16fa7cc-fd65-47f7-8d63-bec534509b57	b028ed10-419c-4fe4-9ec9-0f206cf58cff	0	24	24
97def451-ffe1-4631-bea0-5a42d13ca43c	c16fa7cc-fd65-47f7-8d63-bec534509b57	adf39c14-3889-4b92-8107-3e35bc37393e	0	96	0
fe08760f-a81b-4abb-a0f9-17943425490d	2fd5f1b2-1e44-46eb-aa45-6ed1c6e156f9	36632178-e7e3-41ad-8e35-ea87cb76037f	0	72	72
1244d67c-dc41-4983-a379-c591691f6182	2fd5f1b2-1e44-46eb-aa45-6ed1c6e156f9	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	72	144
08139289-6cdc-484c-8c46-07c2240f0edf	2fd5f1b2-1e44-46eb-aa45-6ed1c6e156f9	03358de9-e462-4549-ad88-37701bbe7f73	0	96	96
279403c0-c9d1-41d2-a7d4-464d470b34a7	f315953d-6def-4ce8-a0c9-c0a9086989f2	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
569ad326-d670-43fb-a5f6-3f2599c23e2e	f315953d-6def-4ce8-a0c9-c0a9086989f2	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	72	72
2ae34e8f-b412-448c-93a4-b6b03062011e	f315953d-6def-4ce8-a0c9-c0a9086989f2	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
35269c9b-6e83-4a01-97a4-0bc915acef38	f315953d-6def-4ce8-a0c9-c0a9086989f2	d4105b37-017b-4ae8-826d-08f4802a6d49	0	48	0
e36f4e21-2745-469c-beae-00639255a22b	beebf618-009c-41e7-b943-08d0399ba94e	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	48	96
6efc3eb1-a8a1-4b59-a1dd-82d38dff82b5	beebf618-009c-41e7-b943-08d0399ba94e	d4105b37-017b-4ae8-826d-08f4802a6d49	0	48	0
4202ccdc-dbb4-49f3-af73-7aafe7bbb947	beebf618-009c-41e7-b943-08d0399ba94e	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	72	72
d20e3fe9-c515-4c31-953e-907216edfda3	beebf618-009c-41e7-b943-08d0399ba94e	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
f68ff813-dd9d-42c7-b34b-417a6746d348	beebf618-009c-41e7-b943-08d0399ba94e	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	24	0
f75e6c86-aea6-4d82-be07-cdfe38e22f60	527d4c9a-1afd-437f-886d-58210ba47671	784f94b7-40f5-402b-ba5a-1976b7a1fcb9	0	72	0
e6adf1cd-6309-4f3e-8c8a-4abd1aa0cf13	527d4c9a-1afd-437f-886d-58210ba47671	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	48	96
39f8ab66-f106-4b7b-a29c-436c25f5910d	527d4c9a-1afd-437f-886d-58210ba47671	d4105b37-017b-4ae8-826d-08f4802a6d49	0	24	0
c37bf16a-093c-4c45-a1e4-43987e70953e	527d4c9a-1afd-437f-886d-58210ba47671	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	72	0
7ea1be92-e1e9-400b-8253-a055476ecf1e	527d4c9a-1afd-437f-886d-58210ba47671	d540529b-0333-4e78-94a7-ec098cb32b2b	0	24	48
583ae93c-3d97-45a9-a6e0-a3757310296c	32560f89-19da-43fd-a2b3-316528ee2c98	adf39c14-3889-4b92-8107-3e35bc37393e	0	24	0
5930b90f-1f5c-45a7-95cf-310dc01baf79	32560f89-19da-43fd-a2b3-316528ee2c98	d540529b-0333-4e78-94a7-ec098cb32b2b	0	24	48
0336a535-1456-4bb4-a608-d3d9bed4877b	32560f89-19da-43fd-a2b3-316528ee2c98	03358de9-e462-4549-ad88-37701bbe7f73	0	96	96
e9e37468-a97a-49c2-aa9d-14a5681285ed	32560f89-19da-43fd-a2b3-316528ee2c98	4ece7947-e53d-4f29-9ba9-553639e5c9a8	0	72	0
3cec071a-9609-4238-a8d9-ffa51d0f59d5	32560f89-19da-43fd-a2b3-316528ee2c98	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	0	24	216
c6e1fc35-9493-4dbb-8fb3-552cc4cc0da7	be3dec3c-2bb6-468e-961c-32d2706c7341	d540529b-0333-4e78-94a7-ec098cb32b2b	0	24	48
fcb65fcc-c37a-461b-8e5c-6aa4ea2a1021	be3dec3c-2bb6-468e-961c-32d2706c7341	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
bffd712b-6af6-42b4-bc3f-27a9b7f7daf5	be3dec3c-2bb6-468e-961c-32d2706c7341	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
8dc59d9f-5f5f-499b-9410-802f727470d3	be3dec3c-2bb6-468e-961c-32d2706c7341	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
7ed85f5d-9f96-456f-b066-edbe56b1e548	be3dec3c-2bb6-468e-961c-32d2706c7341	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	48	96
3f0bad86-24d6-4693-89ea-e0043821b06f	1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
7a38b832-c7c3-47d9-bb2f-576aaae424f1	1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
7c5da337-71b3-48eb-a56d-d63737b9ab11	1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	72	144
01ab5703-7c72-4494-8f6b-7e20cc216b93	1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	48	0
013341df-a06f-47eb-b33c-473c61b7535d	d8697c36-94ff-42e0-bdfa-8c398a95f474	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	72	144
4db5be64-cff4-427f-b1f6-b897ea3b2fb3	d8697c36-94ff-42e0-bdfa-8c398a95f474	d4105b37-017b-4ae8-826d-08f4802a6d49	0	72	0
7cb18cba-078b-492f-ae5c-a991c49f0467	d8697c36-94ff-42e0-bdfa-8c398a95f474	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
5c1670d3-5fb6-4bfb-976f-5ac4c3cc6e03	d8697c36-94ff-42e0-bdfa-8c398a95f474	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	24	24
6dbf2d53-88ad-44f2-8cf6-0d786027bd43	d8697c36-94ff-42e0-bdfa-8c398a95f474	d540529b-0333-4e78-94a7-ec098cb32b2b	0	24	48
f178e064-d5fe-4f6e-8fef-bb0f6932faad	7af72ee7-9e51-4d6e-be25-cae2c9d610d0	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
00d79236-a59f-48d7-86ae-72de19546560	7af72ee7-9e51-4d6e-be25-cae2c9d610d0	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
0d79c5b3-3f46-4655-bcc6-749f397c0c8a	7af72ee7-9e51-4d6e-be25-cae2c9d610d0	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
f92a3c89-e3e9-43e8-867c-7cf4b230de12	7af72ee7-9e51-4d6e-be25-cae2c9d610d0	d4105b37-017b-4ae8-826d-08f4802a6d49	0	48	0
48ada917-04df-4d2c-91f9-94fc5348449f	7af72ee7-9e51-4d6e-be25-cae2c9d610d0	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	48	96
61399acc-1aa5-4d4a-80c8-dcfb471efae8	ac5f43e7-84ca-4352-a994-0d36efb23859	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
d3b25e73-c2bb-4edb-9462-45306f6975ad	ac5f43e7-84ca-4352-a994-0d36efb23859	d4105b37-017b-4ae8-826d-08f4802a6d49	0	48	0
28cbfbe4-9c78-4247-afc3-603f076dcb85	ac5f43e7-84ca-4352-a994-0d36efb23859	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	48	0
73faf2f8-7ff3-4552-a810-2154e96619a2	ac5f43e7-84ca-4352-a994-0d36efb23859	d540529b-0333-4e78-94a7-ec098cb32b2b	0	48	96
6ed7bd62-5828-47fd-a6c9-f62456f20cf5	ac5f43e7-84ca-4352-a994-0d36efb23859	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	48	96
0341268d-466b-4f28-9906-2f0bf174bb5c	0384ffc9-b1cc-4ae9-aa7a-30cf90840cba	e02995f0-de4a-4f37-91a5-db7fff6771f0	0	96	0
d9ce3474-6e3f-4238-bdd2-8e8e117ca7ca	0384ffc9-b1cc-4ae9-aa7a-30cf90840cba	eb19a024-8421-4e43-bd40-2ad9a1aac673	0	48	96
3e0d22c6-da50-40c7-80bc-adb430798cd8	0384ffc9-b1cc-4ae9-aa7a-30cf90840cba	6e37e51e-e87a-4f3d-8f77-f48a468edb82	0	48	0
f0a81100-856e-47f3-a4b9-d940a05c66d0	0384ffc9-b1cc-4ae9-aa7a-30cf90840cba	3a0b1590-8601-4925-bb00-21f1fb24bfc5	0	48	48
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, user_id, machine_id, total_price, total_calories, status, session_id, created_at) FROM stdin;
b8076bcd-e21c-44b8-87f2-026ccd3e1738	\N	c2d72758-ad10-4906-bea7-5b44530f036a	3.84	454	completed	smoothie-custom-20250816-175531-itg0i6	2025-08-16 23:25:31.825405
34826691-d1bd-40cd-a0a9-cacdefb82c24	\N	c2d72758-ad10-4906-bea7-5b44530f036a	5.33	607	completed	smoothie-custom-20250818-044450-3xsxd0	2025-08-18 10:14:50.49909
6b07727f-3ddb-4ff9-b753-f14b7d56bb7a	\N	c2d72758-ad10-4906-bea7-5b44530f036a	12.24	168	completed	smoothie-preset-20250820-014228-faka3j	2025-08-20 07:12:29.014093
eb0c944a-15ac-4eb4-8581-be257a2452db	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.75	245	completed	ui-test-session-001	2025-07-07 16:40:02.706504
10a78cd1-6bf4-4358-b6cd-0f582af45651	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.75	245	completed	ui-test-session-002	2025-07-07 16:46:58.967932
3d4186fe-a2c4-40c3-9dfa-dd0a43822ea5	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.53	96	completed	smoothie-custom-20250821-052936-rfqrvq	2025-08-21 10:59:37.088825
18621252-e2cd-43ba-a387-bb3e58c7628e	\N	c2d72758-ad10-4906-bea7-5b44530f036a	8.99	144	completed	smoothie-preset-20250821-053053-g3f7ty	2025-08-21 11:00:53.616775
3a3b6818-f0f8-4ecb-82d3-714f97577dc3	\N	c2d72758-ad10-4906-bea7-5b44530f036a	5.70	185	completed	smoothie-custom-20250821-123249-l4wj31	2025-08-21 18:02:49.68895
101bc4e8-9c55-4a35-a701-496ab68604a2	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.75	245	completed	ui-test-session-003	2025-07-07 17:01:43.013989
6911fc00-6fb6-403a-9b27-f4ba849b3818	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.75	245	completed	ui-test-session-004	2025-07-07 17:33:27.712039
8c8298ae-c902-4db9-ae98-372d291608f2	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.75	245	completed	ui-test-session-005	2025-07-07 17:52:46.452286
ac4b2829-eca4-4a14-b95a-7557f3f603a1	\N	c2d72758-ad10-4906-bea7-5b44530f036a	8.51	282	completed	smoothie-custom-20250821-123556-orj8pr	2025-08-21 18:05:56.858725
f895f042-da2e-4a48-a2de-4d10b83719e8	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.75	245	completed	ui-test-session-006	2025-08-01 15:22:50.450454
93635b7d-081d-4446-9177-9c857fd53c0c	\N	c2d72758-ad10-4906-bea7-5b44530f036a	16.24	187	completed	smoothie-preset-20250821-124010-cdils0	2025-08-21 18:10:10.963335
15677dce-56af-485a-8b70-295c6dca2689	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	completed	ui-session-20250814-194907-1rsgg4	2025-08-15 01:24:55.723217
6ce51eac-e6f1-468b-9dcc-dac5502a37ae	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	completed	ui-session-20250814-200528-jz4ygb	2025-08-15 01:36:21.759586
6b68b5ba-9a3c-4ff6-a522-b04dad56434f	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	completed	ui-session-20250814-202006-kuhskw	2025-08-15 01:50:06.650785
219ff559-15d0-46ce-bf5d-a716e26b39df	\N	c2d72758-ad10-4906-bea7-5b44530f036a	12.74	169	completed	smoothie-preset-20250821-124550-rt5wf6	2025-08-21 18:15:50.878012
b09fa612-765b-477f-ad01-162d35e9fe93	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	completed	ui-session-20250814-203351-cdl3ee	2025-08-15 02:03:51.58277
c47fffa1-270a-4618-baa1-d9ccfa257992	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	cancelled	ui-session-20250815-082820-2841y8	2025-08-15 13:58:20.128713
2120af00-1984-4cde-9c9f-8f4d1385d779	\N	c2d72758-ad10-4906-bea7-5b44530f036a	2.03	108	completed	smoothie-custom-20250822-064855-d2l89v	2025-08-22 12:18:55.154063
2c41a581-3dfd-40bc-a36c-8aa0542ad47e	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	cancelled	ui-session-20250815-083728-no0zfg	2025-08-15 14:07:28.924781
a5dd6d7d-1e7a-4d23-aa18-e7767416ec3f	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.99	3500	cancelled	ui-session-20250815-084155-vwsval	2025-08-15 14:11:55.512703
88abdb6c-aea0-43c6-a7af-487fd0727d18	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.48	1680	cancelled	ui-session-20250815-094232-ps2a6k	2025-08-15 15:12:32.667563
f6e1f06d-cb7f-43be-8304-4f089d30fc77	\N	c2d72758-ad10-4906-bea7-5b44530f036a	15.49	396	completed	salad-preset-20250822-092426-hqrcic	2025-08-22 14:54:26.149794
06e25552-094b-48b1-9728-e34b25ac7cf9	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.50	960	cancelled	ui-session-20250815-100325-sb4vek	2025-08-15 15:33:25.128758
0300571a-51e3-4d76-98cf-8b5ae7240ff7	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.48	1680	cancelled	ui-session-20250815-100705-4zkvk8	2025-08-15 15:37:05.872875
e324d2c7-5459-4b1d-b698-e630930e9675	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.48	1680	cancelled	ui-session-20250815-100956-iv4y9v	2025-08-15 15:39:56.741782
cc7dce2c-32d3-4b0d-9641-37dc60c473cb	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.53	96	completed	smoothie-custom-20250822-092735-e41ym9	2025-08-22 14:57:35.090055
cd187ecb-caa5-4677-a46a-cdfd54d0638f	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.60	2160	cancelled	ui-session-20250815-101212-0qttku	2025-08-15 15:42:12.440046
fda0c094-4a2c-4b93-b2dc-07549f35091d	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.79	631	completed	ui-session-20250815-102306-p4yh0s	2025-08-15 15:53:06.691786
254f5a8e-d032-458f-b210-17e01cedc6b5	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.66	360	completed	smoothie-custom-20250823-045729-bc6j22	2025-08-23 10:27:29.039382
fcd468f5-fe0e-4805-a92c-1797d365c4f3	\N	c2d72758-ad10-4906-bea7-5b44530f036a	5.00	435	completed	ui-session-20250815-103306-cmr9sz	2025-08-15 16:03:06.928486
d3da3b6c-25c0-4fdd-8469-d8124214b821	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.83	283	completed	smoothie-custom-20250823-055553-mkqpva	2025-08-23 11:25:52.938164
4b5009b7-cdb1-4c34-8ac0-dabe2561f01f	\N	c2d72758-ad10-4906-bea7-5b44530f036a	12.49	392	completed	ui-session-20250815-110854-n76qjv	2025-08-15 16:38:55.063237
a9316883-de0c-4695-95a9-e9d98692f7cf	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.75	607	completed	ui-session-20250815-123952-eilg4w	2025-08-15 18:09:52.711886
14d932cb-349b-44d6-b3e4-ddbde75b9659	\N	c2d72758-ad10-4906-bea7-5b44530f036a	5.33	275	completed	smoothie-custom-20250823-055631-wivq18	2025-08-23 11:26:31.380385
536541d1-927c-404e-b693-10ff2dd804ce	\N	c2d72758-ad10-4906-bea7-5b44530f036a	6.47	528	cancelled	ui-session-20250815-133756-xfsdrr	2025-08-15 19:07:56.866109
4b70db20-034a-41ac-bc1b-9bf359fc6e94	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.50	96	completed	smoothie-custom-20250815-191635-9kip24	2025-08-16 00:46:35.638384
c4e5c27d-1509-4b64-858b-9b9e97321c9e	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.88	451	completed	smoothie-custom-20250823-072831-v4jhqy	2025-08-23 12:58:30.94407
5fc9e92f-13f4-4de5-978e-d12b73f7f262	\N	c2d72758-ad10-4906-bea7-5b44530f036a	5.56	312	completed	salad-custom-20250815-191704-wp4yp2	2025-08-16 00:47:04.860012
fc63046a-4942-4219-803b-666f04c07c5f	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.67	211	completed	salad-custom-20250823-072909-rjzzsc	2025-08-23 12:59:08.870471
be4e366f-71b6-4f1f-a8a3-e6aa4a32efa7	\N	c2d72758-ad10-4906-bea7-5b44530f036a	9.99	204	completed	smoothie-preset-20250815-191725-i5q7an	2025-08-16 00:47:25.096282
9337b7c3-934e-4b14-b3be-a4b1b97c0e02	\N	c2d72758-ad10-4906-bea7-5b44530f036a	12.99	480	completed	salad-preset-20250815-192010-4nvwf4	2025-08-16 00:50:10.223853
c16fa7cc-fd65-47f7-8d63-bec534509b57	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.32	144	completed	smoothie-custom-20250823-084949-obtaat	2025-08-23 14:19:48.751761
bc6e989e-d739-44ce-bd78-4d4f657e4682	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.38	120	completed	smoothie-custom-20250815-194527-jhecet	2025-08-16 01:15:27.3475
2fd5f1b2-1e44-46eb-aa45-6ed1c6e156f9	\N	c2d72758-ad10-4906-bea7-5b44530f036a	13.09	352	completed	smoothie-custom-20250823-111551-fzgkx4	2025-08-23 16:45:51.514922
f315953d-6def-4ce8-a0c9-c0a9086989f2	\N	c2d72758-ad10-4906-bea7-5b44530f036a	3.30	192	completed	smoothie-custom-20250823-131849-w36ve6	2025-08-23 18:48:48.675878
beebf618-009c-41e7-b943-08d0399ba94e	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.57	264	completed	smoothie-custom-20250823-144054-au1n5v	2025-08-23 20:10:54.180066
527d4c9a-1afd-437f-886d-58210ba47671	\N	c2d72758-ad10-4906-bea7-5b44530f036a	5.03	163	completed	smoothie-custom-20250823-145237-wihfe4	2025-08-23 20:22:36.366873
32560f89-19da-43fd-a2b3-316528ee2c98	\N	c2d72758-ad10-4906-bea7-5b44530f036a	3.35	405	completed	smoothie-custom-20250920-105831-3asbi3	2025-09-20 16:28:32.003989
be3dec3c-2bb6-468e-961c-32d2706c7341	\N	c2d72758-ad10-4906-bea7-5b44530f036a	3.82	248	completed	smoothie-custom-20250920-105951-8vboem	2025-09-20 16:29:51.282133
1ffdcf83-6146-4d2c-bb5d-dbebd3c040e6	\N	c2d72758-ad10-4906-bea7-5b44530f036a	7.24	231	completed	salad-custom-20250920-110014-2z53oj	2025-09-20 16:30:14.567839
d8697c36-94ff-42e0-bdfa-8c398a95f474	\N	c2d72758-ad10-4906-bea7-5b44530f036a	6.35	273	completed	smoothie-custom-20250920-110128-psgikx	2025-09-20 16:31:28.071517
7af72ee7-9e51-4d6e-be25-cae2c9d610d0	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.60	240	completed	smoothie-custom-20250923-062512-rmaj2x	2025-09-23 11:55:13.017543
ac5f43e7-84ca-4352-a994-0d36efb23859	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.57	192	completed	smoothie-custom-20251016-235707-2x78ni	2025-10-17 05:27:07.637162
0384ffc9-b1cc-4ae9-aa7a-30cf90840cba	\N	c2d72758-ad10-4906-bea7-5b44530f036a	0.37	144	completed	smoothie-custom-20251017-001445-5irzhq	2025-10-17 05:44:45.726132
\.


--
-- Data for Name: preset_ingredients; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.preset_ingredients (id, preset_id, ingredient_id, percent, grams_used, calories) FROM stdin;
0cd1cf4b-f52a-4ee0-8071-f86f03ffd80d	a272e8a8-ce15-47aa-8006-54a6b2ae6a20	03358de9-e462-4549-ad88-37701bbe7f73	30	72	90
2d4b8783-f9e6-4ae6-a4e4-2895a52899b2	a272e8a8-ce15-47aa-8006-54a6b2ae6a20	b028ed10-419c-4fe4-9ec9-0f206cf58cff	30	72	60
288e2908-49ee-4cb2-8244-ba7a3b5c5212	a272e8a8-ce15-47aa-8006-54a6b2ae6a20	e02995f0-de4a-4f37-91a5-db7fff6771f0	40	96	130
f8014091-b2bb-4dbd-8adc-fb27e7478fc5	1a983272-292f-4df9-8377-c89993634aa6	4ece7947-e53d-4f29-9ba9-553639e5c9a8	40	96	20
22fb3e36-dc20-4047-b9c4-bf715bf5545d	1a983272-292f-4df9-8377-c89993634aa6	d4105b37-017b-4ae8-826d-08f4802a6d49	30	72	15
7f8c1968-6d05-48f8-9bd2-2f25e75950ec	1a983272-292f-4df9-8377-c89993634aa6	68b3b360-f1d3-4d22-8eee-cd29af453d13	20	48	150
10874702-cc3c-4aba-847b-c4a802c784fc	1a983272-292f-4df9-8377-c89993634aa6	bd41b0b8-a23e-4371-91fc-a8eea5ff4135	10	24	135
\.


--
-- Data for Name: presets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.presets (id, name, category, price, calories, description, image, created_at) FROM stdin;
73a597a2-81fa-4730-9cc9-b1755bf95da8	Green Goddess	smoothie	9.49	220	Spinach, banana, almond milk powerhouse	/images/green-smoothie.jpg	2025-07-02 17:05:38.661504
bd394729-ecc2-4dd9-a77a-b4dd8d6b7c5a	Berry Blast	smoothie	8.75	250	Mixed berries with Greek yogurt	/images/berry-smoothie.jpg	2025-07-02 17:05:38.661504
1a983272-292f-4df9-8377-c89993634aa6	Mediterranean Mix	salad	10.99	320	Fresh greens with feta and olives	/images/mediterranean-salad.jpg	2025-07-02 17:05:38.661504
37856abe-ce51-43c5-95d1-6541d304a37a	Garden Fresh	salad	9.99	180	Crisp vegetables with house dressing	/images/garden-salad.jpg	2025-07-02 17:05:38.661504
58829d0b-9c3e-4e4d-a26f-16c7cce972f3	Protein Power	salad	12.49	450	Chickpeas, avocado, and mixed greens	/images/protein-salad.jpg	2025-07-02 17:05:38.661504
a272e8a8-ce15-47aa-8006-54a6b2ae6a20	Tropical Paradise	smoothie	8.99	280	Mango, pineapple, coconut water blend	/src/assets/tropical-smoothie.jpg	2025-07-02 17:05:38.661504
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, phone, created_at) FROM stdin;
\.


--
-- Data for Name: vending_machines; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.vending_machines (id, location, status, cups_qty, bowls_qty, created_at) FROM stdin;
aa45858d-3d2d-4099-95b6-39613e99484d	Student Center	active	75	25	2025-07-02 17:05:38.661504
d815b577-65e5-4845-a310-dee6f6c8d070	noida	inactive	190	110	2025-07-05 15:53:38.681819
c2d72758-ad10-4906-bea7-5b44530f036a	Main Campus - Building A	active	84	47	2025-07-02 17:05:38.661504
\.


--
-- Name: addons addons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.addons
    ADD CONSTRAINT addons_pkey PRIMARY KEY (id);


--
-- Name: ingredients ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ingredients
    ADD CONSTRAINT ingredients_pkey PRIMARY KEY (id);


--
-- Name: machine_addons machine_addons_machine_id_addon_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_addons
    ADD CONSTRAINT machine_addons_machine_id_addon_id_key UNIQUE (machine_id, addon_id);


--
-- Name: machine_addons machine_addons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_addons
    ADD CONSTRAINT machine_addons_pkey PRIMARY KEY (id);


--
-- Name: machine_ingredients machine_ingredients_machine_id_ingredient_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_ingredients
    ADD CONSTRAINT machine_ingredients_machine_id_ingredient_id_key UNIQUE (machine_id, ingredient_id);


--
-- Name: machine_ingredients machine_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_ingredients
    ADD CONSTRAINT machine_ingredients_pkey PRIMARY KEY (id);


--
-- Name: order_addons order_addons_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_addons
    ADD CONSTRAINT order_addons_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (id);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: preset_ingredients preset_ingredients_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.preset_ingredients
    ADD CONSTRAINT preset_ingredients_pkey PRIMARY KEY (id);


--
-- Name: presets presets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.presets
    ADD CONSTRAINT presets_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: vending_machines vending_machines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vending_machines
    ADD CONSTRAINT vending_machines_pkey PRIMARY KEY (id);


--
-- Name: idx_machine_addons_addon_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_machine_addons_addon_id ON public.machine_addons USING btree (addon_id);


--
-- Name: idx_machine_addons_machine_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_machine_addons_machine_id ON public.machine_addons USING btree (machine_id);


--
-- Name: idx_machine_ingredients_ingredient_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_machine_ingredients_ingredient_id ON public.machine_ingredients USING btree (ingredient_id);


--
-- Name: idx_machine_ingredients_machine_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_machine_ingredients_machine_id ON public.machine_ingredients USING btree (machine_id);


--
-- Name: idx_order_addons_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_addons_order_id ON public.order_addons USING btree (order_id);


--
-- Name: idx_order_items_order_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_order_items_order_id ON public.order_items USING btree (order_id);


--
-- Name: idx_orders_created_at; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_created_at ON public.orders USING btree (created_at);


--
-- Name: idx_orders_machine_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_machine_id ON public.orders USING btree (machine_id);


--
-- Name: idx_orders_session_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_session_id ON public.orders USING btree (session_id);


--
-- Name: idx_orders_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_orders_status ON public.orders USING btree (status);


--
-- Name: idx_preset_ingredients_preset_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_preset_ingredients_preset_id ON public.preset_ingredients USING btree (preset_id);


--
-- Name: idx_presets_category; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_presets_category ON public.presets USING btree (category);


--
-- Name: machine_addons machine_addons_addon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_addons
    ADD CONSTRAINT machine_addons_addon_id_fkey FOREIGN KEY (addon_id) REFERENCES public.addons(id) ON DELETE RESTRICT;


--
-- Name: machine_addons machine_addons_machine_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_addons
    ADD CONSTRAINT machine_addons_machine_id_fkey FOREIGN KEY (machine_id) REFERENCES public.vending_machines(id) ON DELETE CASCADE;


--
-- Name: machine_ingredients machine_ingredients_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_ingredients
    ADD CONSTRAINT machine_ingredients_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id) ON DELETE RESTRICT;


--
-- Name: machine_ingredients machine_ingredients_machine_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.machine_ingredients
    ADD CONSTRAINT machine_ingredients_machine_id_fkey FOREIGN KEY (machine_id) REFERENCES public.vending_machines(id) ON DELETE CASCADE;


--
-- Name: order_addons order_addons_addon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_addons
    ADD CONSTRAINT order_addons_addon_id_fkey FOREIGN KEY (addon_id) REFERENCES public.addons(id) ON DELETE SET NULL;


--
-- Name: order_addons order_addons_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_addons
    ADD CONSTRAINT order_addons_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: order_items order_items_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id) ON DELETE SET NULL;


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id) ON DELETE CASCADE;


--
-- Name: orders orders_machine_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_machine_id_fkey FOREIGN KEY (machine_id) REFERENCES public.vending_machines(id) ON DELETE SET NULL;


--
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: preset_ingredients preset_ingredients_ingredient_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.preset_ingredients
    ADD CONSTRAINT preset_ingredients_ingredient_id_fkey FOREIGN KEY (ingredient_id) REFERENCES public.ingredients(id) ON DELETE RESTRICT;


--
-- Name: preset_ingredients preset_ingredients_preset_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.preset_ingredients
    ADD CONSTRAINT preset_ingredients_preset_id_fkey FOREIGN KEY (preset_id) REFERENCES public.presets(id) ON DELETE CASCADE;


--
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: pg_database_owner
--

GRANT USAGE ON SCHEMA public TO uharvest;


--
-- Name: TABLE addons; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.addons TO uharvest;


--
-- Name: TABLE ingredients; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.ingredients TO uharvest;


--
-- Name: TABLE machine_addons; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.machine_addons TO uharvest;


--
-- Name: TABLE machine_ingredients; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.machine_ingredients TO uharvest;


--
-- Name: TABLE order_addons; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.order_addons TO uharvest;


--
-- Name: TABLE order_items; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.order_items TO uharvest;


--
-- Name: TABLE orders; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.orders TO uharvest;


--
-- Name: TABLE preset_ingredients; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.preset_ingredients TO uharvest;


--
-- Name: TABLE presets; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.presets TO uharvest;


--
-- Name: TABLE users; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.users TO uharvest;


--
-- Name: TABLE vending_machines; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.vending_machines TO uharvest;


--
-- Name: TABLE v_machine_addon_inventory; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_machine_addon_inventory TO uharvest;


--
-- Name: TABLE v_machine_ingredient_inventory; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_machine_ingredient_inventory TO uharvest;


--
-- Name: TABLE v_complete_machine_inventory; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_complete_machine_inventory TO uharvest;


--
-- Name: TABLE v_available_items_per_machine; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_available_items_per_machine TO uharvest;


--
-- Name: TABLE v_complete_order_details; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_complete_order_details TO uharvest;


--
-- Name: TABLE v_low_stock_alerts; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_low_stock_alerts TO uharvest;


--
-- Name: TABLE v_machine_dashboard; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_machine_dashboard TO uharvest;


--
-- Name: TABLE v_order_addons_details; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_order_addons_details TO uharvest;


--
-- Name: TABLE v_order_items_details; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_order_items_details TO uharvest;


--
-- Name: TABLE v_order_summary; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_order_summary TO uharvest;


--
-- Name: TABLE v_preset_availability_per_machine; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_preset_availability_per_machine TO uharvest;


--
-- Name: TABLE v_preset_details; Type: ACL; Schema: public; Owner: postgres
--

GRANT SELECT,INSERT,DELETE,UPDATE ON TABLE public.v_preset_details TO uharvest;


--
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: postgres
--

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public GRANT SELECT,INSERT,DELETE,UPDATE ON TABLES TO uharvest;


--
-- PostgreSQL database dump complete
--

\unrestrict 7tMNhPxf4ghcab7A58sVifafDpagavSfPaCghagpAFQxz6cSRnOrPam3G7bsDcA

--
-- PostgreSQL database cluster dump complete
--

