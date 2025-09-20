--
-- PostgreSQL database dump
--

\restrict 8P56iLQEYbxFxhgSbkJVoZ7pvZIaEUuGq1z0aGlKMuXNHeAl7VrwwNkoGLaLzhx

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

-- Started on 2025-09-20 18:37:35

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
-- TOC entry 218 (class 1259 OID 24577)
-- Name: admin; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admin (
    id integer NOT NULL,
    email character varying NOT NULL,
    password character varying NOT NULL
);


ALTER TABLE public.admin OWNER TO postgres;

--
-- TOC entry 217 (class 1259 OID 24576)
-- Name: admin_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admin_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admin_id_seq OWNER TO postgres;

--
-- TOC entry 4972 (class 0 OID 0)
-- Dependencies: 217
-- Name: admin_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admin_id_seq OWNED BY public.admin.id;


--
-- TOC entry 224 (class 1259 OID 24868)
-- Name: admins; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.admins (
    id integer NOT NULL,
    email character varying NOT NULL,
    password character varying NOT NULL
);


ALTER TABLE public.admins OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 24867)
-- Name: admins_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.admins_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.admins_id_seq OWNER TO postgres;

--
-- TOC entry 4973 (class 0 OID 0)
-- Dependencies: 223
-- Name: admins_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.admins_id_seq OWNED BY public.admins.id;


--
-- TOC entry 226 (class 1259 OID 24880)
-- Name: purchases; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.purchases (
    id integer NOT NULL,
    user_id integer,
    sweet_id integer,
    quantity integer NOT NULL,
    price_at_purchase numeric(10,2) NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.purchases OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 24879)
-- Name: purchases_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.purchases_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.purchases_id_seq OWNER TO postgres;

--
-- TOC entry 4974 (class 0 OID 0)
-- Dependencies: 225
-- Name: purchases_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.purchases_id_seq OWNED BY public.purchases.id;


--
-- TOC entry 228 (class 1259 OID 24899)
-- Name: restocks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.restocks (
    id integer NOT NULL,
    admin_id integer,
    sweet_id integer,
    quantity integer NOT NULL,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.restocks OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 24898)
-- Name: restocks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.restocks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.restocks_id_seq OWNER TO postgres;

--
-- TOC entry 4975 (class 0 OID 0)
-- Dependencies: 227
-- Name: restocks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.restocks_id_seq OWNED BY public.restocks.id;


--
-- TOC entry 222 (class 1259 OID 24854)
-- Name: sweets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sweets (
    id integer NOT NULL,
    name character varying NOT NULL,
    category character varying NOT NULL,
    price numeric(10,2) NOT NULL,
    quantity integer NOT NULL,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.sweets OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 24853)
-- Name: sweets_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sweets_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sweets_id_seq OWNER TO postgres;

--
-- TOC entry 4976 (class 0 OID 0)
-- Dependencies: 221
-- Name: sweets_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sweets_id_seq OWNED BY public.sweets.id;


--
-- TOC entry 220 (class 1259 OID 24839)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying NOT NULL,
    email character varying NOT NULL,
    hashed_password character varying NOT NULL,
    is_admin boolean,
    created_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 24838)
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
-- TOC entry 4977 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4767 (class 2604 OID 24580)
-- Name: admin id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin ALTER COLUMN id SET DEFAULT nextval('public.admin_id_seq'::regclass);


--
-- TOC entry 4773 (class 2604 OID 24871)
-- Name: admins id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins ALTER COLUMN id SET DEFAULT nextval('public.admins_id_seq'::regclass);


--
-- TOC entry 4774 (class 2604 OID 24883)
-- Name: purchases id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases ALTER COLUMN id SET DEFAULT nextval('public.purchases_id_seq'::regclass);


--
-- TOC entry 4776 (class 2604 OID 24902)
-- Name: restocks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restocks ALTER COLUMN id SET DEFAULT nextval('public.restocks_id_seq'::regclass);


--
-- TOC entry 4770 (class 2604 OID 24857)
-- Name: sweets id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sweets ALTER COLUMN id SET DEFAULT nextval('public.sweets_id_seq'::regclass);


--
-- TOC entry 4768 (class 2604 OID 24842)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4956 (class 0 OID 24577)
-- Dependencies: 218
-- Data for Name: admin; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admin (id, email, password) FROM stdin;
\.


--
-- TOC entry 4962 (class 0 OID 24868)
-- Dependencies: 224
-- Data for Name: admins; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.admins (id, email, password) FROM stdin;
1	korukoppulamohanapriya@gmail.com	$2b$12$hKWl.S0KDFs578/3v4HfSOUt6pqmhJx7kHbcq5iba.FJvnOh4KBmS
\.


--
-- TOC entry 4964 (class 0 OID 24880)
-- Dependencies: 226
-- Data for Name: purchases; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.purchases (id, user_id, sweet_id, quantity, price_at_purchase, created_at) FROM stdin;
\.


--
-- TOC entry 4966 (class 0 OID 24899)
-- Dependencies: 228
-- Data for Name: restocks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.restocks (id, admin_id, sweet_id, quantity, created_at) FROM stdin;
\.


--
-- TOC entry 4960 (class 0 OID 24854)
-- Dependencies: 222
-- Data for Name: sweets; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.sweets (id, name, category, price, quantity, created_at, updated_at) FROM stdin;
1	Chocolate Cake	Cake	250.00	10	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
2	Strawberry Cupcake	Cupcake	50.00	20	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
3	Vanilla Donut	Donut	30.00	15	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
4	Mango Lollipop	Candy	10.00	50	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
5	Butterscotch Toffee	Candy	5.00	100	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
6	Black Forest Cake	Cake	300.00	5	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
7	Red Velvet Cupcake	Cupcake	60.00	12	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
8	Caramel Brownie	Brownie	40.00	18	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
10	Gulab Jamun	Indian Sweet	15.00	25	2025-09-20 17:41:17.86162+05:30	2025-09-20 17:41:17.86162+05:30
11	Malai laddu	Sweet	30.00	25	2025-09-20 17:41:47.619777+05:30	2025-09-20 17:41:47.619777+05:30
\.


--
-- TOC entry 4958 (class 0 OID 24839)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, username, email, hashed_password, is_admin, created_at) FROM stdin;
1	Mohana	m.priya.k004@gmail.com	$2b$12$g/ml8rkfMD4mTEerbDMRGeZ8wIMgv3WkCIJEfrDWgXiqnSt.zUDsO	f	2025-09-20 17:40:04.18899+05:30
\.


--
-- TOC entry 4978 (class 0 OID 0)
-- Dependencies: 217
-- Name: admin_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admin_id_seq', 1, false);


--
-- TOC entry 4979 (class 0 OID 0)
-- Dependencies: 223
-- Name: admins_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.admins_id_seq', 1, true);


--
-- TOC entry 4980 (class 0 OID 0)
-- Dependencies: 225
-- Name: purchases_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.purchases_id_seq', 1, false);


--
-- TOC entry 4981 (class 0 OID 0)
-- Dependencies: 227
-- Name: restocks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.restocks_id_seq', 1, false);


--
-- TOC entry 4982 (class 0 OID 0)
-- Dependencies: 221
-- Name: sweets_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sweets_id_seq', 11, true);


--
-- TOC entry 4983 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 1, true);


--
-- TOC entry 4779 (class 2606 OID 24586)
-- Name: admin admin_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin
    ADD CONSTRAINT admin_email_key UNIQUE (email);


--
-- TOC entry 4781 (class 2606 OID 24584)
-- Name: admin admin_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admin
    ADD CONSTRAINT admin_pkey PRIMARY KEY (id);


--
-- TOC entry 4796 (class 2606 OID 24877)
-- Name: admins admins_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT admins_email_key UNIQUE (email);


--
-- TOC entry 4798 (class 2606 OID 24875)
-- Name: admins admins_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.admins
    ADD CONSTRAINT admins_pkey PRIMARY KEY (id);


--
-- TOC entry 4802 (class 2606 OID 24886)
-- Name: purchases purchases_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_pkey PRIMARY KEY (id);


--
-- TOC entry 4805 (class 2606 OID 24905)
-- Name: restocks restocks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restocks
    ADD CONSTRAINT restocks_pkey PRIMARY KEY (id);


--
-- TOC entry 4792 (class 2606 OID 24865)
-- Name: sweets sweets_name_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sweets
    ADD CONSTRAINT sweets_name_key UNIQUE (name);


--
-- TOC entry 4794 (class 2606 OID 24863)
-- Name: sweets sweets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sweets
    ADD CONSTRAINT sweets_pkey PRIMARY KEY (id);


--
-- TOC entry 4785 (class 2606 OID 24851)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4787 (class 2606 OID 24847)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4789 (class 2606 OID 24849)
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- TOC entry 4782 (class 1259 OID 24587)
-- Name: ix_admin_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_admin_id ON public.admin USING btree (id);


--
-- TOC entry 4799 (class 1259 OID 24878)
-- Name: ix_admins_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_admins_id ON public.admins USING btree (id);


--
-- TOC entry 4800 (class 1259 OID 24897)
-- Name: ix_purchases_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_purchases_id ON public.purchases USING btree (id);


--
-- TOC entry 4803 (class 1259 OID 24916)
-- Name: ix_restocks_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_restocks_id ON public.restocks USING btree (id);


--
-- TOC entry 4790 (class 1259 OID 24866)
-- Name: ix_sweets_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_sweets_id ON public.sweets USING btree (id);


--
-- TOC entry 4783 (class 1259 OID 24852)
-- Name: ix_users_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX ix_users_id ON public.users USING btree (id);


--
-- TOC entry 4806 (class 2606 OID 24892)
-- Name: purchases purchases_sweet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_sweet_id_fkey FOREIGN KEY (sweet_id) REFERENCES public.sweets(id);


--
-- TOC entry 4807 (class 2606 OID 24887)
-- Name: purchases purchases_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.purchases
    ADD CONSTRAINT purchases_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- TOC entry 4808 (class 2606 OID 24906)
-- Name: restocks restocks_admin_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restocks
    ADD CONSTRAINT restocks_admin_id_fkey FOREIGN KEY (admin_id) REFERENCES public.users(id);


--
-- TOC entry 4809 (class 2606 OID 24911)
-- Name: restocks restocks_sweet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.restocks
    ADD CONSTRAINT restocks_sweet_id_fkey FOREIGN KEY (sweet_id) REFERENCES public.sweets(id);


-- Completed on 2025-09-20 18:37:36

--
-- PostgreSQL database dump complete
--

\unrestrict 8P56iLQEYbxFxhgSbkJVoZ7pvZIaEUuGq1z0aGlKMuXNHeAl7VrwwNkoGLaLzhx

