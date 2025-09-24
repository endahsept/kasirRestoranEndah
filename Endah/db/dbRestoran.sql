--
-- PostgreSQL database dump
--

-- Dumped from database version 13.21
-- Dumped by pg_dump version 13.21

-- Started on 2025-09-24 07:45:13

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- TOC entry 201 (class 1259 OID 16403)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    "idCustomer" integer NOT NULL,
    "namaCustomer" character varying,
    "memberCustomer" integer
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 206 (class 1259 OID 16443)
-- Name: detailMenu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."detailMenu" (
    "totalHarga" numeric,
    "jumlahMenu" integer,
    "idMenu" integer,
    "idDetail" integer NOT NULL,
    "idTransaksi" integer,
    "hargaMenu" numeric,
    status character varying,
    catatan character varying
);


ALTER TABLE public."detailMenu" OWNER TO postgres;

--
-- TOC entry 208 (class 1259 OID 16466)
-- Name: inventory; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inventory (
    "idBarang" integer NOT NULL,
    "namaBarang" character varying,
    "hargaBarang" integer,
    "jumlahBarang" integer,
    "kategoriBarang" character varying
);


ALTER TABLE public.inventory OWNER TO postgres;

--
-- TOC entry 209 (class 1259 OID 16476)
-- Name: login; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.login (
    "idUser" integer NOT NULL,
    username character varying(50),
    password character varying(50)
);


ALTER TABLE public.login OWNER TO postgres;

--
-- TOC entry 205 (class 1259 OID 16435)
-- Name: meja; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.meja (
    "idMeja" integer NOT NULL,
    "noMeja" integer,
    kapasitas integer,
    status character varying
);


ALTER TABLE public.meja OWNER TO postgres;

--
-- TOC entry 202 (class 1259 OID 16411)
-- Name: member; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.member (
    "idMember" integer NOT NULL,
    "idCustomer" integer,
    "noTelfon" character varying,
    email character varying,
    alamat character varying,
    "namaMember" character varying
);


ALTER TABLE public.member OWNER TO postgres;

--
-- TOC entry 204 (class 1259 OID 16427)
-- Name: menu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu (
    "idMenu" integer NOT NULL,
    "namaMenu" character varying,
    harga numeric,
    jumlah integer,
    kategori character varying
);


ALTER TABLE public.menu OWNER TO postgres;

--
-- TOC entry 203 (class 1259 OID 16419)
-- Name: metodeTransaksi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public."metodeTransaksi" (
    "idMetode" integer NOT NULL,
    "namaMetode" character varying,
    deskripsi text,
    "statusAktif" boolean,
    "biayaAdmin" numeric
);


ALTER TABLE public."metodeTransaksi" OWNER TO postgres;

--
-- TOC entry 207 (class 1259 OID 16458)
-- Name: pegawai; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pegawai (
    "idPegawai" integer NOT NULL,
    "namaPegawai" character varying,
    "alamatPegawai" text,
    "noTelPegawai" character varying,
    "statusPegawai" character varying
);


ALTER TABLE public.pegawai OWNER TO postgres;

--
-- TOC entry 210 (class 1259 OID 24591)
-- Name: pegawai_idPegawai_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

ALTER TABLE public.pegawai ALTER COLUMN "idPegawai" ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public."pegawai_idPegawai_seq"
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 200 (class 1259 OID 16395)
-- Name: transaksi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.transaksi (
    "idTransaksi" integer NOT NULL,
    "tanggalTransaksi" date,
    "idUser" integer,
    "idPelanggan" integer,
    "totalTransaksi" numeric,
    diskon numeric,
    "metodeTransaksi" character varying,
    "idPegawai" integer,
    pajak numeric,
    service numeric,
    "noMeja" integer,
    "namaCustomer" character varying,
    "tanggalPesan" date
);


ALTER TABLE public.transaksi OWNER TO postgres;

--
-- TOC entry 3046 (class 0 OID 16403)
-- Dependencies: 201
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer ("idCustomer", "namaCustomer", "memberCustomer") FROM stdin;
\.


--
-- TOC entry 3051 (class 0 OID 16443)
-- Dependencies: 206
-- Data for Name: detailMenu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."detailMenu" ("totalHarga", "jumlahMenu", "idMenu", "idDetail", "idTransaksi", "hargaMenu", status, catatan) FROM stdin;
\.


--
-- TOC entry 3053 (class 0 OID 16466)
-- Dependencies: 208
-- Data for Name: inventory; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.inventory ("idBarang", "namaBarang", "hargaBarang", "jumlahBarang", "kategoriBarang") FROM stdin;
\.


--
-- TOC entry 3054 (class 0 OID 16476)
-- Dependencies: 209
-- Data for Name: login; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.login ("idUser", username, password) FROM stdin;
1	admin	admin123
2	kal	kal123
\.


--
-- TOC entry 3050 (class 0 OID 16435)
-- Dependencies: 205
-- Data for Name: meja; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.meja ("idMeja", "noMeja", kapasitas, status) FROM stdin;
\.


--
-- TOC entry 3047 (class 0 OID 16411)
-- Dependencies: 202
-- Data for Name: member; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.member ("idMember", "idCustomer", "noTelfon", email, alamat, "namaMember") FROM stdin;
\.


--
-- TOC entry 3049 (class 0 OID 16427)
-- Dependencies: 204
-- Data for Name: menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu ("idMenu", "namaMenu", harga, jumlah, kategori) FROM stdin;
1	Ayam Bakar	15000	1	Makanan
2	Ayam Goreng	12000	1	Makanan
3	Es Teh	3000	1	Minuman
4	Es Jeruk	3000	1	Minuman
5	Ikan Goreng	10000	1	Makanan
6	Ikan Bakar	13000	1	Makanan
7	Air Putih	2000	1	Minuman
\.


--
-- TOC entry 3048 (class 0 OID 16419)
-- Dependencies: 203
-- Data for Name: metodeTransaksi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public."metodeTransaksi" ("idMetode", "namaMetode", deskripsi, "statusAktif", "biayaAdmin") FROM stdin;
\.


--
-- TOC entry 3052 (class 0 OID 16458)
-- Dependencies: 207
-- Data for Name: pegawai; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.pegawai ("idPegawai", "namaPegawai", "alamatPegawai", "noTelPegawai", "statusPegawai") FROM stdin;
\.


--
-- TOC entry 3045 (class 0 OID 16395)
-- Dependencies: 200
-- Data for Name: transaksi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.transaksi ("idTransaksi", "tanggalTransaksi", "idUser", "idPelanggan", "totalTransaksi", diskon, "metodeTransaksi", "idPegawai", pajak, service, "noMeja", "namaCustomer", "tanggalPesan") FROM stdin;
\.


--
-- TOC entry 3061 (class 0 OID 0)
-- Dependencies: 210
-- Name: pegawai_idPegawai_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public."pegawai_idPegawai_seq"', 1, false);


--
-- TOC entry 2898 (class 2606 OID 16410)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY ("idCustomer");


--
-- TOC entry 2908 (class 2606 OID 16475)
-- Name: detailMenu detailMenu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."detailMenu"
    ADD CONSTRAINT "detailMenu_pkey" PRIMARY KEY ("idDetail");


--
-- TOC entry 2912 (class 2606 OID 16473)
-- Name: inventory inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.inventory
    ADD CONSTRAINT inventory_pkey PRIMARY KEY ("idBarang");


--
-- TOC entry 2914 (class 2606 OID 16480)
-- Name: login login_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.login
    ADD CONSTRAINT login_pkey PRIMARY KEY ("idUser");


--
-- TOC entry 2906 (class 2606 OID 16442)
-- Name: meja meja_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.meja
    ADD CONSTRAINT meja_pkey PRIMARY KEY ("idMeja");


--
-- TOC entry 2900 (class 2606 OID 16418)
-- Name: member member_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.member
    ADD CONSTRAINT member_pkey PRIMARY KEY ("idMember");


--
-- TOC entry 2904 (class 2606 OID 16434)
-- Name: menu menu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu
    ADD CONSTRAINT menu_pkey PRIMARY KEY ("idMenu");


--
-- TOC entry 2902 (class 2606 OID 16426)
-- Name: metodeTransaksi metodeTransaksi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public."metodeTransaksi"
    ADD CONSTRAINT "metodeTransaksi_pkey" PRIMARY KEY ("idMetode");


--
-- TOC entry 2910 (class 2606 OID 16465)
-- Name: pegawai pegawai_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pegawai
    ADD CONSTRAINT pegawai_pkey PRIMARY KEY ("idPegawai");


--
-- TOC entry 2896 (class 2606 OID 16402)
-- Name: transaksi transaksi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.transaksi
    ADD CONSTRAINT transaksi_pkey PRIMARY KEY ("idTransaksi");


-- Completed on 2025-09-24 07:45:13

--
-- PostgreSQL database dump complete
--

