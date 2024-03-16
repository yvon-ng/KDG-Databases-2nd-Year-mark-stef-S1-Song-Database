--country https://www.iban.com/country-codes
INSERT INTO Country (COUNTRY_ID, LETTER_CODE, COUNTRY_NAME)
WITH names AS (SELECT 004 AS code, 'AF' AS abbreviation, 'Afghanistan' AS name
               FROM dual
               UNION ALL
               SELECT 008, 'AL', 'Albania'
               FROM dual
               UNION ALL
               SELECT 010, 'AQ', 'Antarctica'
               FROM dual
               UNION ALL
               SELECT 012, 'DZ', 'Algeria'
               FROM dual
               UNION ALL
               SELECT 016, 'AS', 'American Samoa'
               FROM dual
               UNION ALL
               SELECT 020, 'AD', 'Andorra'
               FROM dual
               UNION ALL
               SELECT 024, 'AO', 'Angola'
               FROM dual
               UNION ALL
               SELECT 028, 'AG', 'Antigua and Barbuda'
               FROM dual
               UNION ALL
               SELECT 031, 'AZ', 'Azerbaijan'
               FROM dual
               UNION ALL
               SELECT 032, 'AR', 'Argentina'
               FROM dual
               UNION ALL
               SELECT 036, 'AU', 'Australia'
               FROM dual
               UNION ALL
               SELECT 040, 'AT', 'Austria'
               FROM dual
               UNION ALL
               SELECT 044, 'BS', 'Bahamas (the)'
               FROM dual
               UNION ALL
               SELECT 048, 'BH', 'Bahrain'
               FROM dual
               UNION ALL
               SELECT 050, 'BD', 'Bangladesh'
               FROM dual
               UNION ALL
               SELECT 051, 'AM', 'Armenia'
               FROM dual
               UNION ALL
               SELECT 052, 'BB', 'Barbados'
               FROM dual
               UNION ALL
               SELECT 056, 'BE', 'Belgium'
               FROM dual
               UNION ALL
               SELECT 060, 'BM', 'Bermuda'
               FROM dual
               UNION ALL
               SELECT 064, 'BT', 'Bhutan'
               FROM dual
               UNION ALL
               SELECT 068, 'BO', 'Bolivia (Plurinational State of)'
               FROM dual
               UNION ALL
               SELECT 070, 'BA', 'Bosnia and Herzegovina'
               FROM dual
               UNION ALL
               SELECT 072, 'BW', 'Botswana'
               FROM dual
               UNION ALL
               SELECT 074, 'BV', 'Bouvet Island'
               FROM dual
               UNION ALL
               SELECT 076, 'BR', 'Brazil'
               FROM dual
               UNION ALL
               SELECT 084, 'BZ', 'Belize'
               FROM dual
               UNION ALL
               SELECT 086, 'IO', 'British Indian Ocean Territory (the)'
               FROM dual
               UNION ALL
               SELECT 090, 'SB', 'Solomon Islands'
               FROM dual
               UNION ALL
               SELECT 092, 'VG', 'Virgin Islands (British)'
               FROM dual
               UNION ALL
               SELECT 096, 'BN', 'Brunei Darussalam'
               FROM dual
               UNION ALL
               SELECT 100, 'BG', 'Bulgaria'
               FROM dual
               UNION ALL
               SELECT 104, 'MM', 'Myanmar'
               FROM dual
               UNION ALL
               SELECT 108, 'BI', 'Burundi'
               FROM dual
               UNION ALL
               SELECT 112, 'BY', 'Belarus'
               FROM dual
               UNION ALL
               SELECT 116, 'KH', 'Cambodia'
               FROM dual
               UNION ALL
               SELECT 120, 'CM', 'Cameroon'
               FROM dual
               UNION ALL
               SELECT 124, 'CA', 'Canada'
               FROM dual
               UNION ALL
               SELECT 132, 'CV', 'Cabo Verde'
               FROM dual
               UNION ALL
               SELECT 136, 'KY', 'Cayman Islands (the)'
               FROM dual
               UNION ALL
               SELECT 140, 'CF', 'Central African Republic (the)'
               FROM dual
               UNION ALL
               SELECT 144, 'LK', 'Sri Lanka'
               FROM dual
               UNION ALL
               SELECT 148, 'TD', 'Chad'
               FROM dual
               UNION ALL
               SELECT 152, 'CL', 'Chile'
               FROM dual
               UNION ALL
               SELECT 156, 'CN', 'China'
               FROM dual
               UNION ALL
               SELECT 158, 'TW', 'Taiwan (Province of China)'
               FROM dual
               UNION ALL
               SELECT 162, 'CX', 'Christmas Island'
               FROM dual
               UNION ALL
               SELECT 166, 'CC', 'Cocos (Keeling) Islands (the)'
               FROM dual
               UNION ALL
               SELECT 170, 'CO', 'Colombia'
               FROM dual
               UNION ALL
               SELECT 174, 'KM', 'Comoros (the)'
               FROM dual
               UNION ALL
               SELECT 175, 'YT', 'Mayotte'
               FROM dual
               UNION ALL
               SELECT 178, 'CG', 'Congo (the)'
               FROM dual
               UNION ALL
               SELECT 180, 'CD', 'Congo (the Democratic Republic of the)'
               FROM dual
               UNION ALL
               SELECT 184, 'CK', 'Cook Islands (the)'
               FROM dual
               UNION ALL
               SELECT 188, 'CR', 'Costa Rica'
               FROM dual
               UNION ALL
               SELECT 191, 'HR', 'Croatia'
               FROM dual
               UNION ALL
               SELECT 192, 'CU', 'Cuba'
               FROM dual
               UNION ALL
               SELECT 196, 'CY', 'Cyprus'
               FROM dual
               UNION ALL
               SELECT 203, 'CZ', 'Czechia'
               FROM dual
               UNION ALL
               SELECT 204, 'BJ', 'Benin'
               FROM dual
               UNION ALL
               SELECT 208, 'DK', 'Denmark'
               FROM dual
               UNION ALL
               SELECT 212, 'DM', 'Dominica'
               FROM dual
               UNION ALL
               SELECT 214, 'DO', 'Dominican Republic (the)'
               FROM dual
               UNION ALL
               SELECT 218, 'EC', 'Ecuador'
               FROM dual
               UNION ALL
               SELECT 222, 'SV', 'El Salvador'
               FROM dual
               UNION ALL
               SELECT 226, 'GQ', 'Equatorial Guinea'
               FROM dual
               UNION ALL
               SELECT 231, 'ET', 'Ethiopia'
               FROM dual
               UNION ALL
               SELECT 232, 'ER', 'Eritrea'
               FROM dual
               UNION ALL
               SELECT 233, 'EE', 'Estonia'
               FROM dual
               UNION ALL
               SELECT 234, 'FO', 'Faroe Islands (the)'
               FROM dual
               UNION ALL
               SELECT 238, 'FK', 'Falkland Islands (the) [Malvinas]'
               FROM dual
               UNION ALL
               SELECT 239, 'GS', 'South Georgia and the South Sandwich Islands'
               FROM dual
               UNION ALL
               SELECT 242, 'FJ', 'Fiji'
               FROM dual
               UNION ALL
               SELECT 246, 'FI', 'Finland'
               FROM dual
               UNION ALL
               SELECT 248, 'AX', 'Åland Islands'
               FROM dual
               UNION ALL
               SELECT 250, 'FR', 'France'
               FROM dual
               UNION ALL
               SELECT 254, 'GF', 'French Guiana'
               FROM dual
               UNION ALL
               SELECT 258, 'PF', 'French Polynesia'
               FROM dual
               UNION ALL
               SELECT 260, 'TF', 'French Southern Territories (the)'
               FROM dual
               UNION ALL
               SELECT 262, 'DJ', 'Djibouti'
               FROM dual
               UNION ALL
               SELECT 266, 'GA', 'Gabon'
               FROM dual
               UNION ALL
               SELECT 268, 'GE', 'Georgia'
               FROM dual
               UNION ALL
               SELECT 270, 'GM', 'Gambia (the)'
               FROM dual
               UNION ALL
               SELECT 275, 'PS', 'Palestine, State of'
               FROM dual
               UNION ALL
               SELECT 276, 'DE', 'Germany'
               FROM dual
               UNION ALL
               SELECT 288, 'GH', 'Ghana'
               FROM dual
               UNION ALL
               SELECT 292, 'GI', 'Gibraltar'
               FROM dual
               UNION ALL
               SELECT 296, 'KI', 'Kiribati'
               FROM dual
               UNION ALL
               SELECT 300, 'GR', 'Greece'
               FROM dual
               UNION ALL
               SELECT 304, 'GL', 'Greenland'
               FROM dual
               UNION ALL
               SELECT 308, 'GD', 'Grenada'
               FROM dual
               UNION ALL
               SELECT 312, 'GP', 'Guadeloupe'
               FROM dual
               UNION ALL
               SELECT 316, 'GU', 'Guam'
               FROM dual
               UNION ALL
               SELECT 320, 'GT', 'Guatemala'
               FROM dual
               UNION ALL
               SELECT 324, 'GN', 'Guinea'
               FROM dual
               UNION ALL
               SELECT 328, 'GY', 'Guyana'
               FROM dual
               UNION ALL
               SELECT 332, 'HT', 'Haiti'
               FROM dual
               UNION ALL
               SELECT 334, 'HM', 'Heard Island and McDonald Islands'
               FROM dual
               UNION ALL
               SELECT 336, 'VA', 'Holy See (the)'
               FROM dual
               UNION ALL
               SELECT 340, 'HN', 'Honduras'
               FROM dual
               UNION ALL
               SELECT 344, 'HK', 'Hong Kong'
               FROM dual
               UNION ALL
               SELECT 348, 'HU', 'Hungary'
               FROM dual
               UNION ALL
               SELECT 352, 'IS', 'Iceland'
               FROM dual
               UNION ALL
               SELECT 356, 'IN', 'India'
               FROM dual
               UNION ALL
               SELECT 360, 'ID', 'Indonesia'
               FROM dual
               UNION ALL
               SELECT 364, 'IR', 'Iran (Islamic Republic of)'
               FROM dual
               UNION ALL
               SELECT 368, 'IQ', 'Iraq'
               FROM dual
               UNION ALL
               SELECT 372, 'IE', 'Ireland'
               FROM dual
               UNION ALL
               SELECT 376, 'IL', 'Israel'
               FROM dual
               UNION ALL
               SELECT 380, 'IT', 'Italy'
               FROM dual
               UNION ALL
               SELECT 384, 'CI', 'Côte d''Ivoire'
               FROM dual
               UNION ALL
               SELECT 388, 'JM', 'Jamaica'
               FROM dual
               UNION ALL
               SELECT 392, 'JP', 'Japan'
               FROM dual
               UNION ALL
               SELECT 398, 'KZ', 'Kazakhstan'
               FROM dual
               UNION ALL
               SELECT 400, 'JO', 'Jordan'
               FROM dual
               UNION ALL
               SELECT 404, 'KE', 'Kenya'
               FROM dual
               UNION ALL
               SELECT 408, 'KP', 'Korea (the Democratic People''s Republic of)'
               FROM dual
               UNION ALL
               SELECT 410, 'KR', 'Korea (the Republic of)'
               FROM dual
               UNION ALL
               SELECT 414, 'KW', 'Kuwait'
               FROM dual
               UNION ALL
               SELECT 417, 'KG', 'Kyrgyzstan'
               FROM dual
               UNION ALL
               SELECT 418, 'LA', 'Lao People''s Democratic Republic (the)'
               FROM dual
               UNION ALL
               SELECT 422, 'LB', 'Lebanon'
               FROM dual
               UNION ALL
               SELECT 426, 'LS', 'Lesotho'
               FROM dual
               UNION ALL
               SELECT 428, 'LV', 'Latvia'
               FROM dual
               UNION ALL
               SELECT 430, 'LR', 'Liberia'
               FROM dual
               UNION ALL
               SELECT 434, 'LY', 'Libya'
               FROM dual
               UNION ALL
               SELECT 438, 'LI', 'Liechtenstein'
               FROM dual
               UNION ALL
               SELECT 440, 'LT', 'Lithuania'
               FROM dual
               UNION ALL
               SELECT 442, 'LU', 'Luxembourg'
               FROM dual
               UNION ALL
               SELECT 446, 'MO', 'Macao'
               FROM dual
               UNION ALL
               SELECT 450, 'MG', 'Madagascar'
               FROM dual
               UNION ALL
               SELECT 454, 'MW', 'Malawi'
               FROM dual
               UNION ALL
               SELECT 458, 'MY', 'Malaysia'
               FROM dual
               UNION ALL
               SELECT 462, 'MV', 'Maldives'
               FROM dual
               UNION ALL
               SELECT 466, 'ML', 'Mali'
               FROM dual
               UNION ALL
               SELECT 470, 'MT', 'Malta'
               FROM dual
               UNION ALL
               SELECT 474, 'MQ', 'Martinique'
               FROM dual
               UNION ALL
               SELECT 478, 'MR', 'Mauritania'
               FROM dual
               UNION ALL
               SELECT 480, 'MU', 'Mauritius'
               FROM dual
               UNION ALL
               SELECT 484, 'MX', 'Mexico'
               FROM dual
               UNION ALL
               SELECT 492, 'MC', 'Monaco'
               FROM dual
               UNION ALL
               SELECT 496, 'MN', 'Mongolia'
               FROM dual
               UNION ALL
               SELECT 498, 'MD', 'Moldova (the Republic of)'
               FROM dual
               UNION ALL
               SELECT 499, 'ME', 'Montenegro'
               FROM dual
               UNION ALL
               SELECT 500, 'MS', 'Montserrat'
               FROM dual
               UNION ALL
               SELECT 504, 'MA', 'Morocco'
               FROM dual
               UNION ALL
               SELECT 508, 'MZ', 'Mozambique'
               FROM dual
               UNION ALL
               SELECT 512, 'OM', 'Oman'
               FROM dual
               UNION ALL
               SELECT 516, 'NA', 'Namibia'
               FROM dual
               UNION ALL
               SELECT 520, 'NR', 'Nauru'
               FROM dual
               UNION ALL
               SELECT 524, 'NP', 'Nepal'
               FROM dual
               UNION ALL
               SELECT 528, 'NL', 'Netherlands (the)'
               FROM dual
               UNION ALL
               SELECT 531, 'CW', 'Curaçao'
               FROM dual
               UNION ALL
               SELECT 533, 'AW', 'Aruba'
               FROM dual
               UNION ALL
               SELECT 534, 'SX', 'Sint Maarten (Dutch part)'
               FROM dual
               UNION ALL
               SELECT 535, 'BQ', 'Bonaire, Sint Eustatius and Saba'
               FROM dual
               UNION ALL
               SELECT 540, 'NC', 'New Caledonia'
               FROM dual
               UNION ALL
               SELECT 548, 'VU', 'Vanuatu'
               FROM dual
               UNION ALL
               SELECT 554, 'NZ', 'New Zealand'
               FROM dual
               UNION ALL
               SELECT 558, 'NI', 'Nicaragua'
               FROM dual
               UNION ALL
               SELECT 562, 'NE', 'Niger (the)'
               FROM dual
               UNION ALL
               SELECT 566, 'NG', 'Nigeria'
               FROM dual
               UNION ALL
               SELECT 570, 'NU', 'Niue'
               FROM dual
               UNION ALL
               SELECT 574, 'NF', 'Norfolk Island'
               FROM dual
               UNION ALL
               SELECT 578, 'NO', 'Norway'
               FROM dual
               UNION ALL
               SELECT 580, 'MP', 'Northern Mariana Islands (the)'
               FROM dual
               UNION ALL
               SELECT 581, 'UM', 'United States Minor Outlying Islands (the)'
               FROM dual
               UNION ALL
               SELECT 583, 'FM', 'Micronesia (Federated States of)'
               FROM dual
               UNION ALL
               SELECT 584, 'MH', 'Marshall Islands (the)'
               FROM dual
               UNION ALL
               SELECT 585, 'PW', 'Palau'
               FROM dual
               UNION ALL
               SELECT 586, 'PK', 'Pakistan'
               FROM dual
               UNION ALL
               SELECT 591, 'PA', 'Panama'
               FROM dual
               UNION ALL
               SELECT 598, 'PG', 'Papua New Guinea'
               FROM dual
               UNION ALL
               SELECT 600, 'PY', 'Paraguay'
               FROM dual
               UNION ALL
               SELECT 604, 'PE', 'Peru'
               FROM dual
               UNION ALL
               SELECT 608, 'PH', 'Philippines (the)'
               FROM dual
               UNION ALL
               SELECT 612, 'PN', 'Pitcairn'
               FROM dual
               UNION ALL
               SELECT 616, 'PL', 'Poland'
               FROM dual
               UNION ALL
               SELECT 620, 'PT', 'Portugal'
               FROM dual
               UNION ALL
               SELECT 624, 'GW', 'Guinea-Bissau'
               FROM dual
               UNION ALL
               SELECT 626, 'TL', 'Timor-Leste'
               FROM dual
               UNION ALL
               SELECT 630, 'PR', 'Puerto Rico'
               FROM dual
               UNION ALL
               SELECT 634, 'QA', 'Qatar'
               FROM dual
               UNION ALL
               SELECT 638, 'RE', 'Réunion'
               FROM dual
               UNION ALL
               SELECT 642, 'RO', 'Romania'
               FROM dual
               UNION ALL
               SELECT 643, 'RU', 'Russian Federation (the)'
               FROM dual
               UNION ALL
               SELECT 646, 'RW', 'Rwanda'
               FROM dual
               UNION ALL
               SELECT 652, 'BL', 'Saint Barthélemy'
               FROM dual
               UNION ALL
               SELECT 654, 'SH', 'Saint Helena, Ascension and Tristan da Cunha'
               FROM dual
               UNION ALL
               SELECT 659, 'KN', 'Saint Kitts and Nevis'
               FROM dual
               UNION ALL
               SELECT 660, 'AI', 'Anguilla'
               FROM dual
               UNION ALL
               SELECT 662, 'LC', 'Saint Lucia'
               FROM dual
               UNION ALL
               SELECT 663, 'MF', 'Saint Martin (French part)'
               FROM dual
               UNION ALL
               SELECT 666, 'PM', 'Saint Pierre and Miquelon'
               FROM dual
               UNION ALL
               SELECT 670, 'VC', 'Saint Vincent and the Grenadines'
               FROM dual
               UNION ALL
               SELECT 674, 'SM', 'San Marino'
               FROM dual
               UNION ALL
               SELECT 678, 'ST', 'Sao Tome and Principe'
               FROM dual
               UNION ALL
               SELECT 682, 'SA', 'Saudi Arabia'
               FROM dual
               UNION ALL
               SELECT 686, 'SN', 'Senegal'
               FROM dual
               UNION ALL
               SELECT 688, 'RS', 'Serbia'
               FROM dual
               UNION ALL
               SELECT 690, 'SC', 'Seychelles'
               FROM dual
               UNION ALL
               SELECT 694, 'SL', 'Sierra Leone'
               FROM dual
               UNION ALL
               SELECT 702, 'SG', 'Singapore'
               FROM dual
               UNION ALL
               SELECT 703, 'SK', 'Slovakia'
               FROM dual
               UNION ALL
               SELECT 704, 'VN', 'Viet Nam'
               FROM dual
               UNION ALL
               SELECT 705, 'SI', 'Slovenia'
               FROM dual
               UNION ALL
               SELECT 706, 'SO', 'Somalia'
               FROM dual
               UNION ALL
               SELECT 710, 'ZA', 'South Africa'
               FROM dual
               UNION ALL
               SELECT 716, 'ZW', 'Zimbabwe'
               FROM dual
               UNION ALL
               SELECT 724, 'ES', 'Spain'
               FROM dual
               UNION ALL
               SELECT 728, 'SS', 'South Sudan'
               FROM dual
               UNION ALL
               SELECT 729, 'SD', 'Sudan (the)'
               FROM dual
               UNION ALL
               SELECT 732, 'EH', 'Western Sahara'
               FROM dual
               UNION ALL
               SELECT 740, 'SR', 'Suriname'
               FROM dual
               UNION ALL
               SELECT 744, 'SJ', 'Svalbard and Jan Mayen'
               FROM dual
               UNION ALL
               SELECT 748, 'SZ', 'Eswatini'
               FROM dual
               UNION ALL
               SELECT 752, 'SE', 'Sweden'
               FROM dual
               UNION ALL
               SELECT 756, 'CH', 'Switzerland'
               FROM dual
               UNION ALL
               SELECT 760, 'SY', 'Syrian Arab Republic'
               FROM dual
               UNION ALL
               SELECT 762, 'TJ', 'Tajikistan'
               FROM dual
               UNION ALL
               SELECT 764, 'TH', 'Thailand'
               FROM dual
               UNION ALL
               SELECT 768, 'TG', 'Togo'
               FROM dual
               UNION ALL
               SELECT 772, 'TK', 'Tokelau'
               FROM dual
               UNION ALL
               SELECT 776, 'TO', 'Tonga'
               FROM dual
               UNION ALL
               SELECT 780, 'TT', 'Trinidad and Tobago'
               FROM dual
               UNION ALL
               SELECT 784, 'AE', 'United Arab Emirates (the)'
               FROM dual
               UNION ALL
               SELECT 788, 'TN', 'Tunisia'
               FROM dual
               UNION ALL
               SELECT 792, 'TR', 'Turkey'
               FROM dual
               UNION ALL
               SELECT 795, 'TM', 'Turkmenistan'
               FROM dual
               UNION ALL
               SELECT 796, 'TC', 'Turks and Caicos Islands (the)'
               FROM dual
               UNION ALL
               SELECT 798, 'TV', 'Tuvalu'
               FROM dual
               UNION ALL
               SELECT 800, 'UG', 'Uganda'
               FROM dual
               UNION ALL
               SELECT 804, 'UA', 'Ukraine'
               FROM dual
               UNION ALL
               SELECT 807, 'MK', 'Republic of North Macedonia'
               FROM dual
               UNION ALL
               SELECT 818, 'EG', 'Egypt'
               FROM dual
               UNION ALL
               SELECT 826, 'GB', 'United Kingdom of Great Britain and Northern Ireland (the)'
               FROM dual
               UNION ALL
               SELECT 831, 'GG', 'Guernsey'
               FROM dual
               UNION ALL
               SELECT 832, 'JE', 'Jersey'
               FROM dual
               UNION ALL
               SELECT 833, 'IM', 'Isle of Man'
               FROM dual
               UNION ALL
               SELECT 834, 'TZ', 'Tanzania, United Republic of'
               FROM dual
               UNION ALL
               SELECT 840, 'US', 'United States of America (the)'
               FROM dual
               UNION ALL
               SELECT 850, 'VI', 'Virgin Islands (U.S.)'
               FROM dual
               UNION ALL
               SELECT 854, 'BF', 'Burkina Faso'
               FROM dual
               UNION ALL
               SELECT 858, 'UY', 'Uruguay'
               FROM dual
               UNION ALL
               SELECT 860, 'UZ', 'Uzbekistan'
               FROM dual
               UNION ALL
               SELECT 862, 'VE', 'Venezuela (Bolivarian Republic of)'
               FROM dual
               UNION ALL
               SELECT 876, 'WF', 'Wallis and Futuna'
               FROM dual
               UNION ALL
               SELECT 882, 'WS', 'Samoa'
               FROM dual
               UNION ALL
               SELECT 887, 'YE', 'Yemen'
               FROM dual
               UNION ALL
               SELECT 894, 'ZM', 'Zambia'
               from dual)
SELECT *
FROM names;

--genre
insert into GENRE(NAMES)
values ('Pop');
insert into GENRE(NAMES)
values ('Rock');
insert into GENRE(NAMES)
values ('Hip Hop');
insert into GENRE(NAMES)
values ('Jazz');
insert into GENRE(NAMES)
values ('Electronic');

commit;
--songs
-- Inserting sample data into Song table
INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Shape of You', TO_DATE('2017-01-06', 'YYYY-MM-DD'),
        INTERVAL '3:54' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        96);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Umbrella', TO_DATE('2007-03-29', 'YYYY-MM-DD'),
        INTERVAL '4:35' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        87);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Hotline Bling', TO_DATE('2015-07-31', 'YYYY-MM-DD'),
        INTERVAL '4:27' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        67);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Shake It Off',
        TO_DATE('2014-08-18', 'YYYY-MM-DD'),
        INTERVAL '3:39' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        160);

INSERT INTO Song (titles, releaseDates, lengths, genre_id, bpms)
VALUES ('Sicko Mode',
        TO_DATE('2018-08-21', 'YYYY-MM-DD'),
        INTERVAL '5:12' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        155);

insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Dance with me',
        TO_DATE(' 2022-01-01 ', ' YYYY-MM-DD '),
        INTERVAL '03:15' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Pop'),
        150);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Blackout',
        TO_DATE(' 2020-02-15 ', ' YYYY-MM-DD '),
        INTERVAL '04:15' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        200);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Cherry blossoms',
        TO_DATE(' 2000-03-20 ', ' YYYY-MM-DD '),
        INTERVAL '05:30' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Hip Hop'),
        300);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('as it was',
        TO_DATE(' 2023-09-15 ', ' YYYY-MM-DD '),
        INTERVAL '02:55' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        20);
insert into SONG(titles, releasedates, lengths, genre_id, bpms)
values ('Babydoll',
        TO_DATE(' 2015-04-05 ', ' YYYY-MM-DD '),
        INTERVAL '01:50' MINUTE TO SECOND,
        (select GENRE_ID from GENRE where GENRE.NAMES = 'Rock'),
        600);
commit;
--person / Person
insert into person(names, birthdays, emails, country_id)
VALUES ('jhon',
        TO_DATE(' 1985-08-10 ', ' YYYY-MM-DD '),
        'jhon@example.com',
        (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'BE'));
insert into person(names, birthdays, emails, country_id)
VALUES ('Mike',
        TO_DATE(' 1980-04-10 ', ' YYYY-MM-DD '),
        'mike@example.com',
        (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'DE'));
insert into person(names, birthdays, emails, country_id)
VALUES ('Amelie',
        TO_DATE(' 2022-03-20 ', ' YYYY-MM-DD '),
        'amelie@example.com',
        (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'FR'));

insert into person(names, birthdays, emails, country_id)
VALUES ('bilal',
        TO_DATE(' 2001-08-10 ', ' YYYY-MM-DD '),
        'bilal@example.com',
        (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'BE'));

insert into person(names, birthdays, emails, country_id)
VALUES ('Domenique',
        TO_DATE(' 1985-08-10 ', ' YYYY-MM-DD '),
        'Domenique@example.com',
        (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'NL'));
commit;
--Reviews
insert into REVIEW(song_id, person_id, scores, bodies, review_dates)
VALUES ((select SONG_ID from SONG where TITLES = 'Shape of You'),
        (select person_ID from person where EMAILS = 'jhon@example.com'),
        5.6,
        'pretty meh',
        TO_DATE(' 2023-02-02 ', ' YYYY-MM-DD '));
insert into REVIEW(song_id, person_id, scores, bodies, review_dates)
VALUES ((select SONG_ID from SONG where TITLES = 'Shape of You'),
        (select person_ID from person where EMAILS = 'mike@example.com'),
        9,
        'very good song',
        TO_DATE(' 2023-04-02 ', ' YYYY-MM-DD '));

insert into REVIEW(song_id, person_id, scores, bodies, review_dates)
VALUES ((select SONG_ID from SONG where TITLES = 'Umbrella'),
        (select person_ID from person where EMAILS = 'jhon@example.com'),
        9,
        'pretty gud',
        TO_DATE(' 2022-04-02 ', ' YYYY-MM-DD '));

insert into REVIEW(song_id, person_id, scores, bodies, review_dates)
VALUES ((select SONG_ID from SONG where TITLES = 'Hotline Bling'),
        (select person_ID from person where EMAILS = 'amelie@example.com'),
        10,
        'omg my fav',
        TO_DATE(' 2022-04-02 ', ' YYYY-MM-DD '));
insert into REVIEW(song_id, person_id, scores, bodies, review_dates)
VALUES ((select SONG_ID from SONG where TITLES = 'Shake It Off'),
        (select person_ID from person where EMAILS = 'jhon@example.com'),
        8,
        'its pretty fire but can be more catchy',
        TO_DATE(' 2022-09-02 ', ' YYYY-MM-DD '));
commit;
--Events
INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('SXSW Music Festival', TO_DATE('2024-03-11', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'),
        'Austin, Texas');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Reading Festival', TO_DATE('2024-08-26', 'YYYY-MM-DD'), TO_DATE('2024-08-28', 'YYYY-MM-DD'),
        'Reading, England');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Primavera Sound', TO_DATE('2024-06-02', 'YYYY-MM-DD'), TO_DATE('2024-06-05', 'YYYY-MM-DD'),
        'Barcelona, Spain');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Bonnaroo Music & Arts Festival', TO_DATE('2024-06-16', 'YYYY-MM-DD'), TO_DATE('2024-06-19', 'YYYY-MM-DD'),
        'Manchester, Tennessee');

INSERT INTO Event (names, start_dates, end_dates, locations)
VALUES ('Wireless Festival', TO_DATE('2024-07-01', 'YYYY-MM-DD'), TO_DATE('2024-07-03', 'YYYY-MM-DD'),
        'London, England');

--Artists
INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Ed', 'Sheeran', 'Ed Sheeran', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'GB'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Robyn', 'Rihanna', 'Rihanna', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'BB'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Aubrey', 'Graham', 'Drake', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'CA'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Taylor', 'Swift', 'Taylor Swift', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'US'));

INSERT INTO Artist (names, surnames, stage_names, nationalities)
VALUES ('Jacques', 'Webster II', 'Travis Scott', (select COUNTRY_ID from COUNTRY where LETTER_CODE = 'US'));

commit;

-- Performances
INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Ed Sheeran'),
        (select SONG_ID from SONG where TITLES = 'Shape of You'),
        (select EVENT_ID from EVENT where NAMES = 'SXSW Music Festival'),
        1,
        INTERVAL '3:54' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Rihanna'),
        (select SONG_ID from SONG where TITLES = 'Umbrella'),
        (select EVENT_ID from EVENT where NAMES = 'Reading Festival'),
        1,
        INTERVAL '4:35' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Drake'),
        (select SONG_ID from SONG where TITLES = 'Hotline Bling'),
        (select EVENT_ID from EVENT where NAMES = 'Primavera Sound'),
        0,
        INTERVAL '4:27' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Taylor Swift'),
        (select SONG_ID from SONG where TITLES = 'Shake It Off'),
        (select EVENT_ID from EVENT where NAMES = 'Bonnaroo Music & Arts Festival'),
        1,
        INTERVAL '3:39' MINUTE TO SECOND);

INSERT INTO Performance (artist_id, song_id, event_id, isLive, performance_duration)
VALUES ((select artist_id from ARTIST where STAGE_NAMES = 'Travis Scott'),
        (select SONG_ID from SONG where TITLES = 'Sicko Mode'),
        (select EVENT_ID from EVENT where NAMES = 'Wireless Festival'),
        0,
        INTERVAL '5:12' MINUTE TO SECOND);

commit;