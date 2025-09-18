--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- Name: adp_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.adp_data (
    player_name text NOT NULL,
    "position" text,
    team text,
    adp real
);


ALTER TABLE public.adp_data OWNER TO postgres;

--
-- Name: draft_picks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.draft_picks (
    id integer NOT NULL,
    player_id integer,
    pick_number integer,
    round integer,
    drafter text
);


ALTER TABLE public.draft_picks OWNER TO postgres;

--
-- Name: draft_picks_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.draft_picks_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.draft_picks_id_seq OWNER TO postgres;

--
-- Name: draft_picks_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.draft_picks_id_seq OWNED BY public.draft_picks.id;


--
-- Name: players; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.players (
    id integer NOT NULL,
    name text NOT NULL,
    "position" text NOT NULL,
    team text NOT NULL,
    projected_points numeric,
    sos_score numeric,
    snap_share numeric,
    injury_risk numeric,
    consistency_score numeric
);


ALTER TABLE public.players OWNER TO postgres;

--
-- Name: players_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.players_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.players_id_seq OWNER TO postgres;

--
-- Name: players_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.players_id_seq OWNED BY public.players.id;


--
-- Name: draft_picks id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.draft_picks ALTER COLUMN id SET DEFAULT nextval('public.draft_picks_id_seq'::regclass);


--
-- Name: players id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.players ALTER COLUMN id SET DEFAULT nextval('public.players_id_seq'::regclass);


--
-- Data for Name: adp_data; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.adp_data (player_name, "position", team, adp) FROM stdin;
Ja'Marr Chase	\N	\N	1.02
Bijan Robinson	\N	\N	1.02
Saquon Barkley	\N	\N	1.02
Jahmyr Gibbs	\N	\N	1.04
Justin Jefferson	\N	\N	1.05
CeeDee Lamb	\N	\N	1.06
De'Von Achane	\N	\N	1.08
Puka Nacua	\N	\N	1.08
Malik Nabers	\N	\N	1.09
Christian McCaffrey	\N	\N	1.09
Derrick Henry	\N	\N	1.09
Ashton Jeanty	\N	\N	2.01
Nico Collins	\N	\N	2.02
Amon-Ra St. Brown	\N	\N	2.04
Josh Jacobs	\N	\N	2.05
Brian Thomas Jr.	\N	\N	2.05
Bucky Irving	\N	\N	2.07
Jonathan Taylor	\N	\N	2.08
Lamar Jackson	\N	\N	2.08
Kyren Williams	\N	\N	2.09
A.J. Brown	\N	\N	2.1
Drake London	\N	\N	2.1
Ladd McConkey	\N	\N	3.03
Tee Higgins	\N	\N	3.03
Josh Allen	\N	\N	3.04
Alvin Kamara	\N	\N	3.04
Chase Brown	\N	\N	3.06
Davante Adams	\N	\N	3.06
Joe Burrow	\N	\N	3.07
James Cook	\N	\N	3.08
Brock Bowers	\N	\N	3.08
Tyreek Hill	\N	\N	3.1
Breece Hall	\N	\N	4.01
Jayden Daniels	\N	\N	4.02
Trey McBride	\N	\N	4.02
Rashee Rice	\N	\N	4.04
James Conner	\N	\N	4.07
Chuba Hubbard	\N	\N	4.07
Terry McLaurin	\N	\N	4.08
Kenneth Walker III	\N	\N	4.09
Mike Evans	\N	\N	4.1
Tom Kennedy	\N	\N	4.1
Joe Mixon	\N	\N	5.01
Jalen Hurts	\N	\N	5.01
Jaxon Smith-Njigba	\N	\N	5.01
Marvin Harrison Jr.	\N	\N	5.04
George Kittle	\N	\N	5.04
DJ Moore	\N	\N	5.06
Garrett Wilson	\N	\N	5.06
DK Metcalf	\N	\N	5.07
Baker Mayfield	\N	\N	5.08
Aaron Jones	\N	\N	5.1
Omarion Hampton	\N	\N	6.01
Patrick Mahomes	\N	\N	6.02
Xavier Worthy	\N	\N	6.02
DeVonta Smith	\N	\N	6.02
Courtland Sutton	\N	\N	6.04
D'Andre Swift	\N	\N	6.05
David Montgomery	\N	\N	6.05
Chris Godwin	\N	\N	6.08
Zay Flowers	\N	\N	6.09
Tony Pollard	\N	\N	6.1
RJ Harvey	\N	\N	7.04
Travis Kelce	\N	\N	7.04
Jerry Jeudy	\N	\N	7.04
George Pickens	\N	\N	7.04
TreVeyon Henderson	\N	\N	7.05
Sam LaPorta	\N	\N	7.05
Jakobi Meyers	\N	\N	7.07
Quinshon Judkins	\N	\N	7.07
Calvin Ridley	\N	\N	7.08
Jordan Addison	\N	\N	8.01
Jaylen Waddle	\N	\N	8.01
Bo Nix	\N	\N	8.02
Travis Hunter	\N	\N	8.03
Jameson Williams	\N	\N	8.04
David Njoku	\N	\N	8.04
Jauan Jennings	\N	\N	8.04
Jaylen Warren	\N	\N	8.05
Kaleb Johnson	\N	\N	8.05
Tetairoa McMillan	\N	\N	8.05
T.J. Hockenson	\N	\N	8.05
Brian Robinson Jr.	\N	\N	8.07
Brock Purdy	\N	\N	8.08
Isiah Pacheco	\N	\N	8.08
Deebo Samuel Sr.	\N	\N	8.1
Khalil Shakir	\N	\N	8.1
Mark Andrews	\N	\N	9.04
Dak Prescott	\N	\N	9.04
Rome Odunze	\N	\N	9.05
David Martin-Robinson	\N	\N	9.05
Kyler Murray	\N	\N	9.05
Tyrone Tracy Jr.	\N	\N	9.05
Chris Olave	\N	\N	9.07
Jared Goff	\N	\N	9.07
Jayden Reed	\N	\N	10.03
Cooper Kupp	\N	\N	10.03
Dallas Defense	\N	\N	10.05
Javonte Williams	\N	\N	10.05
Travis Etienne Jr.	\N	\N	10.05
Atlanta Defense	\N	\N	10.06
Cam Akers	\N	\N	10.06
Evan Engram	\N	\N	10.07
Darnell Mooney	\N	\N	10.07
Nate Adkins	\N	\N	10.08
Stefon Diggs	\N	\N	10.09
Michael Pittman Jr.	\N	\N	10.1
Caleb Williams	\N	\N	11.01
J.J. McCarthy	\N	\N	11.02
Josh Downs	\N	\N	11.02
Philadelphia Defense	\N	\N	11.06
Cam Skattebo	\N	\N	11.06
Ricky Pearsall	\N	\N	11.06
NY Giants Defense	\N	\N	11.06
Matthew Golden	\N	\N	11.06
Jordan Love	\N	\N	11.06
Theo Johnson	\N	\N	11.08
Austin Ekeler	\N	\N	11.09
Justin Herbert	\N	\N	11.1
Rashid Shaheed	\N	\N	11.1
Denver Defense	\N	\N	11.1
Terrance Ferguson	\N	\N	11.1
Najee Harris	\N	\N	12.02
Keon Coleman	\N	\N	12.02
Justin Fields	\N	\N	12.02
Rhamondre Stevenson	\N	\N	12.03
Jake Ferguson	\N	\N	12.04
Pittsburgh Defense	\N	\N	12.07
C.J. Stroud	\N	\N	12.09
Zach Charbonnet	\N	\N	12.09
Tahj Brooks	\N	\N	12.1
Tucker Kraft	\N	\N	12.1
Baltimore Defense	\N	\N	13.01
Michael Carter	\N	\N	13.01
Tyjae Spears	\N	\N	13.01
Trevor Lawrence	\N	\N	13.01
Dallas Goedert	\N	\N	13.01
Israel Abanikanda	\N	\N	13.03
Christian Watson	\N	\N	13.03
James Proche II	\N	\N	13.03
Adam Thielen	\N	\N	13.03
Drake Maye	\N	\N	13.03
Brashard Smith	\N	\N	13.04
J.K. Dobbins	\N	\N	13.06
Wan'Dale Robinson	\N	\N	13.07
Elijah Arroyo	\N	\N	13.07
Christian Kirk	\N	\N	13.07
Jordan Mason	\N	\N	13.08
Brandon Aiyuk	\N	\N	13.09
Buffalo Defense	\N	\N	13.09
Rashod Bateman	\N	\N	13.1
Rachaad White	\N	\N	14.01
Dalton Kincaid	\N	\N	14.01
Tua Tagovailoa	\N	\N	14.01
Marvin Mims Jr.	\N	\N	14.01
Jordan James	\N	\N	14.02
Emeka Egbuka	\N	\N	14.04
Brandon Aubrey	\N	\N	14.04
Joe Flacco	\N	\N	14.04
Cedric Tillman	\N	\N	14.05
Jonnu Smith	\N	\N	14.05
Tyler Warren	\N	\N	14.06
Houston Defense	\N	\N	14.06
Trevor Etienne	\N	\N	14.07
Jaydon Blue	\N	\N	14.07
Marquise Brown	\N	\N	14.07
Mason Taylor	\N	\N	14.08
Matthew Stafford	\N	\N	14.08
Pat Freiermuth	\N	\N	14.08
Zach Ertz	\N	\N	14.1
Younghoe Koo	\N	\N	15.01
Jack Bech	\N	\N	15.02
Detroit Defense	\N	\N	15.02
Jerome Ford	\N	\N	15.03
Romeo Doubs	\N	\N	15.03
Matt Gay	\N	\N	15.03
Will Shipley	\N	\N	15.04
Isaac Guerendo	\N	\N	15.04
Cameron Dicker	\N	\N	15.05
Harold Fannin Jr.	\N	\N	15.05
Chicago Defense	\N	\N	15.06
Tank Bigsby	\N	\N	15.07
Bhayshul Tuten	\N	\N	15.07
LA Rams Defense	\N	\N	15.07
Geno Smith	\N	\N	15.07
Brandon McManus	\N	\N	15.07
Raheem Mostert	\N	\N	15.08
Carson Steele	\N	\N	15.08
Mack Hollins	\N	\N	15.08
Tre Harris	\N	\N	15.08
Bryce Young	\N	\N	15.1
Jayden Higgins	\N	\N	15.1
Hunter Henry	\N	\N	16.01
Jaxson Dart	\N	\N	16.01
Mike Gesicki	\N	\N	16.02
Anthony Richardson Sr.	\N	\N	16.02
Jake Bates	\N	\N	16.02
Ray Davis	\N	\N	16.02
Ka'imi Fairbairn	\N	\N	16.02
Roschon Johnson	\N	\N	16.02
Indianapolis Defense	\N	\N	16.03
Dalton Schultz	\N	\N	16.03
Rico Dowdle	\N	\N	16.03
Colston Loveland	\N	\N	16.03
Seattle Defense	\N	\N	16.04
San Francisco Defense	\N	\N	16.04
Tyler Allgeier	\N	\N	16.05
Green Bay Defense	\N	\N	16.05
Marquez Valdes-Scantling	\N	\N	16.05
Michael Penix Jr.	\N	\N	16.05
Harrison Butker	\N	\N	16.06
Will Reichard	\N	\N	16.06
NY Jets Defense	\N	\N	16.06
Quentin Johnston	\N	\N	16.06
Justice Hill	\N	\N	16.06
Isaiah Likely	\N	\N	16.06
Shedeur Sanders	\N	\N	16.06
Kyle Williams	\N	\N	16.06
Jake Elliott	\N	\N	16.07
Sam Darnold	\N	\N	16.07
Trey Benson	\N	\N	16.07
Cade Otton	\N	\N	16.07
Tampa Bay Defense	\N	\N	16.07
Cam Ward	\N	\N	16.07
Minnesota Defense	\N	\N	16.08
DeMario Douglas	\N	\N	16.08
Braelon Allen	\N	\N	16.08
Dylan Sampson	\N	\N	16.09
Nick Chubb	\N	\N	16.09
Cairo Santos	\N	\N	16.09
Tyler Shough	\N	\N	16.09
Brenton Strange	\N	\N	16.09
Xavier Legette	\N	\N	16.1
Blake Corum	\N	\N	17.01
Luther Burden III	\N	\N	17.01
Chris Boswell	\N	\N	17.01
Washington Defense	\N	\N	17.01
DJ Giddens	\N	\N	17.02
Dont'e Thornton Jr.	\N	\N	17.02
Arizona Defense	\N	\N	17.02
Kansas City Defense	\N	\N	17.02
Kareem Hunt	\N	\N	17.02
Darren Waller	\N	\N	17.02
Daniel Carlson	\N	\N	17.03
LA Chargers Defense	\N	\N	17.03
Andy Borregales	\N	\N	17.04
Cam Little	\N	\N	17.04
Kyle Pitts	\N	\N	17.04
Chase McLaughlin	\N	\N	17.04
Joshua Palmer	\N	\N	17.05
Pat Bryant	\N	\N	17.05
Daniel Jones	\N	\N	17.05
Blake Grupe	\N	\N	17.06
Jason Sanders	\N	\N	17.06
Jaylen Wright	\N	\N	17.06
Michael Wilson	\N	\N	17.07
Kendre Miller	\N	\N	17.07
DeAndre Hopkins	\N	\N	17.07
Jacksonville Defense	\N	\N	17.07
Chad Ryland	\N	\N	17.07
Cleveland Defense	\N	\N	17.07
MarShawn Lloyd	\N	\N	17.07
Tyler Bass	\N	\N	17.08
Tyler Loop	\N	\N	17.08
New England Defense	\N	\N	17.08
Joshua Karty	\N	\N	17.08
New Orleans Defense	\N	\N	17.08
Khalil Herbert	\N	\N	17.09
Calvin Austin III	\N	\N	17.09
Aaron Rodgers	\N	\N	17.09
Evan McPherson	\N	\N	17.09
Wil Lutz	\N	\N	17.1
Jake Moody	\N	\N	17.1
Tank Dell	\N	\N	18.02
Zack Moss	\N	\N	18.02
Ollie Gordon II	\N	\N	18.03
Russell Wilson	\N	\N	18.03
Cincinnati Defense	\N	\N	18.04
Tutu Atwell	\N	\N	18.05
Andrei Iosivas	\N	\N	18.05
Alec Pierce	\N	\N	18.06
Keaton Mitchell	\N	\N	18.06
Tyler Lockett	\N	\N	18.06
Miami Defense	\N	\N	18.06
Jalen McMillan	\N	\N	18.07
Jordan Whittington	\N	\N	18.09
Chig Okonkwo	\N	\N	18.1
Mike Williams	\N	\N	18.1
Dyami Brown	\N	\N	19.01
Marcus Yarns	\N	\N	19.01
JuJu Smith-Schuster	\N	\N	19.06
Diontae Johnson	\N	\N	19.06
Dontayvion Wicks	\N	\N	19.1
Noah Brown	\N	\N	19.1
Ray-Ray McCloud III	\N	\N	20.01
Darius Slayton	\N	\N	20.01
Jarquez Hunter	\N	\N	21.1
\.


--
-- Data for Name: draft_picks; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.draft_picks (id, player_id, pick_number, round, drafter) FROM stdin;
\.


--
-- Data for Name: players; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.players (id, name, "position", team, projected_points, sos_score, snap_share, injury_risk, consistency_score) FROM stdin;
1	Drake Maye	QB	NE	265	0.98	0.3	0.4	0.5
2	Treyvon Henderson	RB	NE	160	0.6	0.4	0.3	0.4
3	Stefon Diggs	WR	NE	180	0.9	0.3	0.4	0.6
4	Antonio Gibson	RB	NE	80	0.5	0.4	0.2	0.5
5	Rhamondre Stevenson	RB	NE	180	0.65	0.4	0.3	0.5
6	Hunter Henry	TE	NE	140	0.7	0.2	0.3	0.6
7	DeMario Douglas	WR	NE	100	0.4	0.2	0.2	0.5
8	Kyle Williams	WR	NE	90	0.45	0.3	0.3	0.4
9	Austin Hooper	TE	NE	120	0.6	0.3	0.3	0.5
10	Kayshon Boutte	WR	NE	110	0.5	0.3	0.3	0.4
11	Josh Allen	QB	BUF	425	0.98	0.2	0.6	0.7
12	Keon Coleman	WR	BUF	140	0.6	0.3	0.4	0.4
13	Dawson Knox	TE	BUF	85	0.6	0.3	0.5	0.3
14	Dalton Kincaid	TE	BUF	120	0.7	0.3	0.5	0.5
15	James Cook	RB	BUF	160	0.6	0.3	0.5	0.5
16	Ray Davis	RB	BUF	70	0.3	0.4	0.4	0.3
17	Khalil Shakir	WR	BUF	130	0.65	0.3	0.5	0.5
18	Curtis Samuel	WR	BUF	110	0.55	0.3	0.5	0.4
19	Elijah Moore	WR	BUF	115	0.55	0.3	0.5	0.4
20	Joshua Palmer	WR	BUF	105	0.5	0.3	0.5	0.4
21	Justin Fields	QB	NYJ	320	0.95	0.35	0.5	0.6
22	Breece Hall	RB	NYJ	255	0.7	0.3	0.5	0.7
23	Garrett Wilson	WR	NYJ	220	0.95	0.2	0.5	0.7
24	Allen Lazard	WR	NYJ	120	0.6	0.3	0.5	0.5
25	Malachi Corley	WR	NYJ	110	0.55	0.3	0.4	0.5
26	Tyler Johnson	WR	NYJ	105	0.5	0.3	0.4	0.5
27	Xavier Gipson	WR	NYJ	95	0.45	0.3	0.4	0.4
28	Jeremy Ruckert	TE	NYJ	85	0.6	0.3	0.5	0.4
29	Mason Taylor	TE	NYJ	100	0.65	0.35	0.5	0.5
30	Isaiah Davis	RB	NYJ	95	0.4	0.35	0.4	0.4
31	Tua Tagovailoa	QB	MIA	330	0.95	0.35	0.5	0.6
32	Tyreek Hill	WR	MIA	250	0.95	0.2	0.5	0.8
33	Jaylen Waddle	WR	MIA	200	0.9	0.3	0.5	0.6
34	De'Von Achane	RB	MIA	220	0.7	0.25	0.5	0.7
35	Raheem Mostert	RB	MIA	120	0.4	0.3	0.5	0.5
36	Jaylen Wright	RB	MIA	100	0.35	0.35	0.4	0.5
37	Tyreek Westbrook-Ikhine	WR	MIA	110	0.5	0.3	0.5	0.5
38	Malik Washington	WR	MIA	105	0.45	0.3	0.4	0.5
39	Darren Waller	TE	MIA	130	0.75	0.3	0.5	0.6
40	Julian Hill	TE	MIA	80	0.6	0.3	0.4	0.4
41	Patrick Mahomes	QB	KC	400	0.98	0.3	0.5	0.8
42	Isiah Pacheco	RB	KC	180	0.65	0.35	0.5	0.6
43	Rashee Rice	WR	KC	165	0.85	0.25	0.5	0.6
44	Xavier Worthy	WR	KC	140	0.6	0.3	0.5	0.4
45	Kareem Hunt	RB	KC	120	0.45	0.3	0.5	0.5
46	Hollywood Brown	WR	KC	110	0.55	0.3	0.5	0.5
47	Travis Kelce	TE	KC	150	0.9	0.35	0.5	0.7
48	Noah Gray	TE	KC	90	0.6	0.3	0.5	0.5
49	Elijah Mitchell	RB	KC	80	0.4	0.3	0.5	0.4
50	Jake Briningstool	TE	KC	60	0.3	0.4	0.4	0.3
51	Geno Smith	QB	LV	300	0.95	0.35	0.45	0.6
52	Ashton Jeanty	RB	LV	220	0.65	0.3	0.5	0.7
53	Brock Bowers	TE	LV	150	0.9	0.35	0.5	0.7
54	Tre Tucker	WR	LV	140	0.85	0.3	0.45	0.6
55	Jack Bech	WR	LV	130	0.75	0.3	0.45	0.5
56	Jakobi Meyers	WR	LV	110	0.65	0.3	0.45	0.6
57	Dawson Knox	TE	LV	85	0.55	0.3	0.45	0.5
58	Michael Mayer	TE	LV	100	0.6	0.3	0.5	0.5
59	Raheem Mostert	RB	LV	90	0.4	0.3	0.45	0.5
60	Donte Thornton Jr.	WR	LV	95	0.55	0.35	0.45	0.5
61	Bo Nix	QB	DEN	280	0.95	0.35	0.45	0.6
62	J.K. Dobbins	RB	DEN	180	0.6	0.3	0.5	0.6
63	RJ Harvey	RB	DEN	140	0.55	0.35	0.4	0.5
64	Courtland Sutton	WR	DEN	170	0.85	0.3	0.5	0.6
65	Marvin Mims Jr.	WR	DEN	110	0.55	0.3	0.4	0.5
66	Troy Franklin	WR	DEN	105	0.5	0.3	0.4	0.5
67	Evan Engram	TE	DEN	125	0.7	0.3	0.5	0.6
68	Adam Trautman	TE	DEN	85	0.6	0.3	0.5	0.5
69	Audric Estimé	RB	DEN	90	0.4	0.35	0.4	0.5
70	Pat Bryant	WR	DEN	95	0.45	0.3	0.4	0.5
71	Justin Herbert	QB	LAC	360	0.98	0.3	0.5	0.7
72	Omarion Hampton	RB	LAC	200	0.65	0.3	0.5	0.6
73	Najee Harris	RB	LAC	150	0.6	0.35	0.5	0.6
74	Ladd McConkey	WR	LAC	230	0.95	0.25	0.5	0.8
75	Quentin Johnston	WR	LAC	180	0.85	0.3	0.5	0.7
76	Tre Harris	WR	LAC	120	0.6	0.3	0.4	0.5
77	Mike Williams	WR	LAC	130	0.55	0.35	0.5	0.6
78	Keenan Allen	WR	LAC	170	0.9	0.3	0.5	0.7
79	Oronde Gadsden II	TE	LAC	100	0.6	0.3	0.5	0.5
80	Will Dissly	TE	LAC	90	0.55	0.3	0.5	0.5
81	Anthony Richardson	QB	IND	310	0.85	0.4	0.45	0.5
82	Jonathan Taylor	RB	IND	200	0.65	0.35	0.5	0.6
83	Josh Downs	WR	IND	180	0.8	0.3	0.45	0.7
84	Michael Pittman Jr.	WR	IND	170	0.75	0.3	0.45	0.6
85	Alec Pierce	WR	IND	150	0.6	0.3	0.45	0.5
86	Tyler Warren	TE	IND	120	0.7	0.35	0.45	0.6
87	Colston Loveland	TE	IND	100	0.6	0.35	0.45	0.5
88	DJ Giddens	RB	IND	90	0.4	0.35	0.4	0.5
89	Trevor Lawrence	QB	JAX	330	0.95	0.3	0.5	0.6
90	Travis Etienne Jr.	RB	JAX	200	0.6	0.35	0.5	0.6
91	Tank Bigsby	RB	JAX	130	0.5	0.35	0.5	0.5
92	Brian Thomas Jr.	WR	JAX	240	0.9	0.2	0.5	0.8
93	Travis Hunter	WR	JAX	180	0.7	0.3	0.5	0.7
94	Dyami Brown	WR	JAX	140	0.65	0.3	0.5	0.6
95	Parker Washington	WR	JAX	110	0.55	0.3	0.4	0.5
96	Brenton Strange	TE	JAX	120	0.65	0.3	0.5	0.5
97	Johnny Mundt	TE	JAX	80	0.55	0.3	0.5	0.5
98	Hunter Long	TE	JAX	70	0.5	0.3	0.5	0.4
99	Cam Ward	QB	TEN	300	0.95	0.4	0.45	0.5
100	Tony Pollard	RB	TEN	180	0.65	0.3	0.5	0.6
101	Tyjae Spears	RB	TEN	160	0.55	0.4	0.45	0.5
102	Calvin Ridley	WR	TEN	200	0.9	0.3	0.5	0.7
103	Tyler Lockett	WR	TEN	140	0.85	0.3	0.5	0.6
104	Elic Ayomanor	WR	TEN	110	0.55	0.35	0.45	0.5
105	Xavier Restrepo	WR	TEN	100	0.5	0.35	0.45	0.5
106	Chigoziem Okonkwo	TE	TEN	110	0.65	0.3	0.5	0.5
107	Gunnar Helm	TE	TEN	80	0.6	0.3	0.45	0.4
108	Treylon Burks	WR	TEN	90	0.45	0.35	0.45	0.4
109	C.J. Stroud	QB	HOU	350	0.98	0.3	0.5	0.7
110	Joe Mixon	RB	HOU	180	0.65	0.35	0.5	0.6
111	Nick Chubb	RB	HOU	170	0.6	0.3	0.5	0.6
112	Nico Collins	WR	HOU	200	0.9	0.25	0.5	0.7
113	Christian Kirk	WR	HOU	150	0.6	0.3	0.5	0.6
114	Jayden Higgins	WR	HOU	140	0.55	0.35	0.5	0.5
115	Jaylin Noel	WR	HOU	120	0.5	0.35	0.5	0.5
116	Dameon Pierce	RB	HOU	100	0.4	0.35	0.5	0.5
117	Dalton Schultz	TE	HOU	110	0.6	0.3	0.5	0.5
118	Luke Lachey	TE	HOU	90	0.5	0.35	0.5	0.4
119	Joe Burrow	QB	CIN	390	0.98	0.3	0.5	0.8
120	Ja'Marr Chase	WR	CIN	230	0.95	0.25	0.5	0.8
121	Tee Higgins	WR	CIN	190	0.9	0.3	0.5	0.7
122	Chase Brown	RB	CIN	180	0.65	0.3	0.5	0.6
123	Zack Moss	RB	CIN	120	0.4	0.35	0.5	0.5
124	Andrei Iosivas	WR	CIN	130	0.6	0.3	0.5	0.5
125	Jermaine Burton	WR	CIN	100	0.45	0.35	0.4	0.4
126	Mike Gesicki	TE	CIN	110	0.7	0.3	0.5	0.6
127	Tahj Brooks	RB	CIN	80	0.3	0.4	0.4	0.4
128	Charlie Jones	WR	CIN	90	0.3	0.4	0.4	0.4
129	Joe Flacco	QB	CLE	280	0.95	0.35	0.45	0.6
130	Shedeur Sanders	QB	CLE	250	0.5	0.4	0.45	0.5
131	Quinshon Judkins	RB	CLE	150	0.45	0.4	0.45	0.5
132	Jerome Ford	RB	CLE	120	0.4	0.35	0.45	0.5
133	Jerry Jeudy	WR	CLE	180	0.85	0.3	0.5	0.7
134	Cedric Tillman	WR	CLE	140	0.6	0.3	0.4	0.5
135	Diontae Johnson	WR	CLE	130	0.55	0.35	0.5	0.6
136	David Njoku	TE	CLE	120	0.7	0.3	0.5	0.7
137	Harold Fannin Jr.	TE	CLE	80	0.6	0.4	0.45	0.5
138	Dylan Sampson	RB	CLE	70	0.3	0.4	0.4	0.4
139	Lamar Jackson	QB	BAL	380	0.95	0.3	0.5	0.8
140	Derrick Henry	RB	BAL	220	0.7	0.35	0.5	0.7
141	Justice Hill	RB	BAL	140	0.5	0.4	0.45	0.6
142	DeAndre Hopkins	WR	BAL	160	0.85	0.35	0.5	0.7
143	Zay Flowers	WR	BAL	150	0.8	0.3	0.5	0.6
144	Mark Andrews	TE	BAL	180	0.9	0.35	0.5	0.8
145	Aaron Rodgers	QB	PIT	290	0.95	0.4	0.45	0.6
146	Jaylen Warren	RB	PIT	160	0.6	0.35	0.5	0.6
147	Kaleb Johnson	RB	PIT	90	0.45	0.4	0.45	0.5
148	DK Metcalf	WR	PIT	200	0.85	0.35	0.5	0.7
149	Robert Woods	WR	PIT	120	0.65	0.3	0.45	0.6
150	Pat Freiermuth	TE	PIT	110	0.7	0.3	0.5	0.6
151	Jalen Hurts	QB	PHI	380	0.95	0.3	0.5	0.7
152	Saquon Barkley	RB	PHI	220	0.7	0.35	0.5	0.7
153	A.J. Brown	WR	PHI	240	0.95	0.25	0.5	0.8
154	DeVonta Smith	WR	PHI	200	0.85	0.3	0.5	0.7
155	Jahan Dotson	WR	PHI	130	0.75	0.3	0.5	0.6
156	Johnny Wilson	WR	PHI	110	0.6	0.3	0.4	0.5
157	Will Shipley	RB	PHI	140	0.5	0.35	0.5	0.6
158	A.J. Dillon	RB	PHI	100	0.4	0.35	0.5	0.5
159	Dallas Goedert	TE	PHI	140	0.7	0.3	0.5	0.6
160	Grant Calcaterra	TE	PHI	90	0.6	0.3	0.45	0.5
161	Dak Prescott	QB	DAL	340	0.98	0.3	0.5	0.7
162	CeeDee Lamb	WR	DAL	230	0.95	0.25	0.5	0.8
163	Javonte Williams	RB	DAL	200	0.65	0.35	0.5	0.6
164	George Pickens	WR	DAL	180	0.85	0.3	0.5	0.7
165	Jalen Tolbert	WR	DAL	120	0.7	0.3	0.5	0.6
166	Miles Sanders	RB	DAL	140	0.45	0.35	0.5	0.5
167	Jaydon Blue	RB	DAL	110	0.4	0.4	0.45	0.5
168	Jake Ferguson	TE	DAL	110	0.6	0.3	0.5	0.6
169	Luke Schoonmaker	TE	DAL	90	0.55	0.3	0.45	0.5
170	KaVontae Turpin	WR	DAL	80	0.5	0.3	0.4	0.4
171	Jayden Daniels	QB	WAS	300	0.95	0.4	0.45	0.6
172	Terry McLaurin	WR	WAS	180	0.85	0.3	0.5	0.7
173	Deebo Samuel	WR	WAS	160	0.8	0.35	0.5	0.6
174	Brian Robinson Jr.	RB	WAS	150	0.6	0.35	0.5	0.6
175	Chris Rodriguez Jr.	RB	WAS	110	0.4	0.4	0.45	0.5
176	Zach Ertz	TE	WAS	100	0.55	0.35	0.45	0.5
177	John Bates	TE	WAS	80	0.45	0.4	0.45	0.4
178	Luke McCaffrey	WR	WAS	70	0.3	0.4	0.4	0.4
179	Noah Brown	WR	WAS	65	0.25	0.4	0.4	0.4
180	Jacory Croskey-Merritt	RB	WAS	50	0.2	0.4	0.4	0.4
181	Russell Wilson	QB	NYG	260	0.9	0.4	0.45	0.6
182	Malik Nabers	WR	NYG	200	0.85	0.3	0.5	0.7
183	Tyrone Tracy Jr.	RB	NYG	140	0.65	0.35	0.45	0.6
184	Wan'Dale Robinson	WR	NYG	120	0.6	0.35	0.45	0.6
185	Darius Slayton	WR	NYG	110	0.55	0.35	0.45	0.5
186	Jaxson Dart	QB	NYG	150	0.3	0.4	0.4	0.5
187	Theo Johnson	TE	NYG	100	0.6	0.3	0.45	0.5
188	Daniel Bellinger	TE	NYG	80	0.5	0.35	0.45	0.5
189	Cam Skattebo	RB	NYG	90	0.4	0.35	0.45	0.5
190	Devin Singletary	RB	NYG	70	0.3	0.4	0.45	0.5
191	Caleb Williams	QB	CHI	250	0.9	0.4	0.5	0.6
192	Tyson Bagent	QB	CHI	180	0.2	0.45	0.4	0.4
193	D'Andre Swift	RB	CHI	180	0.7	0.35	0.5	0.6
194	Roschon Johnson	RB	CHI	120	0.5	0.35	0.45	0.5
195	DJ Moore	WR	CHI	200	0.9	0.3	0.5	0.7
196	Rome Odunze	WR	CHI	160	0.75	0.3	0.5	0.6
197	Luther Burden III	WR	CHI	120	0.6	0.35	0.4	0.5
198	Olamide Zaccheaus	WR	CHI	100	0.55	0.35	0.4	0.5
199	Colston Loveland	TE	CHI	120	0.65	0.35	0.5	0.5
200	Cole Kmet	TE	CHI	110	0.6	0.35	0.5	0.6
201	Jared Goff	QB	DET	300	0.95	0.3	0.5	0.7
202	Hendon Hooker	QB	DET	240	0.5	0.4	0.45	0.5
203	Jahmyr Gibbs	RB	DET	200	0.7	0.35	0.5	0.7
204	David Montgomery	RB	DET	150	0.6	0.35	0.5	0.6
205	Amon-Ra St. Brown	WR	DET	220	0.9	0.3	0.5	0.7
206	Jameson Williams	WR	DET	160	0.8	0.3	0.5	0.6
207	Tim Patrick	WR	DET	100	0.5	0.35	0.4	0.5
208	Sam LaPorta	TE	DET	140	0.7	0.3	0.5	0.6
209	Brock Wright	TE	DET	80	0.55	0.35	0.4	0.5
210	Craig Reynolds	RB	DET	80	0.3	0.4	0.45	0.4
211	Jordan Love	QB	GB	280	0.95	0.35	0.5	0.6
212	Malik Willis	QB	GB	180	0.3	0.4	0.45	0.5
213	Josh Jacobs	RB	GB	200	0.7	0.35	0.5	0.6
214	MarShawn Lloyd	RB	GB	120	0.5	0.35	0.45	0.5
215	Jayden Reed	WR	GB	150	0.75	0.3	0.5	0.6
216	Matthew Golden	WR	GB	110	0.6	0.3	0.45	0.5
217	Romeo Doubs	WR	GB	130	0.7	0.3	0.5	0.6
218	Dontayvion Wicks	WR	GB	100	0.5	0.35	0.45	0.5
219	Tucker Kraft	TE	GB	110	0.6	0.3	0.5	0.6
220	Luke Musgrave	TE	GB	90	0.55	0.35	0.45	0.5
221	J.J. McCarthy	QB	MIN	270	0.9	0.4	0.45	0.6
222	Sam Howell	QB	MIN	200	0.5	0.4	0.45	0.5
223	Aaron Jones Sr.	RB	MIN	180	0.65	0.35	0.5	0.6
224	Jordan Mason	RB	MIN	120	0.45	0.35	0.45	0.5
225	Justin Jefferson	WR	MIN	240	0.95	0.25	0.5	0.8
226	Jordan Addison	WR	MIN	180	0.75	0.3	0.5	0.7
227	Jalen Nailor	WR	MIN	110	0.55	0.35	0.45	0.5
228	Tai Felton	WR	MIN	90	0.45	0.35	0.45	0.5
229	T.J. Hockenson	TE	MIN	140	0.7	0.3	0.5	0.7
230	Josh Oliver	TE	MIN	90	0.55	0.35	0.45	0.5
231	Michael Penix Jr.	QB	ATL	290	0.95	0.3	0.5	0.6
232	Kirk Cousins	QB	ATL	240	0.5	0.35	0.45	0.5
233	Bijan Robinson	RB	ATL	200	0.9	0.3	0.5	0.8
234	Tyler Allgeier	RB	ATL	130	0.5	0.35	0.5	0.6
235	Drake London	WR	ATL	220	0.95	0.3	0.5	0.8
236	Darnell Mooney	WR	ATL	140	0.8	0.35	0.5	0.6
237	Ray-Ray McCloud III	WR	ATL	100	0.6	0.35	0.5	0.5
238	KhaDarel Hodge	WR	ATL	90	0.5	0.35	0.5	0.5
239	Kyle Pitts	TE	ATL	140	0.7	0.35	0.5	0.7
240	Charlie Woerner	TE	ATL	80	0.55	0.35	0.5	0.6
241	Baker Mayfield	QB	TB	260	0.95	0.35	0.5	0.6
242	Kyle Trask	QB	TB	150	0.3	0.4	0.45	0.5
243	Rachaad White	RB	TB	150	0.6	0.35	0.5	0.6
244	Bucky Irving	RB	TB	140	0.4	0.35	0.5	0.5
245	Mike Evans	WR	TB	200	0.9	0.3	0.5	0.7
246	Chris Godwin	WR	TB	180	0.85	0.35	0.5	0.7
247	Emeka Egbuka	WR	TB	120	0.6	0.35	0.5	0.6
248	Jalen McMillan	WR	TB	100	0.5	0.35	0.5	0.5
249	Trey Palmer	WR	TB	80	0.4	0.35	0.5	0.4
250	Cade Otton	TE	TB	100	0.6	0.3	0.5	0.5
251	Bryce Young	QB	CAR	270	0.95	0.35	0.45	0.6
252	Andy Dalton	QB	CAR	180	0.3	0.4	0.45	0.5
253	Tetairoa McMillan	WR	CAR	140	0.8	0.3	0.5	0.6
254	Xavier Legette	WR	CAR	120	0.6	0.35	0.5	0.6
255	Adam Thielen	WR	CAR	170	0.75	0.35	0.5	0.7
256	Jalen Coker	WR	CAR	100	0.4	0.35	0.45	0.5
257	Chuba Hubbard	RB	CAR	130	0.6	0.35	0.5	0.6
258	Rico Dowdle	RB	CAR	90	0.4	0.35	0.45	0.5
259	Ja'Tavion Sanders	TE	CAR	90	0.6	0.35	0.45	0.6
260	Tyler Shough	QB	NO	260	0.95	0.35	0.45	0.6
261	Spencer Rattler	QB	NO	230	0.4	0.4	0.45	0.5
262	Alvin Kamara	RB	NO	180	0.65	0.35	0.5	0.7
263	Kendre Miller	RB	NO	120	0.45	0.35	0.45	0.6
264	Chris Olave	WR	NO	200	0.85	0.3	0.5	0.7
265	Rashid Shaheed	WR	NO	120	0.6	0.35	0.5	0.6
266	Brandin Cooks	WR	NO	100	0.5	0.35	0.5	0.6
267	Kevin Austin Jr.	WR	NO	90	0.45	0.35	0.45	0.5
268	Juwan Johnson	TE	NO	130	0.7	0.35	0.5	0.6
269	Foster Moreau	TE	NO	90	0.55	0.35	0.45	0.5
270	Taysom Hill	TE	NO	130	0.7	0.35	0.5	0.6
271	Matthew Stafford	QB	LAR	300	0.95	0.3	0.5	0.7
272	Jimmy Garoppolo	QB	LAR	220	0.3	0.4	0.45	0.5
273	Kyren Williams	RB	LAR	200	0.7	0.35	0.5	0.7
274	Blake Corum	RB	LAR	150	0.6	0.35	0.5	0.6
275	Jarquez Hunter	RB	LAR	100	0.4	0.4	0.45	0.5
276	Puka Nacua	WR	LAR	240	0.95	0.25	0.5	0.8
277	Davante Adams	WR	LAR	200	0.9	0.3	0.5	0.8
278	Jordan Whittington	WR	LAR	120	0.6	0.35	0.5	0.6
279	Tutu Atwell	WR	LAR	110	0.55	0.35	0.5	0.6
280	Xavier Smith	WR	LAR	80	0.4	0.4	0.45	0.5
281	Terrance Ferguson	TE	LAR	100	0.6	0.3	0.5	0.6
282	Tyler Higbee	TE	LAR	90	0.5	0.35	0.45	0.5
283	Brock Purdy	QB	SF	320	0.95	0.3	0.5	0.8
284	Mac Jones	QB	SF	200	0.3	0.4	0.45	0.5
285	Christian McCaffrey	RB	SF	250	0.8	0.3	0.5	0.8
286	Isaac Guerendo	RB	SF	130	0.5	0.35	0.5	0.6
287	Jordan James	RB	SF	100	0.4	0.4	0.45	0.5
288	George Kittle	TE	SF	180	0.9	0.35	0.5	0.8
289	Luke Farrell	TE	SF	100	0.6	0.35	0.45	0.6
290	Jauan Jennings	WR	SF	150	0.7	0.3	0.5	0.6
291	Ricky Pearsall	WR	SF	120	0.6	0.35	0.5	0.5
292	Brandon Aiyuk	WR	SF	180	0.85	0.3	0.7	0.7
293	Sam Darnold	QB	SEA	270	0.95	0.3	0.5	0.7
294	Jalen Milroe	QB	SEA	190	0.5	0.4	0.45	0.5
295	Kenneth Walker III	RB	SEA	200	0.8	0.35	0.5	0.7
296	Zach Charbonnet	RB	SEA	150	0.6	0.35	0.5	0.6
297	Damien Martinez	RB	SEA	100	0.4	0.4	0.45	0.5
298	Jaxon Smith‑Njigba	WR	SEA	200	0.9	0.3	0.5	0.8
299	Cooper Kupp	WR	SEA	160	0.85	0.35	0.5	0.7
300	Tory Horton	WR	SEA	90	0.5	0.4	0.45	0.5
301	Marquez Valdes‑Scantling	WR	SEA	80	0.4	0.4	0.45	0.5
302	Jake Bobo	WR	SEA	70	0.3	0.4	0.4	0.4
303	Elijah Arroyo	TE	SEA	90	0.6	0.3	0.5	0.6
304	Noah Fant	TE	SEA	80	0.5	0.35	0.45	0.5
305	Kyler Murray	QB	ARI	330	0.95	0.3	0.5	0.8
306	Jacoby Brissett	QB	ARI	200	0.3	0.4	0.45	0.5
307	James Conner	RB	ARI	180	0.7	0.35	0.5	0.7
308	Trey Benson	RB	ARI	120	0.5	0.4	0.45	0.5
309	Emari Demercado	RB	ARI	90	0.3	0.4	0.45	0.5
310	Marvin Harrison Jr.	WR	ARI	220	0.85	0.3	0.5	0.8
311	Michael Wilson	WR	ARI	140	0.6	0.35	0.45	0.6
312	Greg Dortch	WR	ARI	100	0.45	0.4	0.45	0.5
313	Zay Jones	WR	ARI	80	0.35	0.4	0.4	0.4
314	Trey McBride	TE	ARI	110	0.7	0.35	0.5	0.6
315	Elijah Higgins	TE	ARI	90	0.5	0.4	0.45	0.5
316	Arizona Cardinals	DEF	ARI	85	0.5	1.0	0.2	0.5
317	Atlanta Falcons	DEF	ATL	95	0.55	1.0	0.2	0.55
318	Baltimore Ravens	DEF	BAL	135	0.75	1.0	0.1	0.8
319	Buffalo Bills	DEF	BUF	125	0.72	1.0	0.1	0.78
320	Carolina Panthers	DEF	CAR	90	0.48	1.0	0.2	0.5
321	Chicago Bears	DEF	CHI	105	0.6	1.0	0.2	0.65
322	Cincinnati Bengals	DEF	CIN	100	0.58	1.0	0.2	0.63
323	Cleveland Browns	DEF	CLE	130	0.7	1.0	0.1	0.78
324	Dallas Cowboys	DEF	DAL	138	0.8	1.0	0.1	0.82
325	Denver Broncos	DEF	DEN	120	0.68	1.0	0.2	0.75
326	Detroit Lions	DEF	DET	118	0.65	1.0	0.2	0.72
327	Green Bay Packers	DEF	GB	110	0.62	1.0	0.2	0.68
328	Houston Texans	DEF	HOU	98	0.57	1.0	0.2	0.6
329	Indianapolis Colts	DEF	IND	102	0.59	1.0	0.2	0.62
330	Jacksonville Jaguars	DEF	JAX	105	0.6	1.0	0.2	0.64
331	Kansas City Chiefs	DEF	KC	132	0.73	1.0	0.1	0.8
332	Las Vegas Raiders	DEF	LV	107	0.61	1.0	0.2	0.65
333	Los Angeles Chargers	DEF	LAC	112	0.63	1.0	0.2	0.67
334	Los Angeles Rams	DEF	LAR	100	0.58	1.0	0.2	0.6
335	Miami Dolphins	DEF	MIA	115	0.65	1.0	0.2	0.7
336	Minnesota Vikings	DEF	MIN	120	0.68	1.0	0.2	0.73
337	New England Patriots	DEF	NE	108	0.6	1.0	0.2	0.66
338	New Orleans Saints	DEF	NO	115	0.65	1.0	0.2	0.7
339	New York Giants	DEF	NYG	102	0.59	1.0	0.2	0.63
340	New York Jets	DEF	NYJ	125	0.72	1.0	0.1	0.78
341	Philadelphia Eagles	DEF	PHI	120	0.68	1.0	0.1	0.75
342	Pittsburgh Steelers	DEF	PIT	130	0.73	1.0	0.1	0.8
343	San Francisco 49ers	DEF	SF	140	0.78	1.0	0.1	0.85
344	Seattle Seahawks	DEF	SEA	110	0.62	1.0	0.2	0.68
345	Tampa Bay Buccaneers	DEF	TB	115	0.65	1.0	0.2	0.7
346	Tennessee Titans	DEF	TEN	100	0.58	1.0	0.2	0.62
347	Washington Commanders	DEF	WSH	95	0.55	1.0	0.2	0.58
348	Tyler Loop	K	BAL	90	0.7	1.0	0.05	0.7
349	Harrison Butker	K	KC	135	0.68	1.0	0.05	0.88
350	Jake Elliott	K	PHI	130	0.67	1.0	0.05	0.85
351	Younghoe Koo	K	ATL	128	0.65	1.0	0.05	0.84
352	Evan McPherson	K	CIN	125	0.64	1.0	0.05	0.83
353	Jason Sanders	K	MIA	120	0.63	1.0	0.05	0.8
354	Matt Gay	K	IND	118	0.62	1.0	0.05	0.79
355	Brandon McManus	K	WSH	115	0.61	1.0	0.05	0.78
356	Greg Joseph	K	GB	112	0.6	1.0	0.05	0.76
357	Blake Grupe	K	NO	110	0.59	1.0	0.05	0.75
358	Joey Slye	K	JAX	108	0.58	1.0	0.05	0.74
359	Cameron Dicker	K	LAC	106	0.57	1.0	0.05	0.74
360	Chase McLaughlin	K	TB	105	0.56	1.0	0.05	0.73
361	Nick Folk	K	TEN	103	0.56	1.0	0.05	0.72
362	Ka’imi Fairbairn	K	HOU	102	0.55	1.0	0.05	0.72
363	Wil Lutz	K	DEN	100	0.55	1.0	0.05	0.72
364	Cade York	K	CLE	98	0.54	1.0	0.05	0.71
365	Chris Boswell	K	PIT	97	0.54	1.0	0.05	0.71
366	Brandon Aubrey	K	DAL	95	0.53	1.0	0.05	0.7
367	Anders Carlson	K	GB	94	0.53	1.0	0.05	0.7
368	Michael Badgley	K	DET	93	0.52	1.0	0.05	0.7
369	Graham Gano	K	NYG	92	0.52	1.0	0.05	0.69
370	Matt Prater	K	ARI	90	0.51	1.0	0.05	0.69
371	Jake Moody	K	SF	89	0.51	1.0	0.05	0.68
372	Greg Zuerlein	K	NYJ	88	0.5	1.0	0.05	0.68
373	Cairo Santos	K	CHI	87	0.5	1.0	0.05	0.68
374	Riley Patterson	K	CLE	86	0.5	1.0	0.05	0.68
375	Nick Sciba	K	SEA	85	0.5	1.0	0.05	0.68
\.


--
-- Name: draft_picks_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.draft_picks_id_seq', 70, true);


--
-- Name: players_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.players_id_seq', 375, true);


--
-- Name: adp_data adp_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.adp_data
    ADD CONSTRAINT adp_data_pkey PRIMARY KEY (player_name);


--
-- Name: draft_picks draft_picks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.draft_picks
    ADD CONSTRAINT draft_picks_pkey PRIMARY KEY (id);


--
-- Name: players players_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.players
    ADD CONSTRAINT players_pkey PRIMARY KEY (id);


--
-- Name: draft_picks draft_picks_player_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.draft_picks
    ADD CONSTRAINT draft_picks_player_id_fkey FOREIGN KEY (player_id) REFERENCES public.players(id);


--
-- PostgreSQL database dump complete
--

