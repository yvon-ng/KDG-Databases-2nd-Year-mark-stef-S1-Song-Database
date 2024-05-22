# Milestone 7 - BulkOperaties

## S1

### Schrijf in document per student ook een kleine conclusie, Wanneer merk je verschil in het genereren tussen bulk en 1 per 1 inserts?

### Beschrijf per student wat je het moeilijkste vindt aan deze milestone, en hoe je dit hebt opgelost.

### functies

## S2

### Schrijf in document per student ook een kleine conclusie, Wanneer merk je verschil in het genereren tussen bulk en 1 per 1 inserts?

het snelheid verschil tussen M5 en M7 is redelijk groot maar het gebruik van bulk operaties in de praktijk operaties
lijkt mij weinig om dat het voor issues zou kunnen zorgen als je wacht voor data te inserten.

### Beschrijf per student wat je het moeilijkste vindt aan deze milestone, en hoe je dit hebt opgelost.

omdat mijn Z tabel een field heeft met type clob is het niet echt memory friendly. en zorgde het bij meer dan 100k rows
voor een `PGA_AGGREGATE_LIMIT` dit heb ik proberen op te lossen door
het [limit van ram dat gebruikt mag worden te verhogen](https://oracle-base.com/articles/12c/pga_aggregate_limit_12cR1)
maar dat lukte niet.
Dus heb uiteindelijk het aantal rows verlaagd tot net onder de 6GiB

### speed

#### single insert

![single_insert.png](./pics/single_insert.png)

#### bulk insert

![single_insert.png](./pics/bulk_insert.png)

### functies

![idea64_6T4rkxIH6c.png](./pics/functions_S2.png)