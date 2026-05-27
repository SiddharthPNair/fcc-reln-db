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
    name character varying(30) NOT NULL,
    sci_name text NOT NULL,
    weight numeric(4,1),
    has_stars boolean,
    has_planets boolean,
    planets_number integer,
    stars_number integer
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
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30) NOT NULL,
    sci_name text NOT NULL,
    planet_id integer,
    weight numeric(4,1),
    has_rocks boolean,
    has_life boolean,
    rocks_number integer,
    life_number integer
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
    name character varying(30) NOT NULL,
    sci_name text NOT NULL,
    star_id integer,
    weight numeric(4,1),
    has_moons boolean,
    has_life boolean,
    moons_number integer,
    life_number integer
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
-- Name: relation; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.relation (
    relation_id integer NOT NULL,
    name character varying(30),
    galaxy_id integer NOT NULL,
    star_id integer NOT NULL,
    relation_number integer NOT NULL
);


ALTER TABLE public.relation OWNER TO freecodecamp;

--
-- Name: relation_relation_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.relation_relation_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.relation_relation_id_seq OWNER TO freecodecamp;

--
-- Name: relation_relation_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.relation_relation_id_seq OWNED BY public.relation.relation_id;


--
-- Name: relation_relation_number_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.relation_relation_number_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.relation_relation_number_seq OWNER TO freecodecamp;

--
-- Name: relation_relation_number_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.relation_relation_number_seq OWNED BY public.relation.relation_number;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    sci_name text NOT NULL,
    galaxy_id integer,
    weight numeric(4,1),
    has_planets boolean,
    has_moons boolean,
    planets_number integer,
    moons_number integer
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
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: relation relation_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.relation ALTER COLUMN relation_id SET DEFAULT nextval('public.relation_relation_id_seq'::regclass);


--
-- Name: relation relation_number; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.relation ALTER COLUMN relation_number SET DEFAULT nextval('public.relation_relation_number_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (7, 'Milky Way', 'Akash Ganga', 999.9, true, true, 1124560, 5709);
INSERT INTO public.galaxy VALUES (8, 'Andromeda', 'Devayani', 959.9, true, true, 123450, 509);
INSERT INTO public.galaxy VALUES (9, 'Cigar 39', 'Cigar Akashganga', 559.9, true, false, NULL, 53);
INSERT INTO public.galaxy VALUES (10, 'Black Eye', 'Kaali Aankh', 349.3, false, false, NULL, NULL);
INSERT INTO public.galaxy VALUES (11, 'Random1', 'Alaknanda', 700.4, true, true, 1232456, 790);
INSERT INTO public.galaxy VALUES (12, 'Random2', 'Mandakini', 210.3, true, true, 32456, 90);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', 'chand', 3, 63.7, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (2, 'mars1', 'm1', 4, 60.7, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (3, 'mars2', 'm2', 4, 50.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (5, 'jupiter2', 'j2', 5, 200.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (4, 'jupiter1', 'j1', 5, 250.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (6, 'jupiter3', 'j3', 5, 220.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (7, 'saturn1', 's1', 6, 210.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (8, 'saturn2', 's2', 6, 190.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (9, 'saturn3', 's3', 6, 190.3, true, false, 500000, NULL);
INSERT INTO public.moon VALUES (10, 'uranus1', 'u1', 7, 150.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (11, 'uranus2', 'u2', 7, 150.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (12, 'neptune1', 'n1', 8, 150.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (13, 'neptune2', 'n2', 8, 150.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (14, 'pluto1', 'p1', 9, 150.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (15, 'pluto2', 'p2', 9, 150.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (16, 'pc1', 'pc1', 10, 120.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (17, 'pm1', 'pm1', 11, 120.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (18, 'tm1', 'tm1', 12, 120.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (19, 'atm1', 'atm1', 13, 120.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (20, 'apm1', 'apm1', 14, 120.3, false, false, NULL, NULL);
INSERT INTO public.moon VALUES (21, 'apm2', 'apm2', 14, 120.3, false, false, NULL, NULL);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 'Budh', 7, 85.3, false, false, NULL, NULL);
INSERT INTO public.planet VALUES (2, 'Venus', 'Shukra', 7, 115.3, false, false, NULL, NULL);
INSERT INTO public.planet VALUES (3, 'Earth', 'Prithvi', 7, 115.3, true, true, 1, 123456789);
INSERT INTO public.planet VALUES (4, 'Mars', 'Mangal', 7, 105.3, true, false, 2, NULL);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Brihaspati', 7, 995.3, true, false, 101, NULL);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Shani', 7, 695.3, true, false, 285, NULL);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Arun', 7, 495.3, true, false, 28, NULL);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Varun', 7, 555.3, true, false, 14, NULL);
INSERT INTO public.planet VALUES (9, 'Pluto', 'Yama', 7, 155.3, true, false, 5, NULL);
INSERT INTO public.planet VALUES (10, 'PC1', '1pc', 2, 343.7, true, false, 5, NULL);
INSERT INTO public.planet VALUES (11, 'pm1', '1pm', 3, 343.7, true, false, 5, NULL);
INSERT INTO public.planet VALUES (12, 'tm1', '1tm', 4, 343.7, true, false, 5, NULL);
INSERT INTO public.planet VALUES (13, 'atm1', '1atm', 5, 343.7, true, false, 5, NULL);
INSERT INTO public.planet VALUES (14, 'apm1', '1apm', 6, 343.7, true, false, 5, NULL);


--
-- Data for Name: relation; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.relation VALUES (1, 'belongs to', 7, 2, 1);
INSERT INTO public.relation VALUES (2, 'belongs to', 7, 7, 2);
INSERT INTO public.relation VALUES (3, 'belongs to', 8, 3, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (2, 'Proxima Centuri', 'Star_Cross_1', 7, 210.4, true, true, 90, 326);
INSERT INTO public.star VALUES (3, 'Proximity Mine', 'Star_Cross_2', 8, 303.3, true, true, 10, 32);
INSERT INTO public.star VALUES (4, 'Trip Mine', 'Star_Cross_3', 9, 303.3, false, false, NULL, NULL);
INSERT INTO public.star VALUES (5, 'Anti-Tank Mine', 'Star_Cross_4', 11, 500.5, true, true, 120, 1200);
INSERT INTO public.star VALUES (6, 'Anti-Personnel Mine', 'Star_Cross_5', 12, 100.5, true, true, 10, 100);
INSERT INTO public.star VALUES (7, 'Sun', 'Surya', 7, 723.2, true, true, 9, 444);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 12, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 14, true);


--
-- Name: relation_relation_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.relation_relation_id_seq', 3, true);


--
-- Name: relation_relation_number_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.relation_relation_number_seq', 3, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: galaxy galaxy_sci_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_sci_name_key UNIQUE (sci_name);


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
-- Name: moon moon_sci_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_sci_name_key UNIQUE (sci_name);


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
-- Name: planet planet_sci_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_sci_name_key UNIQUE (sci_name);


--
-- Name: relation relation_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.relation
    ADD CONSTRAINT relation_pkey PRIMARY KEY (relation_id);


--
-- Name: relation relation_relation_number_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.relation
    ADD CONSTRAINT relation_relation_number_key UNIQUE (relation_number);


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
-- Name: star star_sci_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_sci_name_key UNIQUE (sci_name);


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

