create or replace package body "PKG_S2_MUZIEK"
AS
    PROCEDURE "EMPTY_TABLES_S2" IS
    BEGIN
        Execute Immediate 'alter table Persons DISABLE constraint PERSON_COUNTRY_FK';
        Execute Immediate 'alter table Performances DISABLE constraint EVENT_FK';
        Execute Immediate 'alter table Performances DISABLE constraint ARTISTS_ALBUMS_FK';
        Execute Immediate 'alter table Songs DISABLE constraint GENRE_SONG_FK';
        Execute Immediate 'alter table reviews DISABLE constraint PERSON_REVIEW_FK';
        Execute Immediate 'alter table reviews DISABLE constraint SONG_REVIEW_FK';
        Execute Immediate 'alter table Performances DISABLE constraint SONGS_PERFORMANCE_FK';
        Execute Immediate 'alter table Artists DISABLE constraint ARTIST_NAT_FK';

        EXECUTE IMMEDIATE 'truncate table PERSONS';
        EXECUTE IMMEDIATE 'truncate table PERFORMANCES';
        EXECUTE IMMEDIATE 'truncate table SONGS';
        EXECUTE IMMEDIATE 'truncate table GENRES';
        EXECUTE IMMEDIATE 'truncate table REVIEWS';
        EXECUTE IMMEDIATE 'truncate table ARTISTS';
        EXECUTE IMMEDIATE 'truncate table COUNTRIES';
        EXECUTE IMMEDIATE 'truncate table EVENTS';

        Execute Immediate 'alter table Persons ENABLE constraint PERSON_COUNTRY_FK';
        Execute Immediate 'alter table Performances ENABLE constraint EVENT_FK';
        Execute Immediate 'alter table Performances ENABLE constraint ARTISTS_ALBUMS_FK';
        Execute Immediate 'alter table Songs ENABLE constraint GENRE_SONG_FK';
        Execute Immediate 'alter table reviews ENABLE constraint PERSON_REVIEW_FK';
        Execute Immediate 'alter table reviews ENABLE constraint SONG_REVIEW_FK';
        Execute Immediate 'alter table Performances ENABLE constraint SONGS_PERFORMANCE_FK';
        Execute Immediate 'alter table Artists ENABLE constraint ARTIST_NAT_FK';
    END;

    --Lookup
    FUNCTION "LOOKUP_SONG"(p_title IN VARCHAR2) RETURN NUMBER IS
        v_song_id NUMBER;
    BEGIN
        SELECT SONG_ID
        INTO v_song_id
        FROM SONGS
        WHERE upper(TITLE) = upper(p_title);

        RETURN v_song_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION "LOOKUP_COUNTRY"(p_letter_code IN VARCHAR2) RETURN NUMBER IS
        v_country_id NUMBER;
    BEGIN
        SELECT COUNTRY_ID
        INTO v_country_id
        FROM COUNTRIES
        WHERE upper(LETTER_CODE) = upper(p_letter_code);

        RETURN v_country_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION "LOOKUP_PERSON"(p_email IN VARCHAR2) RETURN NUMBER IS
        v_person_id NUMBER;
    BEGIN
        SELECT PERSON_ID
        INTO v_person_id
        FROM PERSONS
        WHERE upper(EMAIL) = upper(p_email);
        RETURN v_person_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;

    FUNCTION "LOOKUP_GENRE"(p_genre_name IN VARCHAR2) RETURN NUMBER IS
        v_genre_id NUMBER;
    BEGIN
        SELECT GENRE_ID
        INTO v_genre_id
        FROM GENRES
        WHERE upper(NAME) = upper(p_genre_name);

        RETURN v_genre_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END;
    --ADD functions
    procedure "ADD_COUNTRY"(p_countryId IN NUMBER,
                            p_abbreviation in varchar2,
                            p_name in varchar2) IS
    BEGIN
        insert into COUNTRIES (COUNTRY_ID, LETTER_CODE, COUNTRY_NAME)
        values (p_countryId, p_abbreviation, p_name);
        COMMIT;
    END;

    procedure "ADD_GENRE"(p_genreName IN varchar) IS
    BEGIN
        insert into GENRES(NAME)
        values (p_genreName);
        commit;
    END;

    procedure "ADD_SONG"(p_title in varchar2,
                         p_releaseDate in date,
                         p_length in interval day to second,
                         p_genreName in varchar2,
                         p_bpm in number) IS
    BEGIN
        insert into SONGS(Title, releaseDate, length, genre_ID, bpm)
        values (p_title, p_releaseDate, p_length, LOOKUP_GENRE(p_genreName), p_bpm);
        commit;
    END;

    procedure "ADD_PERSON"(p_name in varchar,
                           p_birthday in date,
                           p_email in varchar,
                           p_countryAbv in varchar) is
    BEGIN
        insert into PERSONS(name, birthday, email, country_id)
        VALUES (p_name, p_birthday, p_email, LOOKUP_COUNTRY(p_countryAbv));
        commit;
    END;

    procedure "ADD_REVIEW"(p_songTitle in VARCHAR,
                           p_personEmail in VARCHAR,
                           p_score in number,
                           p_body in clob,
                           p_review_date in date) is
    begin
        insert into REVIEWS(song_id, person_id, score, body,REVIEW_DATE)
        values (LOOKUP_SONG(p_songTitle), LOOKUP_PERSON(p_personEmail), p_score, p_body, p_review_date);
        commit;
    end;

    procedure "FILL_COUNTRY" as
    begin
        ADD_COUNTRY(004, 'AF', 'Afghanistan');
        ADD_COUNTRY(008, 'AL', 'Albania');
        ADD_COUNTRY(010, 'AQ', 'Antarctica');
        ADD_COUNTRY(012, 'DZ', 'Algeria');
        ADD_COUNTRY(016, 'AS', 'American Samoa');
        ADD_COUNTRY(020, 'AD', 'Andorra');
        ADD_COUNTRY(024, 'AO', 'Angola');
        ADD_COUNTRY(028, 'AG', 'Antigua and Barbuda');
        ADD_COUNTRY(031, 'AZ', 'Azerbaijan');
        ADD_COUNTRY(032, 'AR', 'Argentina');
        ADD_COUNTRY(036, 'AU', 'Australia');
        ADD_COUNTRY(040, 'AT', 'Austria');
        ADD_COUNTRY(044, 'BS', 'Bahamas (the)');
        ADD_COUNTRY(048, 'BH', 'Bahrain');
        ADD_COUNTRY(050, 'BD', 'Bangladesh');
        ADD_COUNTRY(051, 'AM', 'Armenia');
        ADD_COUNTRY(052, 'BB', 'Barbados');
        ADD_COUNTRY(056, 'BE', 'Belgium');
        ADD_COUNTRY(060, 'BM', 'Bermuda');
        ADD_COUNTRY(064, 'BT', 'Bhutan');
        ADD_COUNTRY(068, 'BO', 'Bolivia (Plurinational State of)');
        ADD_COUNTRY(070, 'BA', 'Bosnia and Herzegovina');
        ADD_COUNTRY(072, 'BW', 'Botswana');
        ADD_COUNTRY(074, 'BV', 'Bouvet Island');
        ADD_COUNTRY(076, 'BR', 'Brazil');
        ADD_COUNTRY(084, 'BZ', 'Belize');
        ADD_COUNTRY(086, 'IO', 'British Indian Ocean Territory (the)');
        ADD_COUNTRY(090, 'SB', 'Solomon Islands');
        ADD_COUNTRY(092, 'VG', 'Virgin Islands (British)');
        ADD_COUNTRY(096, 'BN', 'Brunei Darussalam');
        ADD_COUNTRY(100, 'BG', 'Bulgaria');
        ADD_COUNTRY(104, 'MM', 'Myanmar');
        ADD_COUNTRY(108, 'BI', 'Burundi');
        ADD_COUNTRY(112, 'BY', 'Belarus');
        ADD_COUNTRY(116, 'KH', 'Cambodia');
        ADD_COUNTRY(120, 'CM', 'Cameroon');
        ADD_COUNTRY(124, 'CA', 'Canada');
        ADD_COUNTRY(132, 'CV', 'Cabo Verde');
        ADD_COUNTRY(136, 'KY', 'Cayman Islands (the)');
        ADD_COUNTRY(140, 'CF', 'Central African Republic (the)');
        ADD_COUNTRY(144, 'LK', 'Sri Lanka');
        ADD_COUNTRY(148, 'TD', 'Chad');
        ADD_COUNTRY(152, 'CL', 'Chile');
        ADD_COUNTRY(156, 'CN', 'China');
        ADD_COUNTRY(158, 'TW', 'Taiwan (Province of China)');
        ADD_COUNTRY(162, 'CX', 'Christmas Island');
        ADD_COUNTRY(166, 'CC', 'Cocos (Keeling) Islands (the)');
        ADD_COUNTRY(170, 'CO', 'Colombia');
        ADD_COUNTRY(174, 'KM', 'Comoros (the)');
        ADD_COUNTRY(175, 'YT', 'Mayotte');
        ADD_COUNTRY(178, 'CG', 'Congo (the)');
        ADD_COUNTRY(180, 'CD', 'Congo (the Democratic Republic of the)');
        ADD_COUNTRY(184, 'CK', 'Cook Islands (the)');
        ADD_COUNTRY(188, 'CR', 'Costa Rica');
        ADD_COUNTRY(191, 'HR', 'Croatia');
        ADD_COUNTRY(192, 'CU', 'Cuba');
        ADD_COUNTRY(196, 'CY', 'Cyprus');
        ADD_COUNTRY(203, 'CZ', 'Czechia');
        ADD_COUNTRY(204, 'BJ', 'Benin');
        ADD_COUNTRY(208, 'DK', 'Denmark');
        ADD_COUNTRY(212, 'DM', 'Dominica');
        ADD_COUNTRY(214, 'DO', 'Dominican Republic (the)');
        ADD_COUNTRY(218, 'EC', 'Ecuador');
        ADD_COUNTRY(222, 'SV', 'El Salvador');
        ADD_COUNTRY(226, 'GQ', 'Equatorial Guinea');
        ADD_COUNTRY(231, 'ET', 'Ethiopia');
        ADD_COUNTRY(232, 'ER', 'Eritrea');
        ADD_COUNTRY(233, 'EE', 'Estonia');
        ADD_COUNTRY(234, 'FO', 'Faroe Islands (the)');
        ADD_COUNTRY(238, 'FK', 'Falkland Islands (the) [Malvinas]');
        ADD_COUNTRY(239, 'GS', 'South Georgia and the South Sandwich Islands');
        ADD_COUNTRY(242, 'FJ', 'Fiji');
        ADD_COUNTRY(246, 'FI', 'Finland');
        ADD_COUNTRY(248, 'AX', 'Åland Islands');
        ADD_COUNTRY(250, 'FR', 'France');
        ADD_COUNTRY(254, 'GF', 'French Guiana');
        ADD_COUNTRY(258, 'PF', 'French Polynesia');
        ADD_COUNTRY(260, 'TF', 'French Southern Territories (the)');
        ADD_COUNTRY(262, 'DJ', 'Djibouti');
        ADD_COUNTRY(266, 'GA', 'Gabon');
        ADD_COUNTRY(268, 'GE', 'Georgia');
        ADD_COUNTRY(270, 'GM', 'Gambia (the)');
        ADD_COUNTRY(275, 'PS', 'Palestine, State of');
        ADD_COUNTRY(276, 'DE', 'Germany');
        ADD_COUNTRY(288, 'GH', 'Ghana');
        ADD_COUNTRY(292, 'GI', 'Gibraltar');
        ADD_COUNTRY(296, 'KI', 'Kiribati');
        ADD_COUNTRY(300, 'GR', 'Greece');
        ADD_COUNTRY(304, 'GL', 'Greenland');
        ADD_COUNTRY(308, 'GD', 'Grenada');
        ADD_COUNTRY(312, 'GP', 'Guadeloupe');
        ADD_COUNTRY(316, 'GU', 'Guam');
        ADD_COUNTRY(320, 'GT', 'Guatemala');
        ADD_COUNTRY(324, 'GN', 'Guinea');
        ADD_COUNTRY(328, 'GY', 'Guyana');
        ADD_COUNTRY(332, 'HT', 'Haiti');
        ADD_COUNTRY(334, 'HM', 'Heard Island and McDonald Islands');
        ADD_COUNTRY(336, 'VA', 'Holy See (the)');
        ADD_COUNTRY(340, 'HN', 'Honduras');
        ADD_COUNTRY(344, 'HK', 'Hong Kong');
        ADD_COUNTRY(348, 'HU', 'Hungary');
        ADD_COUNTRY(352, 'IS', 'Iceland');
        ADD_COUNTRY(356, 'IN', 'India');
        ADD_COUNTRY(360, 'ID', 'Indonesia');
        ADD_COUNTRY(364, 'IR', 'Iran (Islamic Republic of)');
        ADD_COUNTRY(368, 'IQ', 'Iraq');
        ADD_COUNTRY(372, 'IE', 'Ireland');
        ADD_COUNTRY(376, 'IL', 'Israel');
        ADD_COUNTRY(380, 'IT', 'Italy');
        ADD_COUNTRY(384, 'CI', 'Côte d''Ivoire');
        ADD_COUNTRY(388, 'JM', 'Jamaica');
        ADD_COUNTRY(392, 'JP', 'Japan');
        ADD_COUNTRY(398, 'KZ', 'Kazakhstan');
        ADD_COUNTRY(400, 'JO', 'Jordan');
        ADD_COUNTRY(404, 'KE', 'Kenya');
        ADD_COUNTRY(408, 'KP', 'Korea (the Democratic People''s Republic of)');
        ADD_COUNTRY(410, 'KR', 'Korea (the Republic of)');
        ADD_COUNTRY(414, 'KW', 'Kuwait');
        ADD_COUNTRY(417, 'KG', 'Kyrgyzstan');
        ADD_COUNTRY(418, 'LA', 'Lao People''s Democratic Republic (the)');
        ADD_COUNTRY(422, 'LB', 'Lebanon');
        ADD_COUNTRY(426, 'LS', 'Lesotho');
        ADD_COUNTRY(428, 'LV', 'Latvia');
        ADD_COUNTRY(430, 'LR', 'Liberia');
        ADD_COUNTRY(434, 'LY', 'Libya');
        ADD_COUNTRY(438, 'LI', 'Liechtenstein');
        ADD_COUNTRY(440, 'LT', 'Lithuania');
        ADD_COUNTRY(442, 'LU', 'Luxembourg');
        ADD_COUNTRY(446, 'MO', 'Macao');
        ADD_COUNTRY(450, 'MG', 'Madagascar');
        ADD_COUNTRY(454, 'MW', 'Malawi');
        ADD_COUNTRY(458, 'MY', 'Malaysia');
        ADD_COUNTRY(462, 'MV', 'Maldives');
        ADD_COUNTRY(466, 'ML', 'Mali');
        ADD_COUNTRY(470, 'MT', 'Malta');
        ADD_COUNTRY(474, 'MQ', 'Martinique');
        ADD_COUNTRY(478, 'MR', 'Mauritania');
        ADD_COUNTRY(480, 'MU', 'Mauritius');
        ADD_COUNTRY(484, 'MX', 'Mexico');
        ADD_COUNTRY(492, 'MC', 'Monaco');
        ADD_COUNTRY(496, 'MN', 'Mongolia');
        ADD_COUNTRY(498, 'MD', 'Moldova (the Republic of)');
        ADD_COUNTRY(499, 'ME', 'Montenegro');
        ADD_COUNTRY(500, 'MS', 'Montserrat');
        ADD_COUNTRY(504, 'MA', 'Morocco');
        ADD_COUNTRY(508, 'MZ', 'Mozambique');
        ADD_COUNTRY(512, 'OM', 'Oman');
        ADD_COUNTRY(516, 'NA', 'Namibia');
        ADD_COUNTRY(520, 'NR', 'Nauru');
        ADD_COUNTRY(524, 'NP', 'Nepal');
        ADD_COUNTRY(528, 'NL', 'Netherlands (the)');
        ADD_COUNTRY(531, 'CW', 'Curaçao');
        ADD_COUNTRY(533, 'AW', 'Aruba');
        ADD_COUNTRY(534, 'SX', 'Sint Maarten (Dutch part)');
        ADD_COUNTRY(535, 'BQ', 'Bonaire, Sint Eustatius and Saba');
        ADD_COUNTRY(540, 'NC', 'New Caledonia');
        ADD_COUNTRY(548, 'VU', 'Vanuatu');
        ADD_COUNTRY(554, 'NZ', 'New Zealand');
        ADD_COUNTRY(558, 'NI', 'Nicaragua');
        ADD_COUNTRY(562, 'NE', 'Niger (the)');
        ADD_COUNTRY(566, 'NG', 'Nigeria');
        ADD_COUNTRY(570, 'NU', 'Niue');
        ADD_COUNTRY(574, 'NF', 'Norfolk Island');
        ADD_COUNTRY(578, 'NO', 'Norway');
        ADD_COUNTRY(580, 'MP', 'Northern Mariana Islands (the)');
        ADD_COUNTRY(581, 'UM', 'United States Minor Outlying Islands (the)');
        ADD_COUNTRY(583, 'FM', 'Micronesia (Federated States of)');
        ADD_COUNTRY(584, 'MH', 'Marshall Islands (the)');
        ADD_COUNTRY(585, 'PW', 'Palau');
        ADD_COUNTRY(586, 'PK', 'Pakistan');
        ADD_COUNTRY(591, 'PA', 'Panama');
        ADD_COUNTRY(598, 'PG', 'Papua New Guinea');
        ADD_COUNTRY(600, 'PY', 'Paraguay');
        ADD_COUNTRY(604, 'PE', 'Peru');
        ADD_COUNTRY(608, 'PH', 'Philippines (the)');
        ADD_COUNTRY(612, 'PN', 'Pitcairn');
        ADD_COUNTRY(616, 'PL', 'Poland');
        ADD_COUNTRY(620, 'PT', 'Portugal');
        ADD_COUNTRY(624, 'GW', 'Guinea-Bissau');
        ADD_COUNTRY(626, 'TL', 'Timor-Leste');
        ADD_COUNTRY(630, 'PR', 'Puerto Rico');
        ADD_COUNTRY(634, 'QA', 'Qatar');
        ADD_COUNTRY(638, 'RE', 'Réunion');
        ADD_COUNTRY(642, 'RO', 'Romania');
        ADD_COUNTRY(643, 'RU', 'Russian Federation (the)');
        ADD_COUNTRY(646, 'RW', 'Rwanda');
        ADD_COUNTRY(652, 'BL', 'Saint Barthélemy');
        ADD_COUNTRY(654, 'SH', 'Saint Helena, Ascension and Tristan da Cunha');
        ADD_COUNTRY(659, 'KN', 'Saint Kitts and Nevis');
        ADD_COUNTRY(660, 'AI', 'Anguilla');
        ADD_COUNTRY(662, 'LC', 'Saint Lucia');
        ADD_COUNTRY(663, 'MF', 'Saint Martin (French part)');
        ADD_COUNTRY(666, 'PM', 'Saint Pierre and Miquelon');
        ADD_COUNTRY(670, 'VC', 'Saint Vincent and the Grenadines');
        ADD_COUNTRY(674, 'SM', 'San Marino');
        ADD_COUNTRY(678, 'ST', 'Sao Tome and Principe');
        ADD_COUNTRY(682, 'SA', 'Saudi Arabia');
        ADD_COUNTRY(686, 'SN', 'Senegal');
        ADD_COUNTRY(688, 'RS', 'Serbia');
        ADD_COUNTRY(690, 'SC', 'Seychelles');
        ADD_COUNTRY(694, 'SL', 'Sierra Leone');
        ADD_COUNTRY(702, 'SG', 'Singapore');
        ADD_COUNTRY(703, 'SK', 'Slovakia');
        ADD_COUNTRY(704, 'VN', 'Viet Nam');
        ADD_COUNTRY(705, 'SI', 'Slovenia');
        ADD_COUNTRY(706, 'SO', 'Somalia');
        ADD_COUNTRY(710, 'ZA', 'South Africa');
        ADD_COUNTRY(716, 'ZW', 'Zimbabwe');
        ADD_COUNTRY(724, 'ES', 'Spain');
        ADD_COUNTRY(728, 'SS', 'South Sudan');
        ADD_COUNTRY(729, 'SD', 'Sudan (the)');
        ADD_COUNTRY(732, 'EH', 'Western Sahara');
        ADD_COUNTRY(740, 'SR', 'Suriname');
        ADD_COUNTRY(744, 'SJ', 'Svalbard and Jan Mayen');
        ADD_COUNTRY(748, 'SZ', 'Eswatini');
        ADD_COUNTRY(752, 'SE', 'Sweden');
        ADD_COUNTRY(756, 'CH', 'Switzerland');
        ADD_COUNTRY(760, 'SY', 'Syrian Arab Republic');
        ADD_COUNTRY(762, 'TJ', 'Tajikistan');
        ADD_COUNTRY(764, 'TH', 'Thailand');
        ADD_COUNTRY(768, 'TG', 'Togo');
        ADD_COUNTRY(772, 'TK', 'Tokelau');
        ADD_COUNTRY(776, 'TO', 'Tonga');
        ADD_COUNTRY(780, 'TT', 'Trinidad and Tobago');
        ADD_COUNTRY(784, 'AE', 'United Arab Emirates (the)');
        ADD_COUNTRY(788, 'TN', 'Tunisia');
        ADD_COUNTRY(792, 'TR', 'Turkey');
        ADD_COUNTRY(795, 'TM', 'Turkmenistan');
        ADD_COUNTRY(796, 'TC', 'Turks and Caicos Islands (the)');
        ADD_COUNTRY(798, 'TV', 'Tuvalu');
        ADD_COUNTRY(800, 'UG', 'Uganda');
        ADD_COUNTRY(804, 'UA', 'Ukraine');
        ADD_COUNTRY(807, 'MK', 'Republic of North Macedonia');
        ADD_COUNTRY(818, 'EG', 'Egypt');
        ADD_COUNTRY(826, 'GB', 'United Kingdom of Great Britain and Northern Ireland (the)');
        ADD_COUNTRY(831, 'GG', 'Guernsey');
        ADD_COUNTRY(832, 'JE', 'Jersey');
        ADD_COUNTRY(833, 'IM', 'Isle of Man');
        ADD_COUNTRY(834, 'TZ', 'Tanzania, United Republic of');
        ADD_COUNTRY(840, 'US', 'United States of America (the)');
        ADD_COUNTRY(850, 'VI', 'Virgin Islands (U.S.)');
        ADD_COUNTRY(854, 'BF', 'Burkina Faso');
        ADD_COUNTRY(858, 'UY', 'Uruguay');
        ADD_COUNTRY(860, 'UZ', 'Uzbekistan');
        ADD_COUNTRY(862, 'VE', 'Venezuela (Bolivarian Republic of)');
        ADD_COUNTRY(876, 'WF', 'Wallis and Futuna');
        ADD_COUNTRY(882, 'WS', 'Samoa');
        ADD_COUNTRY(887, 'YE', 'Yemen');
        ADD_COUNTRY(894, 'ZM', 'Zambia');
    end;

    PROCEDURE "BEWIJS_MILESTONE_M4_S1" IS
    BEGIN
        --fill country
        FILL_COUNTRY();
        --fill genre
        ADD_GENRE('Pop');
        ADD_GENRE('Rock');
        ADD_GENRE('Hip Hop');
        ADD_GENRE('Jazz');
        ADD_GENRE('Electronic');
        --add song
        ADD_SONG('Dance with me',
                 TO_DATE('2022-01-01', 'YYYY-MM-DD'),
                 interval '0 00:03:15' day to second,
                 'Pop',
                 150);
        ADD_SONG('Blackout',
                 TO_DATE('2020-02-15', 'YYYY-MM-DD'),
                 interval '0 00:03:15' day to second,
                 'Rock',
                 200);
        ADD_SONG('Cherry blossoms',
                 TO_DATE('2000-03-20', 'YYYY-MM-DD'),
                 interval '0 00:05:30' day to second,
                 'Hip Hop',
                 300);
        ADD_SONG('as it was',
                 TO_DATE('2023-09-15', 'YYYY-MM-DD'),
                 interval '0 00:02:55' day to second,
                 'Rock',
                 20);
        ADD_SONG('Babydoll',
                 TO_DATE('2015-04-05', 'YYYY-MM-DD'),
                 interval '0 00:01:50' day to second,
                 'Rock',
                 600);

        --add person
        ADD_PERSON('jhon',
                   TO_DATE('1985-08-10', 'YYYY-MM-DD'),
                   'jhon@example.com',
                   'BE');
        ADD_PERSON('Mike',
                   TO_DATE('1980-04-10', 'YYYY-MM-DD'),
                   'mike@example.com',
                   'DE');
        ADD_PERSON('Amelie',
                   TO_DATE('2022-03-20', 'YYYY-MM-DD'),
                   'amelie@example.com',
                   'FR');
        ADD_PERSON('bilal',
                   TO_DATE('2001-08-10', 'YYYY-MM-DD'),
                   'bilal@example.com',
                   'BE');
        ADD_PERSON('Domenique',
                   TO_DATE('1985-08-10', 'YYYY-MM-DD'),
                   'Domenique@example.com',
                   'NL');
        --add review
        ADD_REVIEW(
                'Babydoll',
                'Domenique@example.com',
                5.6,
                'pretty meh',
                TO_DATE('2023-02-02', 'YYYY-MM-DD'));
        ADD_REVIEW(
                'Dance with me',
                'amelie@example.com',
                9,
                'very good song',
                TO_DATE('2023-04-02', 'YYYY-MM-DD'));
        ADD_REVIEW(
                'Dance with me',
                'Domenique@example.com',
                9,
                'pretty gud',
                TO_DATE('2022-04-02', 'YYYY-MM-DD'));
        ADD_REVIEW(
                'Dance with me',
                'jhon@example.com',
                10,
                'omg my fav',
                TO_DATE('2022-04-02', 'YYYY-MM-DD'));
        ADD_REVIEW(
                'as it was',
                'jhon@example.com',
                8,
                'its pretty fire but can be more catchy',
                TO_DATE('2022-09-02', 'YYYY-MM-DD'));
    END;

END PKG_S2_MUZIEK;