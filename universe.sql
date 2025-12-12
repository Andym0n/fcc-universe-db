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
-- Name: black_hole; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.black_hole (
    black_hole_id integer NOT NULL,
    name character varying(100) NOT NULL,
    mass_solar_masses numeric(15,2) NOT NULL,
    is_supermassive boolean NOT NULL,
    distance_light_years integer NOT NULL
);


ALTER TABLE public.black_hole OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.black_hole_black_hole_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.black_hole_black_hole_id_seq OWNER TO freecodecamp;

--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.black_hole_black_hole_id_seq OWNED BY public.black_hole.black_hole_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km numeric(15,2) NOT NULL,
    age_billions integer NOT NULL,
    is_spiral boolean NOT NULL,
    has_black_hole boolean,
    description text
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
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days numeric(8,2) NOT NULL,
    is_tidal_locked boolean NOT NULL,
    has_ice boolean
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
    star_id integer NOT NULL,
    diameter_km integer NOT NULL,
    orbital_period_days numeric(10,2) NOT NULL,
    has_atmosphere boolean NOT NULL,
    is_habitable boolean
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
    galaxy_id integer NOT NULL,
    mass_solar_masses numeric(8,3) NOT NULL,
    temperature_kelvin integer NOT NULL,
    is_main_sequence boolean NOT NULL,
    luminosity_class text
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
-- Name: black_hole black_hole_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole ALTER COLUMN black_hole_id SET DEFAULT nextval('public.black_hole_black_hole_id_seq'::regclass);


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
-- Data for Name: black_hole; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.black_hole VALUES (1, 'Sagittarius_A*', 4300000.00, true, 26000);
INSERT INTO public.black_hole VALUES (2, 'M87_black_hole', 65000000.00, true, 53000000);
INSERT INTO public.black_hole VALUES (3, 'Cygnus_X1', 150000.00, false, 6070);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Andromeda', 220000.00, 10, true, true, 'Galaxia espiral mas cercana');
INSERT INTO public.galaxy VALUES (2, 'Triangulum', 67000.00, 11, true, true, 'Tercera galaxia mas brillante');
INSERT INTO public.galaxy VALUES (3, 'Sombrero', 90000.00, 9, true, true, 'Galaxia espiral con anillo');
INSERT INTO public.galaxy VALUES (4, 'Cigarro', 50000.00, 12, false, true, 'Galaxia lenticular famosa');
INSERT INTO public.galaxy VALUES (5, 'Centaurus_A', 60000.00, 13, false, true, 'Galaxia elliptica con chorros');
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 150000.00, 8, true, false, 'Galaxia en colision');
INSERT INTO public.galaxy VALUES (7, 'Whirlpool', 100000.00, 9, true, true, 'Galaxia espiral interactiva');
INSERT INTO public.galaxy VALUES (8, 'Black_Eye', 70000.00, 10, true, true, 'Galaxia espiral con polvo');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'And_Ia_M1', 1, 2500, 3.20, true, true);
INSERT INTO public.moon VALUES (2, 'And_Ia_M2', 1, 1800, 5.10, true, true);
INSERT INTO public.moon VALUES (3, 'And_Ia_M3', 1, 1200, 7.80, false, false);
INSERT INTO public.moon VALUES (4, 'And_Ib_M1', 2, 2200, 4.50, true, true);
INSERT INTO public.moon VALUES (5, 'Rig_Alpha_M1', 3, 3100, 1.90, true, false);
INSERT INTO public.moon VALUES (6, 'Rig_Alpha_M2', 3, 2900, 2.80, true, false);
INSERT INTO public.moon VALUES (7, 'Tri_P1_M1', 5, 2100, 6.30, false, true);
INSERT INTO public.moon VALUES (8, 'Tri_P1_M2', 5, 1900, 9.20, false, true);
INSERT INTO public.moon VALUES (9, 'Tri_P2_M1', 6, 1600, 4.10, true, true);
INSERT INTO public.moon VALUES (10, 'Som_Q1_M1', 7, 2400, 3.90, true, true);
INSERT INTO public.moon VALUES (11, 'Som_Q1_M2', 7, 1700, 6.70, true, false);
INSERT INTO public.moon VALUES (12, 'Som_Q2_M1', 8, 2000, 2.40, true, true);
INSERT INTO public.moon VALUES (13, 'Cen_R1_M1', 9, 3500, 1.20, true, false);
INSERT INTO public.moon VALUES (14, 'Cen_R1_M2', 9, 2800, 2.10, true, false);
INSERT INTO public.moon VALUES (15, 'Cart_S1_M1', 11, 2300, 5.40, false, true);
INSERT INTO public.moon VALUES (16, 'Cart_S1_M2', 11, 1900, 8.30, false, true);
INSERT INTO public.moon VALUES (17, 'Cart_S2_M1', 12, 2100, 4.70, true, true);
INSERT INTO public.moon VALUES (18, 'Whirl_T1_M1', 13, 2600, 3.10, true, true);
INSERT INTO public.moon VALUES (19, 'Whirl_T1_M2', 13, 2200, 5.60, true, false);
INSERT INTO public.moon VALUES (20, 'Whirl_T2_M1', 14, 1800, 2.90, true, true);
INSERT INTO public.moon VALUES (21, 'Black_U1_M1', 15, 2700, 4.20, true, true);
INSERT INTO public.moon VALUES (22, 'Black_U1_M2', 15, 2400, 7.10, true, true);
INSERT INTO public.moon VALUES (23, 'Black_U2_M1', 16, 2000, 3.80, true, false);
INSERT INTO public.moon VALUES (24, 'Black_U2_M2', 16, 1600, 6.40, false, true);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'And_Ia', 1, 120000, 45.20, true, false);
INSERT INTO public.planet VALUES (2, 'And_Ib', 1, 80000, 28.90, true, false);
INSERT INTO public.planet VALUES (3, 'Rig_Alpha', 2, 95000, 12.30, false, false);
INSERT INTO public.planet VALUES (4, 'Rig_Beta', 2, 65000, 8.70, false, false);
INSERT INTO public.planet VALUES (5, 'Tri_P1', 3, 45000, 67.40, true, true);
INSERT INTO public.planet VALUES (6, 'Tri_P2', 3, 32000, 89.10, true, false);
INSERT INTO public.planet VALUES (7, 'Som_Q1', 4, 78000, 34.50, true, false);
INSERT INTO public.planet VALUES (8, 'Som_Q2', 4, 56000, 22.80, true, false);
INSERT INTO public.planet VALUES (9, 'Cen_R1', 5, 110000, 156.00, false, false);
INSERT INTO public.planet VALUES (10, 'Cen_R2', 5, 89000, 112.30, false, false);
INSERT INTO public.planet VALUES (11, 'Cart_S1', 6, 34000, 45.60, true, true);
INSERT INTO public.planet VALUES (12, 'Cart_S2', 6, 28000, 33.20, true, true);
INSERT INTO public.planet VALUES (13, 'Whirl_T1', 7, 67000, 29.80, true, false);
INSERT INTO public.planet VALUES (14, 'Whirl_T2', 7, 49000, 18.40, true, false);
INSERT INTO public.planet VALUES (15, 'Black_U1', 8, 72000, 41.20, true, false);
INSERT INTO public.planet VALUES (16, 'Black_U2', 8, 51000, 27.90, true, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Betelgeuse', 1, 20.000, 3600, false, 'Supergigante roja');
INSERT INTO public.star VALUES (2, 'Rigel', 1, 18.000, 12100, false, 'Supergigante azul');
INSERT INTO public.star VALUES (3, 'M33_V038', 2, 15.500, 25000, true, 'Gigante azul');
INSERT INTO public.star VALUES (4, 'NGC4594_A', 3, 12.000, 18000, true, 'Secuencia principal');
INSERT INTO public.star VALUES (5, 'CenA_V1', 5, 25.000, 30000, false, 'Hipergigante');
INSERT INTO public.star VALUES (6, 'Cartwheel_B1', 6, 8.200, 7500, true, 'Enana amarilla');
INSERT INTO public.star VALUES (7, 'M51_B2', 7, 10.500, 9500, true, 'Gigante blanca');
INSERT INTO public.star VALUES (8, 'NGC4826_C', 8, 14.000, 22000, true, 'Secuencia principal');


--
-- Name: black_hole_black_hole_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.black_hole_black_hole_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 8, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 16, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: black_hole black_hole_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_name_key UNIQUE (name);


--
-- Name: black_hole black_hole_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.black_hole
    ADD CONSTRAINT black_hole_pkey PRIMARY KEY (black_hole_id);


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

