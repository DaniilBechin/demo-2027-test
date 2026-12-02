--
-- PostgreSQL database dump
--

\restrict Pf656VdJXhEBsahIcfR2bSQjS3vfJDAsxxnGhkLef8izNwPXFK2e51Efu3u7yka

-- Dumped from database version 17.7
-- Dumped by pg_dump version 17.7

-- Started on 2026-12-02 22:08:10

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
-- TOC entry 217 (class 1259 OID 33928)
-- Name: orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.orders (
    order_number integer,
    order_date date,
    customer_name text,
    category text,
    product_name text,
    manufacturer text,
    size integer,
    quantity integer,
    unit_price integer,
    id integer NOT NULL
);


--
-- TOC entry 222 (class 1259 OID 34003)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4836 (class 0 OID 0)
-- Dependencies: 222
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 218 (class 1259 OID 33933)
-- Name: products; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.products (
    category text,
    subcategory text,
    image text,
    product_name text,
    manufacturer text,
    description text,
    composition text,
    price integer,
    id integer NOT NULL
);


--
-- TOC entry 223 (class 1259 OID 34013)
-- Name: products_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.products_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4837 (class 0 OID 0)
-- Dependencies: 223
-- Name: products_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.products_id_seq OWNED BY public.products.id;


--
-- TOC entry 219 (class 1259 OID 33938)
-- Name: sizes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sizes (
    size text,
    id integer NOT NULL
);


--
-- TOC entry 224 (class 1259 OID 34023)
-- Name: sizes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.sizes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4838 (class 0 OID 0)
-- Dependencies: 224
-- Name: sizes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.sizes_id_seq OWNED BY public.sizes.id;


--
-- TOC entry 220 (class 1259 OID 33943)
-- Name: stock_items; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stock_items (
    product_name text,
    manufacturer text,
    size text,
    quantity integer,
    id integer NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 34033)
-- Name: stock_items_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.stock_items_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4839 (class 0 OID 0)
-- Dependencies: 225
-- Name: stock_items_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.stock_items_id_seq OWNED BY public.stock_items.id;


--
-- TOC entry 221 (class 1259 OID 33948)
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    last_name text,
    first_name text,
    middle_name text,
    login text,
    role text,
    id integer NOT NULL
);


--
-- TOC entry 226 (class 1259 OID 34043)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- TOC entry 4840 (class 0 OID 0)
-- Dependencies: 226
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4661 (class 2604 OID 34004)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4662 (class 2604 OID 34014)
-- Name: products id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products ALTER COLUMN id SET DEFAULT nextval('public.products_id_seq'::regclass);


--
-- TOC entry 4663 (class 2604 OID 34024)
-- Name: sizes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sizes ALTER COLUMN id SET DEFAULT nextval('public.sizes_id_seq'::regclass);


--
-- TOC entry 4664 (class 2604 OID 34034)
-- Name: stock_items id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items ALTER COLUMN id SET DEFAULT nextval('public.stock_items_id_seq'::regclass);


--
-- TOC entry 4665 (class 2604 OID 34044)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4821 (class 0 OID 33928)
-- Dependencies: 217
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.orders VALUES (1, '2026-04-02', 'Сидорова Анна Дмитриевна', 'Детская обувь', 'Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', 20, 1, 2190, 1);
INSERT INTO public.orders VALUES (1, '2026-04-02', 'Сидорова Анна Дмитриевна', 'Детская обувь', 'Сандалии детские «Пчёлка» ортопедические летние', 'Здоровый шаг', 22, 1, 2790, 2);
INSERT INTO public.orders VALUES (2, '2026-04-05', 'Павлова Елена Петровна', 'Женская обувь', 'Сапоги зимние натуральная кожа', 'Барбари', 36, 1, 25000, 3);
INSERT INTO public.orders VALUES (2, '2026-04-05', 'Павлова Елена Петровна', 'Женская обувь', 'Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', 38, 1, 7500, 4);
INSERT INTO public.orders VALUES (3, '2026-04-08', 'Васильева Ольга Игоревна', 'Женская обувь', 'Сапоги трубы демисезонные замшевые', 'Твой комфорт', 37, 1, 17000, 5);
INSERT INTO public.orders VALUES (3, '2026-04-08', 'Васильева Ольга Игоревна', 'Женская обувь', 'Кроссовки летние кожаные', 'Топ-Топ', 37, 1, 8565, 6);
INSERT INTO public.orders VALUES (3, '2026-04-08', 'Васильева Ольга Игоревна', 'Женская обувь', 'Кроссовки «Стиль и комфорт»', 'Стиль и комфорт', 35, 1, 7795, 7);
INSERT INTO public.orders VALUES (4, '2026-04-12', 'Лебедева Ирина Владимировна', 'Женская обувь', 'Туфли женские натуральная кожа с металлическими вставками', 'Кожевенные традиции', 38, 1, 7757, 8);
INSERT INTO public.orders VALUES (4, '2026-04-12', 'Лебедева Ирина Владимировна', 'Женская обувь', 'Демисезонные туфли натуральная кожа', 'Модный силуэт', 38, 1, 12340, 9);
INSERT INTO public.orders VALUES (4, '2026-04-12', 'Лебедева Ирина Владимировна', 'Женская обувь', 'Босоножки женские «Летний бриз»', 'Модный силуэт', 39, 1, 7130, 10);
INSERT INTO public.orders VALUES (4, '2026-04-12', 'Лебедева Ирина Владимировна', 'Женская обувь', 'Кроссовки кожаные', 'Стиль и комфорт', 36, 1, 8765, 11);
INSERT INTO public.orders VALUES (4, '2026-04-12', 'Лебедева Ирина Владимировна', 'Женская обувь', 'Сапоги осенние натуральная кожа', 'Барбари', 39, 1, 15000, 12);
INSERT INTO public.orders VALUES (5, '2026-04-18', 'Морозов Сергей Павлович', 'Мужская обувь', 'Кроссовки', 'Топ-Топ', 41, 1, 9567, 13);
INSERT INTO public.orders VALUES (5, '2026-04-18', 'Морозов Сергей Павлович', 'Мужская обувь', 'Ботинки мужские демисезонные', 'Барбари', 41, 1, 21500, 14);
INSERT INTO public.orders VALUES (5, '2026-04-18', 'Морозов Сергей Павлович', 'Мужская обувь', 'Кроссовки «Азимут Бег»', 'Азимут', 39, 1, 7890, 15);
INSERT INTO public.orders VALUES (6, '2026-04-22', 'Михайлова Татьяна Юрьевна', 'Мужская обувь', 'Черные туфли в классическом стиле', 'Барбари', 40, 1, 24569, 16);
INSERT INTO public.orders VALUES (6, '2026-04-22', 'Михайлова Татьяна Юрьевна', 'Мужская обувь', 'Ботинки черные из натуральной кожи', 'Кожевенные традиции', 42, 1, 14567, 17);
INSERT INTO public.orders VALUES (6, '2026-04-22', 'Михайлова Татьяна Юрьевна', 'Мужская обувь', 'Ботинки зимние классические', 'Барбари', 41, 1, 15670, 18);
INSERT INTO public.orders VALUES (7, '2026-04-25', 'Алексеев Артём Евгеньевич', 'Детская обувь', 'Сапожки детские «Принцесса» кожаные', 'Весна', 18, 1, 4290, 19);
INSERT INTO public.orders VALUES (7, '2026-04-25', 'Алексеев Артём Евгеньевич', 'Детская обувь', 'Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', 21, 2, 2190, 20);
INSERT INTO public.orders VALUES (7, '2026-04-25', 'Алексеев Артём Евгеньевич', 'Детская обувь', 'Сандалии детские «Морячок» текстильные с фиксатором', 'Карапуз', 28, 1, 1690, 21);
INSERT INTO public.orders VALUES (8, '2026-04-28', 'Николаев Владимир Иванович', 'Мужская обувь', 'Туфли из натуральной кожи', 'Берестов', 44, 1, 25625, 22);
INSERT INTO public.orders VALUES (8, '2026-04-28', 'Николаев Владимир Иванович', 'Мужская обувь', 'Кроссовки «Азимут Бег»', 'Азимут', 40, 3, 7890, 23);
INSERT INTO public.orders VALUES (8, '2026-04-28', 'Николаев Владимир Иванович', 'Мужская обувь', 'Кроссовки для бега «Драйв»', 'Азимут', 43, 2, 6550, 24);
INSERT INTO public.orders VALUES (9, '2026-05-05', 'Смирнов Дмитрий Владимирович', 'Детская обувь', 'Кроссовки детские «Гонщик» экокожа', 'Топ-Топ', 33, 1, 2490, 25);
INSERT INTO public.orders VALUES (9, '2026-05-05', 'Смирнов Дмитрий Владимирович', 'Детская обувь', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 'Северята', 22, 2, 3190, 26);
INSERT INTO public.orders VALUES (10, '2026-05-08', 'Павлова Елена Петровна', 'Женская обувь', 'Туфли классические лодочки натуральная кожа', 'Стиль и комфорт', 35, 1, 7550, 27);
INSERT INTO public.orders VALUES (10, '2026-05-08', 'Павлова Елена Петровна', 'Женская обувь', 'Босоножки женские «Летний бриз»', 'Модный силуэт', 37, 1, 7130, 28);
INSERT INTO public.orders VALUES (10, '2026-05-08', 'Павлова Елена Петровна', 'Женская обувь', 'Демисезонные туфли натуральная кожа', 'Модный силуэт', 36, 1, 12340, 29);
INSERT INTO public.orders VALUES (10, '2026-05-08', 'Павлова Елена Петровна', 'Женская обувь', 'Кроссовки кожаные', 'Стиль и комфорт', 35, 2, 8765, 30);


--
-- TOC entry 4822 (class 0 OID 33933)
-- Dependencies: 218
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.products VALUES ('Детская обувь', 'Кроссовки', 'IMG_KS_195217.png', 'Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', 'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', 'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', 2190, 1);
INSERT INTO public.products VALUES ('Детская обувь', 'Кроссовки', 'IMG_KS_195213.png', 'Кроссовки детские «Гонщик» экокожа', 'Топ-Топ', 'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', 2490, 2);
INSERT INTO public.products VALUES ('Детская обувь', 'Кроссовки', 'IMG_KS_195222.png', 'Кроссовки детские «Радуга» экокожа перфорированная', 'Лапушка', 'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', 'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', 1990, 3);
INSERT INTO public.products VALUES ('Детская обувь', 'Сапоги', 'IMG_KB_185501.png', 'Сапожки детские «Снежинка» зимние на меху', 'Тёплые ножки', 'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', 'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', 3490, 4);
INSERT INTO public.products VALUES ('Детская обувь', 'Сапоги', 'IMG_KB_164816.png', 'Сапожки детские «Медвежонок» демисезонные непромокаемые', 'Северята', 'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', 'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', 3190, 5);
INSERT INTO public.products VALUES ('Детская обувь', 'Сапоги', 'IMG_KB_164811.png', 'Сапожки детские «Принцесса» кожаные', 'Весна', 'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', 'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', 4290, 6);
INSERT INTO public.products VALUES ('Детская обувь', 'Босоножки', 'IMG_KSd_195207.png', 'Сандалии детские «Пчёлка» ортопедические летние', 'Здоровый шаг', 'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', 'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', 2790, 7);
INSERT INTO public.products VALUES ('Детская обувь', 'Босоножки', 'IMG_KSd_185508.png', 'Сандалии детские «Морячок» текстильные с фиксатором', 'Карапуз', 'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', 'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', 1690, 8);
INSERT INTO public.products VALUES ('Детская обувь', 'Туфли', 'IMG_KSho_185512.png', 'Туфли детские «Бантик» лаковые праздничные', 'Маленький франт', 'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', 'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', 2390, 9);
INSERT INTO public.products VALUES ('Женская обувь', 'Сапоги', 'IMG_WB_170905.png', 'Сапоги зимние натуральная кожа', 'Барбари', 'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', 25000, 10);
INSERT INTO public.products VALUES ('Женская обувь', 'Сапоги', 'IMG_WB_170859.png', 'Сапоги осенние натуральная кожа', 'Барбари', 'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', 15000, 11);
INSERT INTO public.products VALUES ('Женская обувь', 'Сапоги', 'IMG_WB_170906.png', 'Сапоги трубы демисезонные замшевые', 'Твой комфорт', 'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', 'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', 17000, 12);
INSERT INTO public.products VALUES ('Женская обувь', 'Босоножки', 'IMG_WSd_174332.png', 'Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', 'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', 7500, 13);
INSERT INTO public.products VALUES ('Женская обувь', 'Босоножки', 'IMG_WSd_185156.png', 'Женские босоножки «Черный кофе» со скульптурным каблуком', 'Кожевенные традиции', 'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', 5600, 14);
INSERT INTO public.products VALUES ('Женская обувь', 'Босоножки', 'IMG_WSd_185551.png', 'Босоножки женские «Летний бриз»', 'Модный силуэт', 'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', 7130, 15);
INSERT INTO public.products VALUES ('Женская обувь', 'Туфли', 'IMG_WSho_174409.png', 'Демисезонные туфли натуральная кожа', 'Модный силуэт', 'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', 'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', 12340, 16);
INSERT INTO public.products VALUES ('Женская обувь', 'Туфли', 'IMG_WSho_185202.png', 'Туфли женские натуральная кожа с металлическими вставками', 'Кожевенные традиции', 'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', 7757, 17);
INSERT INTO public.products VALUES ('Женская обувь', 'Туфли', 'IMG_WSho_185545.png', 'Туфли классические лодочки натуральная кожа', 'Стиль и комфорт', 'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', 7550, 18);
INSERT INTO public.products VALUES ('Женская обувь', 'Кроссовки', 'IMG_WS_174110.png', 'Кроссовки белые с оранжевым и красным', 'Топ-Топ', 'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', 9450, 19);
INSERT INTO public.products VALUES ('Женская обувь', 'Кроссовки', 'IMG_WS_185528.png', 'Кроссовки летние кожаные', 'Топ-Топ', 'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', 8565, 20);
INSERT INTO public.products VALUES ('Женская обувь', 'Кроссовки', 'IMG_WS_185535.png', 'Кроссовки кожаные', 'Стиль и комфорт', 'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', 8765, 21);
INSERT INTO public.products VALUES ('Женская обувь', 'Кроссовки', 'IMG_WS_185538.png', 'Кроссовки «Стиль и комфорт»', 'Стиль и комфорт', 'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', 'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', 7795, 22);
INSERT INTO public.products VALUES ('Мужская обувь', 'Кроссовки', 'IMG_MS_185531.png', 'Кроссовки для бега «Драйв»', 'Азимут', 'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх —  сетка, подкладка — текстиль, подошва —  резина', 6550, 23);
INSERT INTO public.products VALUES ('Мужская обувь', 'Кроссовки', 'IMG_MS_185532.png', 'Кроссовки «Азимут Бег» ', 'Азимут', 'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', 'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 7890, 24);
INSERT INTO public.products VALUES ('Мужская обувь', 'Кроссовки', 'IMG_MS_185533.png', 'Кроссовки', 'Топ-Топ', 'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', 'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', 9567, 25);
INSERT INTO public.products VALUES ('Мужская обувь', 'Туфли', 'IMG_MSho_190514.png', 'Черные туфли в классическом стиле — база для деловых образов', 'Барбари', 'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', 24569, 26);
INSERT INTO public.products VALUES ('Мужская обувь', 'Туфли', 'IMG_MSho_190518.png', 'Туфли мужские светлые классика демисезонные', 'Берестов', 'Туфли на низком каблуке кожаные', 'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', 10155, 27);
INSERT INTO public.products VALUES ('Мужская обувь', 'Туфли', 'IMG_MSho_191612.png', 'Туфли из натуральной кожи', 'Берестов', 'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', 25625, 28);
INSERT INTO public.products VALUES ('Мужская обувь', 'Ботинки', 'IMG_MB_174349.png', 'Ботинки мужские демисезонные', 'Барбари', 'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', 'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', 21500, 29);
INSERT INTO public.products VALUES ('Мужская обувь', 'Ботинки', 'IMG_MB_191200.png', 'Ботинки черные из натуральной кожи', 'Кожевенные традиции', 'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', 'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', 14567, 30);
INSERT INTO public.products VALUES ('Мужская обувь', 'Ботинки', 'IMG_MB_191205.png', 'Ботинки зимние классические', 'Барбари', 'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск ', 'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', 15670, 31);


--
-- TOC entry 4823 (class 0 OID 33938)
-- Dependencies: 219
-- Data for Name: sizes; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sizes VALUES ('18', 1);
INSERT INTO public.sizes VALUES ('19', 2);
INSERT INTO public.sizes VALUES ('20', 3);
INSERT INTO public.sizes VALUES ('21', 4);
INSERT INTO public.sizes VALUES ('22', 5);
INSERT INTO public.sizes VALUES ('23', 6);
INSERT INTO public.sizes VALUES ('24', 7);
INSERT INTO public.sizes VALUES ('25', 8);
INSERT INTO public.sizes VALUES ('26', 9);
INSERT INTO public.sizes VALUES ('27', 10);
INSERT INTO public.sizes VALUES ('28', 11);
INSERT INTO public.sizes VALUES ('29', 12);
INSERT INTO public.sizes VALUES ('30', 13);
INSERT INTO public.sizes VALUES ('31', 14);
INSERT INTO public.sizes VALUES ('32', 15);
INSERT INTO public.sizes VALUES ('33', 16);
INSERT INTO public.sizes VALUES ('34', 17);
INSERT INTO public.sizes VALUES ('35', 18);
INSERT INTO public.sizes VALUES ('36', 19);
INSERT INTO public.sizes VALUES ('36.5', 20);
INSERT INTO public.sizes VALUES ('37', 21);
INSERT INTO public.sizes VALUES ('37.5', 22);
INSERT INTO public.sizes VALUES ('38', 23);
INSERT INTO public.sizes VALUES ('38.5', 24);
INSERT INTO public.sizes VALUES ('39', 25);
INSERT INTO public.sizes VALUES ('39.5', 26);
INSERT INTO public.sizes VALUES ('40', 27);
INSERT INTO public.sizes VALUES ('40.5', 28);
INSERT INTO public.sizes VALUES ('41', 29);
INSERT INTO public.sizes VALUES ('41.5', 30);
INSERT INTO public.sizes VALUES ('42', 31);
INSERT INTO public.sizes VALUES ('42.5', 32);
INSERT INTO public.sizes VALUES ('43', 33);
INSERT INTO public.sizes VALUES ('44', 34);
INSERT INTO public.sizes VALUES ('45', 35);


--
-- TOC entry 4824 (class 0 OID 33943)
-- Dependencies: 220
-- Data for Name: stock_items; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.stock_items VALUES ('Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', '20', 20, 1);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', '21', 20, 2);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', '22', 20, 3);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', '23', 20, 4);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', '24', 20, 5);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Звёздочка» экокожа', 'Малыш-Спорт', '25', 20, 6);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Гонщик» экокожа', 'Топ-Топ', '33', 2, 7);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Гонщик» экокожа', 'Топ-Топ', '34', 2, 8);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Радуга» экокожа перфорированная', 'Лапушка', '19', 30, 9);
INSERT INTO public.stock_items VALUES ('Кроссовки детские «Радуга» экокожа перфорированная', 'Лапушка', '20', 30, 10);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Снежинка» зимние на меху', 'Тёплые ножки', '19', 15, 11);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Снежинка» зимние на меху', 'Тёплые ножки', '20', 15, 12);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Медвежонок» демисезонные непромокаемые', 'Северята', '21', 5, 13);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Медвежонок» демисезонные непромокаемые', 'Северята', '22', 5, 14);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Медвежонок» демисезонные непромокаемые', 'Северята', '23', 5, 15);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Принцесса» кожаные', 'Весна', '18', 4, 16);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Принцесса» кожаные', 'Весна', '19', 4, 17);
INSERT INTO public.stock_items VALUES ('Сапожки детские «Принцесса» кожаные', 'Весна', '20', 4, 18);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Пчёлка» ортопедические летние', 'Здоровый шаг', '21', 4, 19);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Пчёлка» ортопедические летние', 'Здоровый шаг', '22', 4, 20);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Пчёлка» ортопедические летние', 'Здоровый шаг', '23', 4, 21);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Пчёлка» ортопедические летние', 'Здоровый шаг', '24', 4, 22);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Морячок» текстильные с фиксатором', 'Карапуз', '27', 7, 23);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Морячок» текстильные с фиксатором', 'Карапуз', '28', 7, 24);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Морячок» текстильные с фиксатором', 'Карапуз', '29', 7, 25);
INSERT INTO public.stock_items VALUES ('Сандалии детские «Морячок» текстильные с фиксатором', 'Карапуз', '30', 7, 26);
INSERT INTO public.stock_items VALUES ('Туфли детские «Бантик» лаковые праздничные', 'Маленький франт', '18', 7, 27);
INSERT INTO public.stock_items VALUES ('Туфли детские «Бантик» лаковые праздничные', 'Маленький франт', '19', 7, 28);
INSERT INTO public.stock_items VALUES ('Туфли детские «Бантик» лаковые праздничные', 'Маленький франт', '20', 7, 29);
INSERT INTO public.stock_items VALUES ('Сапоги зимние натуральная кожа', 'Барбари', '36', 12, 30);
INSERT INTO public.stock_items VALUES ('Сапоги зимние натуральная кожа', 'Барбари', '37', 12, 31);
INSERT INTO public.stock_items VALUES ('Сапоги осенние натуральная кожа', 'Барбари', '39', 2, 32);
INSERT INTO public.stock_items VALUES ('Сапоги осенние натуральная кожа', 'Барбари', '40', 2, 33);
INSERT INTO public.stock_items VALUES ('Сапоги трубы демисезонные замшевые', 'Твой комфорт', '37', 5, 34);
INSERT INTO public.stock_items VALUES ('Сапоги трубы демисезонные замшевые', 'Твой комфорт', '39', 5, 35);
INSERT INTO public.stock_items VALUES ('Сапоги трубы демисезонные замшевые', 'Твой комфорт', '40', 5, 36);
INSERT INTO public.stock_items VALUES ('Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', '36', 10, 37);
INSERT INTO public.stock_items VALUES ('Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', '37', 10, 38);
INSERT INTO public.stock_items VALUES ('Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', '38', 10, 39);
INSERT INTO public.stock_items VALUES ('Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', '39', 10, 40);
INSERT INTO public.stock_items VALUES ('Босоножки «Песчаный берег» коричневые', 'Стиль и комфорт', '40', 10, 41);
INSERT INTO public.stock_items VALUES ('Женские босоножки «Черный кофе» со скульптурным каблуком', 'Кожевенные традиции', '35', 3, 42);
INSERT INTO public.stock_items VALUES ('Босоножки женские «Летний бриз»', 'Модный силуэт', '37', 23, 43);
INSERT INTO public.stock_items VALUES ('Босоножки женские «Летний бриз»', 'Модный силуэт', '39', 23, 44);
INSERT INTO public.stock_items VALUES ('Босоножки женские «Летний бриз»', 'Модный силуэт', '40', 23, 45);
INSERT INTO public.stock_items VALUES ('Демисезонные туфли натуральная кожа', 'Модный силуэт', '36', 25, 46);
INSERT INTO public.stock_items VALUES ('Демисезонные туфли натуральная кожа', 'Модный силуэт', '37', 25, 47);
INSERT INTO public.stock_items VALUES ('Демисезонные туфли натуральная кожа', 'Модный силуэт', '38', 25, 48);
INSERT INTO public.stock_items VALUES ('Туфли женские натуральная кожа с металлическими вставками', 'Кожевенные традиции', '36', 4, 49);
INSERT INTO public.stock_items VALUES ('Туфли женские натуральная кожа с металлическими вставками', 'Кожевенные традиции', '38', 4, 50);
INSERT INTO public.stock_items VALUES ('Туфли женские натуральная кожа с металлическими вставками', 'Кожевенные традиции', '39', 4, 51);
INSERT INTO public.stock_items VALUES ('Туфли женские натуральная кожа с металлическими вставками', 'Кожевенные традиции', '40', 4, 52);
INSERT INTO public.stock_items VALUES ('Туфли классические лодочки натуральная кожа', 'Стиль и комфорт', '35', 9, 53);
INSERT INTO public.stock_items VALUES ('Туфли классические лодочки натуральная кожа', 'Стиль и комфорт', '38', 9, 54);
INSERT INTO public.stock_items VALUES ('Кроссовки белые с оранжевым и красным', 'Топ-Топ', '35', 2, 55);
INSERT INTO public.stock_items VALUES ('Кроссовки белые с оранжевым и красным', 'Топ-Топ', '36', 2, 56);
INSERT INTO public.stock_items VALUES ('Кроссовки летние кожаные', 'Топ-Топ', '37', 5, 57);
INSERT INTO public.stock_items VALUES ('Кроссовки летние кожаные', 'Топ-Топ', '37.5', 5, 58);
INSERT INTO public.stock_items VALUES ('Кроссовки летние кожаные', 'Топ-Топ', '38', 5, 59);
INSERT INTO public.stock_items VALUES ('Кроссовки летние кожаные', 'Топ-Топ', '38.5', 5, 60);
INSERT INTO public.stock_items VALUES ('Кроссовки кожаные', 'Стиль и комфорт', '35', 16, 61);
INSERT INTO public.stock_items VALUES ('Кроссовки кожаные', 'Стиль и комфорт', '36', 16, 62);
INSERT INTO public.stock_items VALUES ('Кроссовки кожаные', 'Стиль и комфорт', '38', 16, 63);
INSERT INTO public.stock_items VALUES ('Кроссовки кожаные', 'Стиль и комфорт', '39', 16, 64);
INSERT INTO public.stock_items VALUES ('Кроссовки «Стиль и комфорт»', 'Стиль и комфорт', '35', 3, 65);
INSERT INTO public.stock_items VALUES ('Кроссовки «Стиль и комфорт»', 'Стиль и комфорт', '38', 3, 66);
INSERT INTO public.stock_items VALUES ('Кроссовки для бега «Драйв»', 'Азимут', '41.5', 18, 67);
INSERT INTO public.stock_items VALUES ('Кроссовки для бега «Драйв»', 'Азимут', '42', 18, 68);
INSERT INTO public.stock_items VALUES ('Кроссовки для бега «Драйв»', 'Азимут', '42.5', 18, 69);
INSERT INTO public.stock_items VALUES ('Кроссовки для бега «Драйв»', 'Азимут', '43', 18, 70);
INSERT INTO public.stock_items VALUES ('Кроссовки «Азимут Бег»', 'Азимут', '38', 50, 71);
INSERT INTO public.stock_items VALUES ('Кроссовки «Азимут Бег»', 'Азимут', '38.5', 50, 72);
INSERT INTO public.stock_items VALUES ('Кроссовки «Азимут Бег»', 'Азимут', '39', 50, 73);
INSERT INTO public.stock_items VALUES ('Кроссовки «Азимут Бег»', 'Азимут', '39.5', 50, 74);
INSERT INTO public.stock_items VALUES ('Кроссовки «Азимут Бег»', 'Азимут', '40', 50, 75);
INSERT INTO public.stock_items VALUES ('Кроссовки «Азимут Бег»', 'Азимут', '41', 50, 76);
INSERT INTO public.stock_items VALUES ('Кроссовки', 'Топ-Топ', '41', 3, 77);
INSERT INTO public.stock_items VALUES ('Кроссовки', 'Топ-Топ', '42', 3, 78);
INSERT INTO public.stock_items VALUES ('Кроссовки', 'Топ-Топ', '44', 3, 79);
INSERT INTO public.stock_items VALUES ('Черные туфли в классическом стиле', 'Барбари', '40', 23, 80);
INSERT INTO public.stock_items VALUES ('Черные туфли в классическом стиле', 'Барбари', '41', 23, 81);
INSERT INTO public.stock_items VALUES ('Черные туфли в классическом стиле', 'Барбари', '43', 23, 82);
INSERT INTO public.stock_items VALUES ('Туфли мужские светлые классика демисезонные', 'Берестов', '42', 15, 83);
INSERT INTO public.stock_items VALUES ('Туфли мужские светлые классика демисезонные', 'Берестов', '43', 15, 84);
INSERT INTO public.stock_items VALUES ('Туфли мужские светлые классика демисезонные', 'Берестов', '44', 15, 85);
INSERT INTO public.stock_items VALUES ('Туфли из натуральной кожи', 'Берестов', '44', 3, 86);
INSERT INTO public.stock_items VALUES ('Ботинки мужские демисезонные', 'Барбари', '41', 1, 87);
INSERT INTO public.stock_items VALUES ('Ботинки мужские демисезонные', 'Барбари', '42', 1, 88);
INSERT INTO public.stock_items VALUES ('Ботинки черные из натуральной кожи', 'Кожевенные традиции', '42', 20, 89);
INSERT INTO public.stock_items VALUES ('Ботинки черные из натуральной кожи', 'Кожевенные традиции', '43', 20, 90);
INSERT INTO public.stock_items VALUES ('Ботинки зимние классические', 'Барбари', '41', 30, 91);
INSERT INTO public.stock_items VALUES ('Ботинки зимние классические', 'Барбари', '42', 30, 92);


--
-- TOC entry 4825 (class 0 OID 33948)
-- Dependencies: 221
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users VALUES ('Иванов', 'Иван', 'Сергеевич', 'isivanov', 'Администратор', 1);
INSERT INTO public.users VALUES ('Петров', 'Пётр', 'Алексеевич', 'papetrov', 'Менеджер', 2);
INSERT INTO public.users VALUES ('Сидорова', 'Анна', 'Дмитриевна', 'asidorova', 'Авторизованный пользователь', 3);
INSERT INTO public.users VALUES ('Кузнецова', 'Екатерина', 'Андреевна', 'ekuznetsova', 'Менеджер', 4);
INSERT INTO public.users VALUES ('Смирнов', 'Дмитрий', 'Владимирович', 'dsmirnov', 'Авторизованный пользователь', 5);
INSERT INTO public.users VALUES ('Попов', 'Алексей', 'Николаевич', 'apopov', 'Администратор', 6);
INSERT INTO public.users VALUES ('Васильева', 'Ольга', 'Игоревна', 'ovasileva', 'Авторизованный пользователь', 7);
INSERT INTO public.users VALUES ('Соколов', 'Павел', 'Викторович', 'psokolov', 'Менеджер', 8);
INSERT INTO public.users VALUES ('Михайлова', 'Татьяна', 'Юрьевна', 'tmikhailova', 'Авторизованный пользователь', 9);
INSERT INTO public.users VALUES ('Новикова', 'Наталья', 'Сергеевна', 'nnovikova', 'Менеджер', 10);
INSERT INTO public.users VALUES ('Фёдоров', 'Андрей', 'Максимович', 'afedorov', 'Администратор', 11);
INSERT INTO public.users VALUES ('Морозов', 'Сергей', 'Павлович', 'smorozov', 'Авторизованный пользователь', 12);
INSERT INTO public.users VALUES ('Волкова', 'Юлия', 'Александровна', 'jvolkova', 'Менеджер', 13);
INSERT INTO public.users VALUES ('Алексеев', 'Артём', 'Евгеньевич', 'aalekseev', 'Авторизованный пользователь', 14);
INSERT INTO public.users VALUES ('Лебедева', 'Ирина', 'Владимировна', 'ilebedeva', 'Авторизованный пользователь', 15);
INSERT INTO public.users VALUES ('Егоров', 'Никита', 'Денисович', 'negorov', 'Менеджер', 16);
INSERT INTO public.users VALUES ('Павлова', 'Елена', 'Петровна', 'epavlova', 'Авторизованный пользователь', 17);
INSERT INTO public.users VALUES ('Козлов', 'Роман', 'Олегович', 'rkozlov', 'Администратор', 18);
INSERT INTO public.users VALUES ('Степанова', 'Виктория', 'Романовна', 'vstepanova', 'Менеджер', 19);
INSERT INTO public.users VALUES ('Николаев', 'Владимир', 'Иванович', 'vnikolaev', 'Авторизованный пользователь', 20);
INSERT INTO public.users VALUES ('Иванов', 'Иван', 'Сергеевич', 'isivanov', 'Администратор', 21);
INSERT INTO public.users VALUES ('Петров', 'Пётр', 'Алексеевич', 'papetrov', 'Менеджер', 22);
INSERT INTO public.users VALUES ('Сидорова', 'Анна', 'Дмитриевна', 'asidorova', 'Авторизованный пользователь', 23);
INSERT INTO public.users VALUES ('Кузнецова', 'Екатерина', 'Андреевна', 'ekuznetsova', 'Менеджер', 24);
INSERT INTO public.users VALUES ('Смирнов', 'Дмитрий', 'Владимирович', 'dsmirnov', 'Авторизованный пользователь', 25);
INSERT INTO public.users VALUES ('Попов', 'Алексей', 'Николаевич', 'apopov', 'Администратор', 26);
INSERT INTO public.users VALUES ('Васильева', 'Ольга', 'Игоревна', 'ovasileva', 'Авторизованный пользователь', 27);
INSERT INTO public.users VALUES ('Соколов', 'Павел', 'Викторович', 'psokolov', 'Менеджер', 28);
INSERT INTO public.users VALUES ('Михайлова', 'Татьяна', 'Юрьевна', 'tmikhailova', 'Авторизованный пользователь', 29);
INSERT INTO public.users VALUES ('Новикова', 'Наталья', 'Сергеевна', 'nnovikova', 'Менеджер', 30);
INSERT INTO public.users VALUES ('Фёдоров', 'Андрей', 'Максимович', 'afedorov', 'Администратор', 31);
INSERT INTO public.users VALUES ('Морозов', 'Сергей', 'Павлович', 'smorozov', 'Авторизованный пользователь', 32);
INSERT INTO public.users VALUES ('Волкова', 'Юлия', 'Александровна', 'jvolkova', 'Менеджер', 33);
INSERT INTO public.users VALUES ('Алексеев', 'Артём', 'Евгеньевич', 'aalekseev', 'Авторизованный пользователь', 34);
INSERT INTO public.users VALUES ('Лебедева', 'Ирина', 'Владимировна', 'ilebedeva', 'Авторизованный пользователь', 35);
INSERT INTO public.users VALUES ('Егоров', 'Никита', 'Денисович', 'negorov', 'Менеджер', 36);
INSERT INTO public.users VALUES ('Павлова', 'Елена', 'Петровна', 'epavlova', 'Авторизованный пользователь', 37);
INSERT INTO public.users VALUES ('Козлов', 'Роман', 'Олегович', 'rkozlov', 'Администратор', 38);
INSERT INTO public.users VALUES ('Степанова', 'Виктория', 'Романовна', 'vstepanova', 'Менеджер', 39);
INSERT INTO public.users VALUES ('Николаев', 'Владимир', 'Иванович', 'vnikolaev', 'Авторизованный пользователь', 40);


--
-- TOC entry 4841 (class 0 OID 0)
-- Dependencies: 222
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.orders_id_seq', 30, true);


--
-- TOC entry 4842 (class 0 OID 0)
-- Dependencies: 223
-- Name: products_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.products_id_seq', 31, true);


--
-- TOC entry 4843 (class 0 OID 0)
-- Dependencies: 224
-- Name: sizes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.sizes_id_seq', 35, true);


--
-- TOC entry 4844 (class 0 OID 0)
-- Dependencies: 225
-- Name: stock_items_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.stock_items_id_seq', 92, true);


--
-- TOC entry 4845 (class 0 OID 0)
-- Dependencies: 226
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 40, true);


--
-- TOC entry 4667 (class 2606 OID 34006)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4669 (class 2606 OID 34016)
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (id);


--
-- TOC entry 4671 (class 2606 OID 34026)
-- Name: sizes sizes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sizes
    ADD CONSTRAINT sizes_pkey PRIMARY KEY (id);


--
-- TOC entry 4673 (class 2606 OID 34036)
-- Name: stock_items stock_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stock_items
    ADD CONSTRAINT stock_items_pkey PRIMARY KEY (id);


--
-- TOC entry 4675 (class 2606 OID 34046)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


-- Completed on 2026-12-02 22:08:40

--
-- PostgreSQL database dump complete
--

\unrestrict Pf656VdJXhEBsahIcfR2bSQjS3vfJDAsxxnGhkLef8izNwPXFK2e51Efu3u7yka

