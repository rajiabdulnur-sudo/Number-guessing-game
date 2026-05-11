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
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games VALUES (1, 1, 122);
INSERT INTO public.games VALUES (2, 1, 468);
INSERT INTO public.games VALUES (3, 2, 762);
INSERT INTO public.games VALUES (4, 2, 971);
INSERT INTO public.games VALUES (5, 1, 704);
INSERT INTO public.games VALUES (6, 1, 818);
INSERT INTO public.games VALUES (7, 1, 322);
INSERT INTO public.games VALUES (8, 4, 192);
INSERT INTO public.games VALUES (9, 4, 325);
INSERT INTO public.games VALUES (10, 5, 262);
INSERT INTO public.games VALUES (11, 5, 537);
INSERT INTO public.games VALUES (12, 4, 941);
INSERT INTO public.games VALUES (13, 4, 940);
INSERT INTO public.games VALUES (14, 4, 542);
INSERT INTO public.games VALUES (15, 6, 864);
INSERT INTO public.games VALUES (16, 6, 778);
INSERT INTO public.games VALUES (17, 7, 366);
INSERT INTO public.games VALUES (18, 7, 118);
INSERT INTO public.games VALUES (19, 6, 717);
INSERT INTO public.games VALUES (20, 6, 458);
INSERT INTO public.games VALUES (21, 6, 173);
INSERT INTO public.games VALUES (22, 8, 392);
INSERT INTO public.games VALUES (23, 8, 650);
INSERT INTO public.games VALUES (24, 9, 11);
INSERT INTO public.games VALUES (25, 9, 777);
INSERT INTO public.games VALUES (26, 8, 574);
INSERT INTO public.games VALUES (27, 8, 324);
INSERT INTO public.games VALUES (28, 8, 55);
INSERT INTO public.games VALUES (29, 10, 332);
INSERT INTO public.games VALUES (30, 10, 692);
INSERT INTO public.games VALUES (31, 11, 216);
INSERT INTO public.games VALUES (32, 11, 556);
INSERT INTO public.games VALUES (33, 10, 728);
INSERT INTO public.games VALUES (34, 10, 238);
INSERT INTO public.games VALUES (35, 10, 220);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (1, 'user_1778514752334');
INSERT INTO public.users VALUES (2, 'user_1778514752333');
INSERT INTO public.users VALUES (3, 'raji');
INSERT INTO public.users VALUES (4, 'user_1778515103846');
INSERT INTO public.users VALUES (5, 'user_1778515103845');
INSERT INTO public.users VALUES (6, 'user_1778515267339');
INSERT INTO public.users VALUES (7, 'user_1778515267338');
INSERT INTO public.users VALUES (8, 'user_1778515590480');
INSERT INTO public.users VALUES (9, 'user_1778515590479');
INSERT INTO public.users VALUES (10, 'user_1778515638242');
INSERT INTO public.users VALUES (11, 'user_1778515638241');


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 35, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 11, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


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
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

