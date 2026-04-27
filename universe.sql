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
-- Name: asteroid; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.asteroid (
    asteroid_id integer NOT NULL,
    name character varying(30) NOT NULL,
    asteroid_type character varying(20),
    asteroid_orbit character varying(30),
    asteroid_temp character varying(15),
    star_id integer
);


ALTER TABLE public.asteroid OWNER TO freecodecamp;

--
-- Name: asteroids_asteroids_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.asteroids_asteroids_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.asteroids_asteroids_id_seq OWNER TO freecodecamp;

--
-- Name: asteroids_asteroids_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.asteroids_asteroids_id_seq OWNED BY public.asteroid.asteroid_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20),
    galaxy_type character varying(10),
    galaxy_size numeric NOT NULL,
    galaxy_life boolean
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
    moon_orbit character varying(20),
    moon_temp character varying(10),
    moon_description text,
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
    name character varying(10) NOT NULL,
    planet_type character varying(10),
    planet_radius integer,
    planet_temperature character varying(20),
    planet_moons integer,
    planet_description text,
    star_id integer,
    has_life boolean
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
    name character varying(30) NOT NULL,
    star_radius numeric,
    star_temperatur numeric,
    star_luminosity numeric,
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
-- Name: asteroid asteroid_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid ALTER COLUMN asteroid_id SET DEFAULT nextval('public.asteroids_asteroids_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: asteroid; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.asteroid VALUES (1, 'Ceres', 'Dwarf', '4.6 years', '-105 C', 1);
INSERT INTO public.asteroid VALUES (2, 'Vesta', 'Rocky', '3.63 years', '-190 C', 1);
INSERT INTO public.asteroid VALUES (3, 'Pallas', 'Carbonaceous', '4.62 years', '-160 C', 1);
INSERT INTO public.asteroid VALUES (4, 'Eros', 'stony', '1.76 years', '100 C', 1);
INSERT INTO public.asteroid VALUES (5, 'Bennu', 'Carbonaceous', '1.2 years', '-73 C', 1);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 'Spiral', 3167, true);
INSERT INTO public.galaxy VALUES (2, 'centaurus', 'starburst', 25.7, false);
INSERT INTO public.galaxy VALUES (3, 'aquarius dwarf', 'dwarf', 2.2, false);
INSERT INTO public.galaxy VALUES (4, 'black eye', 'spiral', 10.7, false);
INSERT INTO public.galaxy VALUES (5, 'draco dwarf', 'dwarf', 34.5, false);
INSERT INTO public.galaxy VALUES (6, 'Circinus', 'Seyfert', 6.9, false);
INSERT INTO public.galaxy VALUES (7, 'Milky Way', 'Spiral', 26.8, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', '27.3 days', '127 C', 'Only place human walked outside earth', 3);
INSERT INTO public.moon VALUES (4, 'phobos', '7.7 hours', '-40 C', 'Gradually spiralling towards mars', 4);
INSERT INTO public.moon VALUES (5, 'deimos', '30.3 hours', '-40 C', 'Smoother then phobos', 4);
INSERT INTO public.moon VALUES (6, 'Io', '1.77 days', '-130 C', 'Most volcanically active body in the solar system', 5);
INSERT INTO public.moon VALUES (7, 'Europa', '3.55 days', '-160 C', 'Strong candidate for extraterrestrial life', 5);
INSERT INTO public.moon VALUES (9, 'Callisto', '16.7 days', '-140 C', 'One of the oldest surfaces in the solar system', 5);
INSERT INTO public.moon VALUES (10, 'Titan', '15.9 days', '-179 C', 'Has lakes of liquid methane', 6);
INSERT INTO public.moon VALUES (11, 'Enceladus', '1.37 days', '-200 C', 'Shoots water vapor into space', 6);
INSERT INTO public.moon VALUES (12, 'Mimas', '0.94 days', '-200 C', 'Giant crater makes it look like death star', 6);
INSERT INTO public.moon VALUES (8, 'Ganymede', '7.15 days', '-160 C', 'Bigger than Mercury', 5);
INSERT INTO public.moon VALUES (13, 'Rhea', '4.52 days', '-174 C', 'May have a faint ring system', 6);
INSERT INTO public.moon VALUES (15, 'Titania', '8.7 days', '-203 C', 'Named after a shakespeare character', 7);
INSERT INTO public.moon VALUES (16, 'Oberon', '13.5 days', '-203 C', 'One of the darkest large moons', 7);
INSERT INTO public.moon VALUES (17, 'Umbriel', '4.14 days', '-200  C', 'Very low reflectivity', 7);
INSERT INTO public.moon VALUES (18, 'Triton', '5.88 days', '-235 C', 'orbits backward', 8);
INSERT INTO public.moon VALUES (19, 'Proteus', '1.12 days', '-220 C', 'Not spherical due to low gravity', 8);
INSERT INTO public.moon VALUES (20, 'Charon', '6.39 days', '-220 C', 'Forms a binary system with pluto', 9);
INSERT INTO public.moon VALUES (21, 'Nix', '24.9 days', '-220 C', 'Irregular shape', 9);
INSERT INTO public.moon VALUES (22, 'Hydra', '38.2 days', '-220 C', 'Spins chaotically', 9);
INSERT INTO public.moon VALUES (14, 'Lapetus', '79 days', '-143 C', 'One side dark one side bright', 6);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (3, 'Earth', 'Rocky', 6, '15 C', 1, 'the only planet that has known life in this system', 1, true);
INSERT INTO public.planet VALUES (1, 'Mercury', 'Rocky', 2, '430 C', 0, 'this planet is nearest to the sun', 1, false);
INSERT INTO public.planet VALUES (2, 'Venus', 'Rocky', 6, '465 C', 0, 'the hottest planet on the solar system', 1, false);
INSERT INTO public.planet VALUES (4, 'Mars', 'Rocky', 3, '60 C', 2, 'the red planet that humans want to go to', 1, false);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Gas Giant', 70, '145 C', 95, 'this planet has a lot of tornadoes', 1, false);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 58, '178 C', 140, 'this planet has a pretty big ring around it', 1, false);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 25, '224 C', 27, 'on here it rain diamonds', 1, false);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 25, '214 C', 14, 'the bluest planet on the solar system', 1, false);
INSERT INTO public.planet VALUES (9, 'Pluto', 'Dwarf', 1, '229 C', 5, 'pluto is the smallest planet here', 1, false);
INSERT INTO public.planet VALUES (10, 'Proxima b', 'Rocky', 1, '-90 C', 0, 'sits in the habitable zone too like earth', 3, false);
INSERT INTO public.planet VALUES (11, 'Proxima d', 'Rocky', 1, '-120 C', 0, 'one of the lightest exoplanets detected', 3, false);
INSERT INTO public.planet VALUES (12, 'Proxima c', 'super', 1, '-220 C', 0, 'It is a frozen world like neptune', 3, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1.00, 5778, 1.00, 7);
INSERT INTO public.star VALUES (2, 'Sirius A', 1.71, 9940, 25.4, 7);
INSERT INTO public.star VALUES (3, 'Proxima Centauri', 0.15, 3040, 0.0017, 7);
INSERT INTO public.star VALUES (4, 'Alpha Centauri A', 0.86, 5790, 1.52, 7);
INSERT INTO public.star VALUES (5, 'Alpha Centauri B', 0.86, 5260, 0.50, 7);
INSERT INTO public.star VALUES (6, 'Betelguese', 900, 3500, 100.000, 7);
INSERT INTO public.star VALUES (7, 'Rigel', 70, 12.000, 120.000, 7);
INSERT INTO public.star VALUES (8, 'Vega', 2.36, 9600, 40, 7);
INSERT INTO public.star VALUES (9, 'Polaris', 37, 6000, 2200, 7);
INSERT INTO public.star VALUES (10, 'Arcturus', 25, 4300, 170, 7);
INSERT INTO public.star VALUES (11, 'Antares', 700, 3500, 75.000, 7);
INSERT INTO public.star VALUES (12, 'Deneb', 200, 8500, 200.000, 7);


--
-- Name: asteroids_asteroids_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.asteroids_asteroids_id_seq', 5, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 7, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 22, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 12, true);


--
-- Name: asteroid asteroids_asteroid_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroids_asteroid_name_key UNIQUE (name);


--
-- Name: asteroid asteroids_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT asteroids_pkey PRIMARY KEY (asteroid_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: asteroid fk_asteroid_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.asteroid
    ADD CONSTRAINT fk_asteroid_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon fk_moon_planet; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT fk_moon_planet FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet fk_planet_star; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT fk_planet_star FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

