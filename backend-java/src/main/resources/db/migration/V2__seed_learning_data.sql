--
-- Data for Name: przedmioty; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.przedmioty (id, nazwa) OVERRIDING SYSTEM VALUE VALUES (1, 'Matematyka') ON CONFLICT DO NOTHING;
INSERT INTO public.przedmioty (id, nazwa) OVERRIDING SYSTEM VALUE VALUES (2, 'Biologia') ON CONFLICT DO NOTHING;
INSERT INTO public.przedmioty (id, nazwa) OVERRIDING SYSTEM VALUE VALUES (3, 'Język polski') ON CONFLICT DO NOTHING;


--
-- Data for Name: tematy; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.tematy (id, przedmiot_id, nazwa, kolejnosc) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Funkcje liniowe', 1) ON CONFLICT DO NOTHING;
INSERT INTO public.tematy (id, przedmiot_id, nazwa, kolejnosc) OVERRIDING SYSTEM VALUE VALUES (2, 2, 'Metabolizm roślin', 1) ON CONFLICT DO NOTHING;
INSERT INTO public.tematy (id, przedmiot_id, nazwa, kolejnosc) OVERRIDING SYSTEM VALUE VALUES (3, 3, 'Środki stylistyczne', 1) ON CONFLICT DO NOTHING;


--
-- Data for Name: podtematy; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.podtematy (id, temat_id, nazwa, wymagania) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Współczynnik kierunkowy', 'Podstawa programowa, klasa 1 LO') ON CONFLICT DO NOTHING;
INSERT INTO public.podtematy (id, temat_id, nazwa, wymagania) OVERRIDING SYSTEM VALUE VALUES (2, 2, 'Fotosynteza', 'Podstawa programowa, biologia') ON CONFLICT DO NOTHING;
INSERT INTO public.podtematy (id, temat_id, nazwa, wymagania) OVERRIDING SYSTEM VALUE VALUES (3, 3, 'Epitet, porównanie, ożywienie, uosobienie', 'Podstawa programowa, język polski') ON CONFLICT DO NOTHING;


--
-- Data for Name: pytania; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'Jaki jest współczynnik kierunkowy w y = 3x + 2?', '["A. 2", "B. 3", "C. 5", "D. -3"]', 'B') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (2, 1, 'Funkcja y = -2x + 1 jest...', '["A. rosnąca", "B. malejąca", "C. stała", "D. nie jest liniowa"]', 'B') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (3, 2, 'Gdzie w komórce roślinnej zachodzi fotosynteza?', '["A. w mitochondriach", "B. w chloroplastach", "C. w jądrze komórkowym", "D. w wakuoli"]', 'B') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (4, 2, 'Jakie substraty są potrzebne do fotosyntezy?', '["A. tlen i glukoza", "B. dwutlenek węgla i woda", "C. azot i woda", "D. tlen i woda"]', 'B') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (5, 2, 'Jaki barwnik pochłania światło w procesie fotosyntezy?', '["A. hemoglobina", "B. melanina", "C. chlorofil", "D. keratyna"]', 'C') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (6, 2, 'Jaki gaz powstaje podczas fotosyntezy?', '["A. dwutlenek węgla", "B. azot", "C. tlen", "D. metan"]', 'C') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (7, 3, 'Jak nazywa się środek stylistyczny w wyrażeniu „czerwony burak”?', '["A. porównanie", "B. epitet", "C. uosobienie", "D. ożywienie"]', 'B') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (8, 3, 'Który przykład jest porównaniem?', '["A. złote serce", "B. wiatr śpiewa", "C. czarny jak kot", "D. smutny las"]', 'C') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (9, 3, 'Czym jest uosobienie?', '["A. określeniem rzeczownika przymiotnikiem", "B. przypisaniem cech ludzkich zwierzętom, roślinom lub przedmiotom", "C. zestawieniem dwóch rzeczy za pomocą słowa „jak”", "D. powtórzeniem tego samego słowa"]', 'B') ON CONFLICT DO NOTHING;
INSERT INTO public.pytania (id, podtemat_id, tresc, odpowiedzi, poprawna) OVERRIDING SYSTEM VALUE VALUES (10, 3, 'Na czym polega ożywienie?', '["A. na nadaniu przedmiotom lub zjawiskom cech istot żywych", "B. na użyciu słowa „jak”", "C. na powtórzeniu tej samej głoski", "D. na określeniu rzeczownika"]', 'A') ON CONFLICT DO NOTHING;


--
-- Data for Name: slownik_pojec; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.slownik_pojec (id, podtemat_id, termin_pl, termin_obcy, wyjasnienie, przyklad) OVERRIDING SYSTEM VALUE VALUES (1, 1, 'współczynnik kierunkowy', 'кутовий коефіцієнт', 'Liczba mówiąca, jak szybko rośnie lub maleje funkcja liniowa.', 'W y = 3x + 2 współczynnikiem kierunkowym jest 3.') ON CONFLICT DO NOTHING;


--
-- Name: podtematy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.podtematy_id_seq', 3, true);


--
-- Name: przedmioty_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.przedmioty_id_seq', 3, true);


--
-- Name: pytania_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pytania_id_seq', 10, true);


--
-- Name: slownik_pojec_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.slownik_pojec_id_seq', 1, true);


--
-- Name: tematy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.tematy_id_seq', 3, true);


--
-- PostgreSQL database dump complete
--