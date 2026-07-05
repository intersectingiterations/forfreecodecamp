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

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(60),
    colors character varying(100) NOT NULL,
    approx_num_of_stars_in_billions numeric(2,1),
    approx_num_of_planets_in_trillions numeric(2,1),
    chance_of_advanced_civilization numeric(3,1)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: historic_journeys; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.historic_journeys (
    historic_journeys_id integer NOT NULL,
    name character varying(150),
    purpose_of_journey text,
    avg_parsecs numeric(5,4),
    for_requirement integer NOT NULL,
    planet_id integer,
    galaxy_id integer,
    star_id integer,
    moon_id integer
);


ALTER TABLE public.historic_journeys OWNER TO freecodecamp;

--
-- Name: historic_journeys_journey_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.historic_journeys_journey_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.historic_journeys_journey_id_seq OWNER TO freecodecamp;

--
-- Name: historic_journeys_journey_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.historic_journeys_journey_id_seq OWNED BY public.historic_journeys.historic_journeys_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(60),
    colors character varying(100) NOT NULL,
    chance_of_advanced_civilization numeric(2,1),
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(60),
    moons_present boolean,
    rings_present boolean,
    number_of_moons integer,
    number_of_rings integer,
    colors character varying(100) NOT NULL,
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(60),
    approx_size_in_millions_of_km numeric(4,1),
    colors character varying(100) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: historic_journeys historic_journeys_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys ALTER COLUMN historic_journeys_id SET DEFAULT nextval('public.historic_journeys_journey_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Penelope', 'Blue & Green', 1.3, 4.5, 44.6);
INSERT INTO public.galaxy VALUES (2, 'Seraphone', 'Red', 3.3, 6.7, 56.7);
INSERT INTO public.galaxy VALUES (3, 'Quinta', 'Blue, Purple, Green', 2.1, 3.4, 36.5);
INSERT INTO public.galaxy VALUES (4, 'Philamina', 'Green', 1.1, 3.2, 15.6);
INSERT INTO public.galaxy VALUES (5, 'Persimmon', 'Orange & Pink', 3.4, 5.6, 67.8);
INSERT INTO public.galaxy VALUES (6, 'Euphonia', 'Opal Iridescent Pink', 2.4, 3.4, 44.5);


--
-- Data for Name: historic_journeys; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.historic_journeys VALUES (2, 'journey to the center of the galaxy', 'is there really a black hole there? scientific expedition fifa123', 1.3495, 5, NULL, 4, NULL, NULL);
INSERT INTO public.historic_journeys VALUES (3, 'lil uzi takes us on trip', 'does there need to be one?', 3.4455, 5, 10, 5, 4, 19);
INSERT INTO public.historic_journeys VALUES (4, 'neon trip', 'we are going on a trip in our fave rocketship moving through the skies, little einsteins', 6.4455, 5, 1, 2, 3, 11);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'A', 'red', 1.3, 1);
INSERT INTO public.moon VALUES (2, 'B', 'orange', 2.3, 2);
INSERT INTO public.moon VALUES (3, 'C', 'yellow', 3.4, 3);
INSERT INTO public.moon VALUES (4, 'D', 'green', 5.5, 4);
INSERT INTO public.moon VALUES (5, 'E', 'yellow', 6.7, 5);
INSERT INTO public.moon VALUES (6, 'F', 'yellow', 3.4, 6);
INSERT INTO public.moon VALUES (7, 'G', 'red', 1.3, 7);
INSERT INTO public.moon VALUES (8, 'H', 'orange', 2.3, 8);
INSERT INTO public.moon VALUES (9, 'I', 'yellow', 3.4, 9);
INSERT INTO public.moon VALUES (10, 'J', 'green', 5.5, 10);
INSERT INTO public.moon VALUES (11, 'K', 'yellow', 6.7, 11);
INSERT INTO public.moon VALUES (12, 'L', 'yellow', 3.4, 12);
INSERT INTO public.moon VALUES (13, 'MA', 'red', 1.3, 1);
INSERT INTO public.moon VALUES (14, 'NB', 'orange', 2.3, 2);
INSERT INTO public.moon VALUES (15, 'OC', 'yellow', 3.4, 3);
INSERT INTO public.moon VALUES (16, 'PD', 'green', 5.5, 4);
INSERT INTO public.moon VALUES (17, 'QE', 'yellow', 6.7, 5);
INSERT INTO public.moon VALUES (18, 'RF', 'yellow', 3.4, 6);
INSERT INTO public.moon VALUES (19, 'SG', 'red', 1.3, 7);
INSERT INTO public.moon VALUES (20, 'TH', 'orange', 2.3, 8);
INSERT INTO public.moon VALUES (21, 'UI', 'yellow', 3.4, 9);
INSERT INTO public.moon VALUES (22, 'VJ', 'green', 5.5, 10);
INSERT INTO public.moon VALUES (23, 'WK', 'yellow', 6.7, 11);
INSERT INTO public.moon VALUES (24, 'XL', 'yellow', 3.4, 12);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Phoebe', false, true, 0, 1, 'cream', 5);
INSERT INTO public.planet VALUES (2, 'Jen', true, false, 3, 0, 'beige', 5);
INSERT INTO public.planet VALUES (3, 'Ross', false, false, 0, 0, 'grey', 5);
INSERT INTO public.planet VALUES (4, 'Serana', false, true, 0, 5, 'blue', 1);
INSERT INTO public.planet VALUES (5, 'Venus', true, true, 1, 2, 'blue', 1);
INSERT INTO public.planet VALUES (6, 'Theo', true, true, 4, 6, 'green', 6);
INSERT INTO public.planet VALUES (7, 'Tilly', false, true, 0, 9, 'yellow', 6);
INSERT INTO public.planet VALUES (8, 'Trent', true, false, 1, 0, 'green', 6);
INSERT INTO public.planet VALUES (9, 'Phillip', true, true, 1, 1, 'blue', 6);
INSERT INTO public.planet VALUES (10, 'Pride', true, true, 3, 1, 'pink', 2);
INSERT INTO public.planet VALUES (11, 'Prejudice', false, false, 0, 0, 'grey', 3);
INSERT INTO public.planet VALUES (12, 'Zombies', true, false, 1, 0, 'green', 4);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Dory', 136.1, 'blue', 3);
INSERT INTO public.star VALUES (2, 'Nemo', 40.1, 'orange', 5);
INSERT INTO public.star VALUES (3, 'Ursula', 20.3, 'purple', 3);
INSERT INTO public.star VALUES (4, 'Triton', 156.7, 'teal', 1);
INSERT INTO public.star VALUES (5, 'Flounder', 23.8, 'Yellow', 5);
INSERT INTO public.star VALUES (6, 'Yaya', 400.6, 'maroon and red', 2);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: historic_journeys_journey_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.historic_journeys_journey_id_seq', 4, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: historic_journeys historic_journeys_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys
    ADD CONSTRAINT historic_journeys_name_key UNIQUE (name);


--
-- Name: historic_journeys historic_journeys_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys
    ADD CONSTRAINT historic_journeys_pkey PRIMARY KEY (historic_journeys_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: historic_journeys historic_journeys_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys
    ADD CONSTRAINT historic_journeys_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: historic_journeys historic_journeys_moon_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys
    ADD CONSTRAINT historic_journeys_moon_id_fkey FOREIGN KEY (moon_id) REFERENCES public.moon(moon_id);


--
-- Name: historic_journeys historic_journeys_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys
    ADD CONSTRAINT historic_journeys_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: historic_journeys historic_journeys_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.historic_journeys
    ADD CONSTRAINT historic_journeys_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

