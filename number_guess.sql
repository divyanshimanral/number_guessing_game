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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0,
    best_game integer
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'divya', 2, 9);
INSERT INTO public.users VALUES (3, 'user_1788202008178', 2, 168);
INSERT INTO public.users VALUES (21, 'user_1788202516583', 2, 255);
INSERT INTO public.users VALUES (2, 'user_1788202008179', 5, 2);
INSERT INTO public.users VALUES (20, 'user_1788202516584', 5, 20);
INSERT INTO public.users VALUES (5, 'user_1788202051846', 2, 232);
INSERT INTO public.users VALUES (47, 'user_1788203759256', 2, 875);
INSERT INTO public.users VALUES (4, 'user_1788202051847', 5, 29);
INSERT INTO public.users VALUES (7, 'user_1788202059612', 2, 574);
INSERT INTO public.users VALUES (23, 'user_1788202584129', 2, 36);
INSERT INTO public.users VALUES (46, 'user_1788203759257', 5, 231);
INSERT INTO public.users VALUES (6, 'user_1788202059613', 5, 193);
INSERT INTO public.users VALUES (22, 'user_1788202584130', 5, 20);
INSERT INTO public.users VALUES (9, 'user_1788202075224', 2, 416);
INSERT INTO public.users VALUES (8, 'user_1788202075225', 5, 135);
INSERT INTO public.users VALUES (25, 'user_1788202638460', 2, 267);
INSERT INTO public.users VALUES (11, 'user_1788202087368', 2, 117);
INSERT INTO public.users VALUES (49, 'user_1788203826143', 2, 259);
INSERT INTO public.users VALUES (10, 'user_1788202087369', 5, 158);
INSERT INTO public.users VALUES (24, 'user_1788202638461', 5, 269);
INSERT INTO public.users VALUES (13, 'user_1788202131462', 2, 460);
INSERT INTO public.users VALUES (12, 'user_1788202131463', 5, 427);
INSERT INTO public.users VALUES (48, 'user_1788203826144', 5, 46);
INSERT INTO public.users VALUES (27, 'user_1788202700089', 2, 731);
INSERT INTO public.users VALUES (15, 'user_1788202270557', 2, 527);
INSERT INTO public.users VALUES (26, 'user_1788202700090', 5, 25);
INSERT INTO public.users VALUES (14, 'user_1788202270558', 5, 262);
INSERT INTO public.users VALUES (17, 'user_1788202395351', 2, 663);
INSERT INTO public.users VALUES (16, 'user_1788202395352', 5, 24);
INSERT INTO public.users VALUES (29, 'user_1788202786842', 2, 169);
INSERT INTO public.users VALUES (19, 'user_1788202425298', 2, 275);
INSERT INTO public.users VALUES (28, 'user_1788202786843', 5, 288);
INSERT INTO public.users VALUES (18, 'user_1788202425299', 5, 86);
INSERT INTO public.users VALUES (31, 'user_1788203067411', 1, 152);
INSERT INTO public.users VALUES (30, 'user_1788203067412', 4, 124);
INSERT INTO public.users VALUES (33, 'user_1788203140939', 2, 102);
INSERT INTO public.users VALUES (32, 'user_1788203140940', 5, 221);
INSERT INTO public.users VALUES (35, 'user_1788203375498', 2, 387);
INSERT INTO public.users VALUES (34, 'user_1788203375499', 5, 186);
INSERT INTO public.users VALUES (36, 'user_1788203489642', 0, NULL);
INSERT INTO public.users VALUES (37, 'user_1788203489641', 0, NULL);
INSERT INTO public.users VALUES (38, 'user_1788203547550', 0, NULL);
INSERT INTO public.users VALUES (39, 'user_1788203547549', 0, NULL);
INSERT INTO public.users VALUES (40, 'user_1788203597699', 0, NULL);
INSERT INTO public.users VALUES (41, 'user_1788203597698', 0, NULL);
INSERT INTO public.users VALUES (42, 'user_1788203606023', 0, NULL);
INSERT INTO public.users VALUES (43, 'user_1788203606022', 0, NULL);
INSERT INTO public.users VALUES (45, 'user_1788203618555', 2, 73);
INSERT INTO public.users VALUES (44, 'user_1788203618556', 5, 74);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 49, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

