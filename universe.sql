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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    speed integer,
    tail_length numeric,
    description text,
    size integer,
    is_periodic boolean,
    is_visible boolean
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    distance_from_earth numeric,
    description text,
    age_in_millions_of_years integer,
    has_life boolean,
    is_spherical boolean,
    number_of_stars integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    diameter integer,
    distance_from_planet numeric,
    description text,
    is_spherical boolean,
    has_life boolean,
    planet_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    population integer,
    distance_from_star numeric,
    description text,
    has_life boolean,
    is_spherical boolean,
    star_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    age_in_millions_of_years integer,
    temperature integer,
    description text,
    is_spherical boolean,
    has_life boolean,
    galaxy_id integer NOT NULL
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_id_seq'::regclass);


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
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 70, 24.6, 'Most famous periodic comet', 15, true, true);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 44, 35.0, 'Bright comet in 1997', 40, false, true);
INSERT INTO public.comet VALUES (3, 'Encke', 70, 6.5, 'Short-period comet', 4, true, false);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 0, 'Our home galaxy', 13600, true, true, 1000000000);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 2537000, 'Nearest large galaxy', 10000, false, true, 1200000000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 3000000, 'Small spiral galaxy', 8000, false, true, 400000000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 23000000, 'Interacting galaxy', 9000, false, true, 500000000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 29000000, 'Bright nucleus galaxy', 11000, false, true, 800000000);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 53000000, 'Supergiant elliptical galaxy', 12000, false, true, 2000000000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 4540, 3474, 0.384, 'Earth''s moon', true, false, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 4500, 22, 0.009, 'Mars moon', true, false, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 4500, 12, 0.023, 'Mars moon', true, false, 2);
INSERT INTO public.moon VALUES (4, 'Europa', 4500, 3122, 0.671, 'Moon of Jupiter', true, false, 5);
INSERT INTO public.moon VALUES (5, 'Ganymede', 4500, 5268, 1.070, 'Largest moon in solar system', true, false, 5);
INSERT INTO public.moon VALUES (6, 'Callisto', 4500, 4821, 1.883, 'Moon of Jupiter', true, false, 5);
INSERT INTO public.moon VALUES (7, 'Io', 4500, 3643, 0.422, 'Volcanically active moon', true, false, 5);
INSERT INTO public.moon VALUES (8, 'Titan', 4500, 5150, 1.222, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (15, 'Rhea', 4500, 1528, 0.527, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (16, 'Iapetus', 4500, 1490, 3.561, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (17, 'Dione', 4500, 1123, 0.377, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (18, 'Tethys', 4500, 1062, 0.295, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (19, 'Mimas', 4500, 396, 0.186, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (20, 'Enceladus', 4500, 504, 0.238, 'Moon of Saturn', true, false, 6);
INSERT INTO public.moon VALUES (21, 'Miranda', 4500, 471, 0.130, 'Moon of Uranus', true, false, 7);
INSERT INTO public.moon VALUES (22, 'Ariel', 4500, 1158, 0.191, 'Moon of Uranus', true, false, 7);
INSERT INTO public.moon VALUES (23, 'Umbriel', 4500, 1169, 0.266, 'Moon of Uranus', true, false, 7);
INSERT INTO public.moon VALUES (24, 'Titania', 4500, 1578, 0.436, 'Moon of Uranus', true, false, 7);
INSERT INTO public.moon VALUES (25, 'Oberon', 4500, 1523, 0.583, 'Moon of Uranus', true, false, 7);
INSERT INTO public.moon VALUES (26, 'Charon', 4500, 1212, 0.197, 'Moon of Pluto', true, false, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 4540, 7800, 1, 'Blue planet', true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 4500, 0, 1, 'Red planet', false, true, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 4500, 0, 1, 'Hot planet', false, true, 1);
INSERT INTO public.planet VALUES (4, 'Proxima b', 4500, 0, 0.048, 'Exoplanet', false, true, 2);
INSERT INTO public.planet VALUES (5, 'Sirius B Planet', 1000, 0, 2, 'Fictional planet around Sirius', false, true, 3);
INSERT INTO public.planet VALUES (6, 'Alpha Centauri Bb', 2000, 0, 0.04, 'Exoplanet', false, true, 4);
INSERT INTO public.planet VALUES (7, 'Betelgeuse Planet 1', 5000, 0, 5, 'Fictional planet around Betelgeuse', false, true, 5);
INSERT INTO public.planet VALUES (8, 'Rigel Planet 1', 4000, 0, 3, 'Fictional planet around Rigel', false, true, 6);
INSERT INTO public.planet VALUES (9, 'Earth 2', 2000, 0, 1, 'Exoplanet', false, true, 1);
INSERT INTO public.planet VALUES (10, 'Mars 2', 2500, 0, 1, 'Exoplanet', false, true, 1);
INSERT INTO public.planet VALUES (11, 'Venus 2', 2300, 0, 1, 'Exoplanet', false, true, 1);
INSERT INTO public.planet VALUES (12, 'Proxima c', 3000, 0, 0.06, 'Exoplanet', false, true, 2);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 5778, 'Our star', true, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4500, 3042, 'Red dwarf nearest to Sun', true, false, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 242, 9940, 'Brightest star in night sky', true, false, 1);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 5000, 5790, 'Part of closest star system', true, false, 1);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 10000, 3500, 'Red supergiant in Orion', true, false, 2);
INSERT INTO public.star VALUES (6, 'Rigel', 8000, 12100, 'Blue supergiant in Orion', true, false, 2);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 26, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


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
-- Name: galaxy unique_galaxy_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_name UNIQUE (name);


--
-- Name: star fk_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon fk_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

