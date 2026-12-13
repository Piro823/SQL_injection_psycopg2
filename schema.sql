--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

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
-- Name: prodotti; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.prodotti (
    id_prodotto integer NOT NULL,
    tipo text NOT NULL,
    pezzatura text,
    prodotto text NOT NULL,
    scelta text
);


--
-- Name: prodotti_id_prodotto_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.prodotti_id_prodotto_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: prodotti_id_prodotto_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.prodotti_id_prodotto_seq OWNED BY public.prodotti.id_prodotto;


--
-- Name: prodotti id_prodotto; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodotti ALTER COLUMN id_prodotto SET DEFAULT nextval('public.prodotti_id_prodotto_seq'::regclass);


--
-- Name: prodotti prodotti_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.prodotti
    ADD CONSTRAINT prodotti_pkey PRIMARY KEY (id_prodotto);


--
-- PostgreSQL database dump complete
--

