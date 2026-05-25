--
-- PostgreSQL database dump
--

\restrict zmviQpJspHVffaZiJbZxroZAi9IAhbfHOgDTQmrlo2CzdGhOFqvN47A5iVigzuc

-- Dumped from database version 16.14 (Homebrew)
-- Dumped by pg_dump version 16.14 (Homebrew)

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
-- Name: users; Type: TABLE; Schema: public; Owner: sabira
--

CREATE TABLE public.users (
    id integer NOT NULL,
    username character varying(50),
    email character varying(100),
    first_name character varying(50),
    last_name character varying(50)
);


ALTER TABLE public.users OWNER TO sabira;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: sabira
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO sabira;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: sabira
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: sabira
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: sabira
--

COPY public.users (id, username, email, first_name, last_name) FROM stdin;
1	kudretzayir	kudretzayir@email.com	Kudret	Zayir
2	johndoe	john.doe@example.com	John	Doe
3	janesmith	jane.smith@example.com	Jane	Smith
4	alicej	alice.j@example.com	Alice	Johnson
5	bobbrown	bob.brown@example.com	Bob	Brown
6	charlied	charlie.d@example.com	Charlie	Davis
7	dianae	diana.e@example.com	Diana	Evans
8	edwardf	edward.f@example.com	Edward	Foster
9	fionag	fiona.g@example.com	Fiona	Green
10	georgeh	george.h@example.com	George	Harris
11	hannahi	hannah.i@example.com	Hannah	Irwin
\.


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: sabira
--

SELECT pg_catalog.setval('public.users_id_seq', 11, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: sabira
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- PostgreSQL database dump complete
--

\unrestrict zmviQpJspHVffaZiJbZxroZAi9IAhbfHOgDTQmrlo2CzdGhOFqvN47A5iVigzuc

