--
-- PostgreSQL database dump
--

\restrict mP0I3dnkTQbCq26Y9biOXqYnXQ77jdfovbYzVXRKpvpluEF9yhLWP6Y0zFOEz4v

-- Dumped from database version 17.12
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-25 01:19:02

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
-- TOC entry 224 (class 1259 OID 17081)
-- Name: baskets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.baskets (
    id integer NOT NULL,
    order_id integer NOT NULL,
    bouquet_id integer NOT NULL,
    quantity integer DEFAULT 1 NOT NULL,
    CONSTRAINT baskets_quantity_check CHECK ((quantity > 0))
);
ALTER TABLE ONLY public.baskets ALTER COLUMN id SET (pg_attver=50955840);
ALTER TABLE ONLY public.baskets ALTER COLUMN order_id SET (pg_attver=50955840);
ALTER TABLE ONLY public.baskets ALTER COLUMN bouquet_id SET (pg_attver=50955840);
ALTER TABLE ONLY public.baskets ALTER COLUMN quantity SET (pg_attver=50955840);


ALTER TABLE public.baskets OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17080)
-- Name: baskets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.baskets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.baskets_id_seq OWNER TO postgres;

--
-- TOC entry 4937 (class 0 OID 0)
-- Dependencies: 223
-- Name: baskets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.baskets_id_seq OWNED BY public.baskets.id;


--
-- TOC entry 220 (class 1259 OID 17061)
-- Name: bouquets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bouquets (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    img character varying(255) NOT NULL,
    price numeric(10,2) NOT NULL
);
ALTER TABLE ONLY public.bouquets ALTER COLUMN id SET (pg_attver=50907648);
ALTER TABLE ONLY public.bouquets ALTER COLUMN name SET (pg_attver=50907648);
ALTER TABLE ONLY public.bouquets ALTER COLUMN img SET (pg_attver=50907648);
ALTER TABLE ONLY public.bouquets ALTER COLUMN price SET (pg_attver=50907648);


ALTER TABLE public.bouquets OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17060)
-- Name: bouquets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bouquets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bouquets_id_seq OWNER TO postgres;

--
-- TOC entry 4938 (class 0 OID 0)
-- Dependencies: 219
-- Name: bouquets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bouquets_id_seq OWNED BY public.bouquets.id;


--
-- TOC entry 222 (class 1259 OID 17068)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    user_id integer NOT NULL,
    delivery_time timestamp without time zone,
    delivery_address character varying(255),
    cost numeric(10,2),
    name character varying(150),
    phone character varying(16),
    is_completed boolean DEFAULT false NOT NULL
);
ALTER TABLE ONLY public.orders ALTER COLUMN id SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN user_id SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN delivery_time SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN delivery_address SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN cost SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN name SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN phone SET (pg_attver=50927608);
ALTER TABLE ONLY public.orders ALTER COLUMN is_completed SET (pg_attver=50927608);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17067)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- TOC entry 4939 (class 0 OID 0)
-- Dependencies: 221
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 218 (class 1259 OID 17050)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(150) NOT NULL,
    login character varying(100) NOT NULL,
    password character varying(255) NOT NULL,
    phone character varying(16) NOT NULL,
    address character varying(255) NOT NULL
);
ALTER TABLE ONLY public.users ALTER COLUMN id SET (pg_attver=50799712);
ALTER TABLE ONLY public.users ALTER COLUMN name SET (pg_attver=50799712);
ALTER TABLE ONLY public.users ALTER COLUMN login SET (pg_attver=50799712);
ALTER TABLE ONLY public.users ALTER COLUMN password SET (pg_attver=50799712);
ALTER TABLE ONLY public.users ALTER COLUMN phone SET (pg_attver=50799712);
ALTER TABLE ONLY public.users ALTER COLUMN address SET (pg_attver=50799712);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 17049)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4940 (class 0 OID 0)
-- Dependencies: 217
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4761 (class 2604 OID 17084)
-- Name: baskets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.baskets ALTER COLUMN id SET DEFAULT nextval('public.baskets_id_seq'::regclass);


--
-- TOC entry 4758 (class 2604 OID 17064)
-- Name: bouquets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bouquets ALTER COLUMN id SET DEFAULT nextval('public.bouquets_id_seq'::regclass);


--
-- TOC entry 4759 (class 2604 OID 17071)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4757 (class 2604 OID 17053)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4931 (class 0 OID 17081)
-- Dependencies: 224
-- Data for Name: baskets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.baskets (id, order_id, bouquet_id, quantity) VALUES (4, 1, 1, 2);
INSERT INTO public.baskets (id, order_id, bouquet_id, quantity) VALUES (3, 1, 2, 2);
INSERT INTO public.baskets (id, order_id, bouquet_id, quantity) VALUES (5, 1, 9, 1);


--
-- TOC entry 4927 (class 0 OID 17061)
-- Dependencies: 220
-- Data for Name: bouquets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.bouquets (id, name, img, price) VALUES (1, 'Нежный букет с ранункулюсом', '1.jpg', 3000.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (2, 'Букет для учителя', '2.jpg', 1900.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (3, 'Корзинка пионовидных кустовых роз', '3.jpg', 3100.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (4, 'Нежный букет из маттиолы', '4.jpg', 1500.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (5, 'Нежный букет для любого случая с пионовидными розами', '5.jpg', 2500.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (6, 'Нежные тюльпаны', '6.jpg', 5000.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (7, 'Букет с ранункулюсами, готрензией, анемонами и тюльпанами', '7.jpg', 3000.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (8, 'Мини-букет с кенийской розой и эустомой', '8.jpg', 1500.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (9, 'Мини-букет с герберами', '9.jpg', 1600.00);
INSERT INTO public.bouquets (id, name, img, price) VALUES (10, 'Нежный букет с тюльпанами и диантусом', '10.jpg', 2000.00);


--
-- TOC entry 4929 (class 0 OID 17068)
-- Dependencies: 222
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.orders (id, user_id, delivery_time, delivery_address, cost, name, phone, is_completed) VALUES (1, 1, NULL, 'ул. Майкова, д. 74, кв. 230', 11400.00, 'Алиева Анисья Валерьевна', '+7 910 501-03-93', true);


--
-- TOC entry 4925 (class 0 OID 17050)
-- Dependencies: 218
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users (id, name, login, password, phone, address) VALUES (1, 'Алиева Анисья Валерьевна', 'AnisyaAlieva874', 'XG1hVtpkq85H', '+7 910 501-03-93', 'ул. Майкова, д. 74, кв. 230');
INSERT INTO public.users (id, name, login, password, phone, address) VALUES (2, 'Бердинских Максим Макарович', 'MaksimBerdinskih97', 'MFuKIF59pZYn', '+7 945 123-37-64', 'ул. Академика Петровского, д. 118, кв. 41');
INSERT INTO public.users (id, name, login, password, phone, address) VALUES (3, 'Чудин Федор Александрович', 'FedorChudin663', '9vsmbwSjXxqX', '+7 995 436-60-62', 'ул. Клеверная, д. 73, кв. 209');
INSERT INTO public.users (id, name, login, password, phone, address) VALUES (4, 'Амбарцумян Неонила Федоровна', 'NeonilaAmbartsumyan781', 'Q8cuutiXoWtF', '+7 969 339-47-16', 'ул. Зоологический пер, д. 105, кв. 52');
INSERT INTO public.users (id, name, login, password, phone, address) VALUES (5, 'Ковалевский Соломон Иванович', 'SolomonKovalevskiy323', 'I4vTgshY9Qlk', '+7 905 072-03-69', 'ул. Тосина, д. 37, кв. 225');
INSERT INTO public.users (id, name, login, password, phone, address) VALUES (6, 'ааики', 'риавукри', 'уиравук', 'иакуриаку', 'ивкуир');
INSERT INTO public.users (id, name, login, password, phone, address) VALUES (7, 'у4ицецтц', 'ие4цчит', 'ие4цт5и', '+7 868 808-08-99', 'ул. ц4ти, д. 23');


--
-- TOC entry 4941 (class 0 OID 0)
-- Dependencies: 223
-- Name: baskets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.baskets_id_seq', 5, true);


--
-- TOC entry 4942 (class 0 OID 0)
-- Dependencies: 219
-- Name: bouquets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bouquets_id_seq', 10, true);


--
-- TOC entry 4943 (class 0 OID 0)
-- Dependencies: 221
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, true);


--
-- TOC entry 4944 (class 0 OID 0)
-- Dependencies: 217
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- TOC entry 4773 (class 2606 OID 17090)
-- Name: baskets baskets_order_id_bouquet_id_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.baskets
    ADD CONSTRAINT baskets_order_id_bouquet_id_key UNIQUE (order_id, bouquet_id);


--
-- TOC entry 4775 (class 2606 OID 17088)
-- Name: baskets baskets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.baskets
    ADD CONSTRAINT baskets_pkey PRIMARY KEY (id);


--
-- TOC entry 4769 (class 2606 OID 17066)
-- Name: bouquets bouquets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bouquets
    ADD CONSTRAINT bouquets_pkey PRIMARY KEY (id);


--
-- TOC entry 4771 (class 2606 OID 17074)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4765 (class 2606 OID 17059)
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- TOC entry 4767 (class 2606 OID 17057)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4777 (class 2606 OID 17096)
-- Name: baskets baskets_bouquet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.baskets
    ADD CONSTRAINT baskets_bouquet_id_fkey FOREIGN KEY (bouquet_id) REFERENCES public.bouquets(id);


--
-- TOC entry 4778 (class 2606 OID 17091)
-- Name: baskets baskets_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.baskets
    ADD CONSTRAINT baskets_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- TOC entry 4776 (class 2606 OID 17075)
-- Name: orders orders_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


-- Completed on 2026-12-25 01:19:03

--
-- PostgreSQL database dump complete
--

\unrestrict mP0I3dnkTQbCq26Y9biOXqYnXQ77jdfovbYzVXRKpvpluEF9yhLWP6Y0zFOEz4v

