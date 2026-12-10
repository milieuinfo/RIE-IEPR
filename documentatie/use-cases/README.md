# Data use cases RIE-IEPR / MJV

Elke use case heeft twee kanten:

- **Structuur**: wat vooraf afgesproken wordt (model, schema, formaat, mapping).
- **Operationeel**: de pipeline in werking (frequentie, monitoring, eigenaar).

Daarom zijn "Datamodel structuur/operationeel" en "Interne afname structuur/operationeel" telkens samengevoegd tot één use case. De 12 punten uit de oorspronkelijke lijst worden zo 10 use cases.

## Scope: de to-be-situatie (MJV / RIE-IEPR)

**Deze analyse gaat over de to-be-situatie:** het milieujaarverslag (MJV) in RIE-IEPR, met `riepr.ttl` als model. Het huidige integraal milieujaarverslag (IMJV) dient alleen als vertrekpunt: als bron voor de migratie en als referentie voor wat vandaag gevraagd en verdeeld wordt.

| | **IMJV (as-is)** | **MJV / RIE-IEPR (to-be)** |
|---|---|---|
| Naam | integraal milieujaarverslag | milieujaarverslag. W-08 art. 19 schrapt "integraal" uit het DABM |
| Uitvoeringsbesluit | BVR 2 april 2004 (W-13) met bijlage I: het formulier van 2012 (W-14), aangevuld in 2023 met Productievolumes (W-17) | **nog niet vastgesteld**, zie hieronder |
| Toepassingsgebied | VLAREM II art. 4.1.8.1 (oude versie) | VLAREM II art. 4.1.8.1 zoals gewijzigd door W-09 art. 13: onder meer inrichtingen met M1 of M2 in de zesde kolom van de indelingslijst |
| Indienen | formulier met deelformulieren (luiken); elektronisch sinds 2013 (W-14 art. 1) | "via de digitale rapporteringstoepassing" (VLAREM II art. 4.1.8.2, vervangen door W-09 art. 14) |
| Ontvangers | W-13 art. 4: Departement Omgeving, OVAM, VMM, VEKA, elk "de relevante delen" | **nog niet vastgelegd.** DABM art. 3.5.3 laat de Vlaamse Regering bepalen wie het verslag ontvangt en aan wie het verder mag |
| Inhoud | per deelformulier: identificatie, lucht, water, grondwater, energie, afval, productievolumes | gegevens die de Vlaamse Regering bepaalt (DABM art. 3.5.1, vervangen door W-08 art. 17), in functie van de IEPR (W-01, W-02) |
| Data | IMJV-Virtuoso, CBB, publieke graph `imjv-vmm-publiek` | RIE-IEPR, `riepr.ttl`, LDES |

**De to-be-regelgeving is nog in de maak.** Uit de toelichting bij W-09 (BVR 1 oktober 2026, gelezen in de Codex op 2026-12-07):
> "Het toepassingsgebied van het milieujaarverslag (MJV) wordt bepaald in dit VLAREM-artikel. De nadere bepalingen zullen in een afzonderlijk initiatief nog verder op punt gesteld worden gelet op de verwevenheid met de verordening (EU) 2024/1244 […]. Voorlopig wordt een eerste quick-win in lijn met de toekomstige grondigere wijzigingen van het (I)MJV bewerkstelligd."
>
> "Het instrument om te rapporteren (milieujaarverslag) wordt momenteel grondig herwerkt om uitvoering te geven aan Verordening (EU) 2024/1244 […]. De uitwerking van de concreet te rapporteren gegevens zal in de regelgevende wijziging van het milieujaarverslag gevat worden."

Gevolg: het IMJV-besluit (W-13) blijft voorlopig van kracht. VLAREM II verwijst er zelfs nog naar voor de drempelwaarden (W-09 art. 13, 7°). Maar het is **niet** de rechtsgrond van de to-be-situatie. Wat de IMJV-teksten zeggen over luiken en ontvangers, is een **aanname over de to-be** tot het nieuwe MJV-besluit er is.

### Hoe de rechtsgrond gelabeld wordt

Elke verwijzing naar een wettekst krijgt een van deze labels:

| Label | Betekenis | Teksten |
|---|---|---|
| **[to-be: wet]** | geldt voor het MJV in RIE-IEPR. Of de tekst zelf gelezen is, staat bij de bron | W-01, W-02 (EU); W-08, W-09 (omzetting 2026); DABM (W-10) en VLAREM II (W-12) zoals gewijzigd door W-08 en W-09; W-15, W-16 (openbaarheid); W-15, W-18 (archief); W-15, W-19, W-20, W-21 (hergebruik en licenties). Archief en hergebruik gelden voor alle overheidsdocumenten, niet specifiek voor het MJV |
| **[IMJV: wet]** | geldt voor het huidige IMJV. Voor de to-be alleen een referentie of aanname | W-13, W-14, W-17 |
| **[afgeleid]** | conclusie uit de analyse, niet letterlijk in een wettekst | – |
| **[hypothese]** | niet bevestigd, na te vragen | – |

Het nieuwe MJV-besluit, met de ontvangers en de inhoud, is de belangrijkste ontbrekende bron voor deze analyse.

## Overzichtsmatrix

| ID | Use case | Groep | Richting | Structuur | Operationeel | Prioriteit | Eigenaar | Afhankelijk van |
|----|----------|-------|----------|-----------|--------------|-----------|----------|-----------------|
| UC-01 | Datamodel | A. Fundament | intern | in uitvoering | open vraag | open vraag | open vraag | – |
| UC-02 | Migratie historische data | B. Instroom | in | open vraag | n.v.t. (eenmalig) | open vraag | open vraag | UC-01 |
| UC-03 | Round trip MJV-aangiftes | B. Instroom | in/uit | open vraag | open vraag | open vraag | open vraag | UC-01 |
| UC-04 | Interne afname (LDES) | C. Interne afname | intern | open vraag | open vraag | open vraag | open vraag | UC-01 |
| UC-05 | Archivering aangiftebundels (DAV) | D. Bewaring | intern | open vraag | open vraag | open vraag | open vraag | UC-03 |
| UC-06 | CSOR | E. Externe uitwisseling | open vraag | open vraag | open vraag | open vraag | open vraag | UC-01 |
| UC-07 | VITO | E. Externe uitwisseling | uit | open vraag | open vraag | open vraag | open vraag | UC-01, UC-04 |
| UC-08 | Publicatie – OIV | F. Publicatie | uit | bestaat (lucht/water, JSON-API + WMS/WFS) | data tot 2021 | open vraag | open vraag | UC-01, UC-04 |
| UC-09 | Publicatie – data.vlaanderen | F. Publicatie | uit | open vraag | open vraag | open vraag | open vraag | UC-01, UC-04 |
| UC-10 | Publicatie – andere | F. Publicatie | uit | open vraag | open vraag | open vraag | open vraag | UC-01, UC-04 |

Waarden die al ingevuld zijn (groep, richting, afhankelijkheden) zijn een eerste voorstel en moeten nog bevestigd worden.

---

## Ficheformaat

Kopieer dit blok voor elke use case:

```markdown
### UC-xx — <naam>
- **Groep**:
- **Doel / waarom**:
- **Actoren**: leverancier · afnemer · eigenaar
- **Trigger en frequentie**:
- **Data-scope** (klassen uit riepr.ttl, periode):
- **Kanaal en formaat**:
- **Standaarden**:
- **Databehoeften**: tabel met de velden (zie hieronder)
- **Geografie**: verplicht of niet. Geometrietype, coördinatenstelsel, administratieve eenheden
- **Structuur** (model, mapping, contract):
- **Operationeel** (pipeline, monitoring, SLA):
- **Juridisch** (rechtsgrond met verwijzing naar W-xx uit "Bronnen", vertrouwelijkheid, AVG, licentie, bewaartermijn):
- **Afhankelijkheden**:
- **Status / prioriteit**:
- **Open vragen**:

#### Databehoeften
| Veld (afnemer) | Betekenis | Type / codelijst | Verplicht | riepr.ttl | Status mapping |
|---|---|---|---|---|---|
```

Status mapping kan zijn:
- **gedekt**: het veld zit rechtstreeks in het model
- **afgeleid**: het veld kan berekend of afgeleid worden uit het model
- **te bevestigen**: er is een vermoedelijke plek in het model, maar die moet nog gecontroleerd worden
- **ontbreekt**: het veld zit niet in het model

---

## A. Fundament

### UC-01 — Datamodel
- **Groep**: A. Fundament
- **Doel / waarom**: één gedeeld semantisch model als basis voor alle andere use cases
- **Actoren**: open vraag
- **Trigger en frequentie**: bij elke modelwijziging
- **Data-scope**: volledig `riepr.ttl` (exploitatie, installatie, proces, emissiepunt, observatie, resultaat, ...)
- **Kanaal en formaat**: `riepr.ttl` → ODDToolkit → `schema.sql`, SHACL-shapes, JSON-LD-contexten
- **Standaarden**: OSLO, SOSA/SSN, QUDT, locn
- **Structuur**: ontologie en gegenereerd SQL-schema (`documentatie/datamodel/`)
- **Operationeel**: Postgres-database `riepr`, laden van de dumps
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Inhoud van het milieujaarverslag:** [to-be: wet] W-08 art. 17 (nieuw art. 3.5.1 DABM: de Vlaamse Regering bepaalt welke gegevens het verslag bevat), W-10 (DABM art. 3.5.1–3.5.3), W-09 (toepassingsgebied in VLAREM II art. 4.1.8.1). De concrete inhoud komt in het nieuwe MJV-besluit, dat nog niet bestaat. Referentie: [IMJV: wet] W-13 en W-14 (IMJV-besluit en bijlage I).
  - **EU-rapportage:** W-01 (IEPR) en W-02 (formaat, frequentie en lijst van grondstoffen) bepalen welke gegevens het model moet kunnen leveren. W-07 (definities site/facility/installation) is de toets voor `Exploitatielocatie`, `Exploitatie` en `Installatie`.
  - **Installaties onder de RIE:** W-05 en W-06 (GPBV-installaties en activiteiten).
  - **Meet- en rekenmethodes:** W-08 art. 18 (nieuw art. 3.5.2 DABM). Relevant voor de bepalingsmethode (`sosa:usedProcedure`).
  - **Openbaarheid per klasse:** W-15 en W-16 (zie UC-04).
- **Afhankelijkheden**: –
- **Status / prioriteit**: open vraag
- **Open vragen**: wat telt als "operationeel"? Productie-DB, beheer, versiebeleid?

## B. Instroom

### UC-02 — Migratie historische data
- **Groep**: B. Instroom
- **Doel / waarom**: historische IMJV-data overzetten naar het nieuwe model
- **Actoren**: leverancier: IMJV/CBB Virtuoso · afnemer: RIE-IEPR · eigenaar: open vraag
- **Trigger en frequentie**: eenmalig (eventueel opnieuw uitvoerbaar)
- **Data-scope**: open vraag (welke jaren?)
- **Kanaal en formaat**: SPARQL CONSTRUCT (`src/main/input/imjv-transformed/dump/bin/`) → TTL → SQL
  - **Publieke historiek 2004–2021**: `dump_publiek.sh`, met `construct_publiek_deployment.rq` en `construct_publiek_execution.rq` op de graph `imjv-vmm-publiek`. Geen login nodig. Uitvoer per exploitatie in `dump/publiek/`.
    - **Gecontroleerd tegen OIV**:
      - ADVARIO (`00124526000396`), 1,2-dichloorethaan, lucht, op exploitatieniveau: de jaarsommen 2008–2021 zijn identiek.
      - TotalEnergies Refinery Antwerp (`01855069000179`), lood, emissiepunt S101: de jaarsommen 2015–2021 zijn identiek. OIV rondt af op 3 beduidende cijfers. De geometrie `POINT(146585 217861)` in Lambert 72 is identiek.
      - Bij vier exploitaties is het aantal observaties in de uitvoer gelijk aan dat in de bron.
    - **Geometrie in Lambert 72**, met het CRS in de WKT-literal. Virtuoso zet `geo:wktLiteral` zelf om naar `virtrdf:Geometry`. Daarom geeft de query een tijdelijk datatype `<urn:riepr:wkt>` uit, dat het script na het downloaden vervangt. Dat is vermoedelijk ook de oorzaak van de `EMPTY`-geometrieën in de bestaande dump.
    - **Het endpoint kapt af op 10.000 triples en heeft een korte tijdslimiet** (HTTP 500, `SR171: Transaction timed out`). Het script haalt de observaties daarom per pagina van 150 op, gesorteerd op URI. Een pagina die afgekapt wordt of mislukt, wordt in kleinere stukken herhaald. Opsplitsen per jaar volstond niet: de raffinaderij zit per jaar boven de 10.000 triples. Duur voor de raffinaderij (9.363 observaties): ongeveer 4 minuten.
    - **Nog te bevestigen in de mapping**:
      - `imjv:emissieContext` wordt `vocab:herkomst` op het resultaat.
      - Netto-vrachten krijgen een afgeleide `riepr:Emissie` per exploitatie, jaar en meetputType.
      - `qb:dataSet` staat op het resultaat, zoals in het model. In `construct_execution.rq` staat het op de observatie.
      - De klasse is `riepr:Observatie`, zoals in het model. `construct_execution.rq` gebruikt `riepr:EmissieObservatie`.
- **Standaarden**: open vraag
- **Structuur**: mapping van IMJV naar riepr
- **Operationeel**: `dump.sh`, laden in Postgres
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Rechtsgrond van de historische gegevens:** [IMJV: wet] W-13 (IMJV-besluit 2004), W-14 (bijlage I, 2012) en W-17 (productievolumes, 2023), onder W-10 (DABM, toen nog "integraal milieujaarverslag", zie W-08 art. 19). Dit is de enige use case waar de IMJV-teksten de rechtsgrond zijn: de gemigreerde gegevens zijn onder het IMJV verzameld.
  - **Historische EU-rapportage:** W-04 (E-PRTR) en W-03 (rapportageformaat, ingetrokken). Nodig om oude E-PRTR-gegevens juist te interpreteren.
  - **Openbaarheid van de gemigreerde gegevens:** W-15 en W-16. Emissiegegevens uit het verleden blijven onder de ruimere openbaarheid vallen.
- **Afhankelijkheden**: UC-01
- **Status / prioriteit**: open vraag
- **Open vragen**: wanneer is de migratie afgerond? Hoe wordt de kwaliteit gevalideerd? De huidige dump bevat alleen 2021, bijna geen luchtemissies (48 observaties) en lege geometrieën voor alle emissiepunten, lozingspunten en putten. OIV heeft lucht vanaf 2008 en water vanaf 2004 (zie UC-08). Bron voor 2004–2021: de publieke graph `imjv-vmm-publiek` (zie UC-08), mét geometrie en NIS-codes. De OIV-API kan dienen als referentie om de migratie te controleren: jaarsommen per stof en per exploitatie vergelijken.

### UC-03 — Round trip MJV-aangiftes
- **Groep**: B. Instroom
- **Doel / waarom**: open vraag (vooraf invullen van een aangifte met eerdere data en de ingediende aangifte terug inlezen?)
- **Actoren**: exploitant, aangifteloket, open vraag
- **Trigger en frequentie**: jaarlijks per MJV-cyclus
- **Data-scope**: open vraag
- **Kanaal en formaat**: open vraag
- **Standaarden**: open vraag
- **Structuur**: open vraag
- **Operationeel**: open vraag
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Aangifteplicht en inhoud:** [to-be: wet] W-08 art. 17 (nieuw art. 3.5.1 DABM: jaarlijks milieujaarverslag, aangewezen inrichtingen, inhoud), W-10, W-12 (VLAREM II) zoals gewijzigd door W-09: toepassingsgebied in art. 4.1.8.1 (o.a. M1/M2 in de indelingslijst), indienen "via de digitale rapporteringstoepassing" in art. 4.1.8.2. De concrete inhoud volgt in het nieuwe MJV-besluit. Tot dan: [IMJV: wet] W-13, W-14, W-17 als referentie.
  - **Meet- en rekenmethodes in de aangifte:** W-08 art. 18 (nieuw art. 3.5.2 DABM).
  - **Naam:** W-08 art. 19 ("milieujaarverslag" in plaats van "integraal milieujaarverslag").
  - **Vergunningscontext:** W-11 (Omgevingsvergunningendecreet).
  - **Vertrouwelijkheid in de aangifte:** een aanvraag van de exploitant is geen weigeringsgrond (W-15, W-16, zie UC-04).
  - **Tijdlijn:** W-09 grotendeels in werking sinds 3.11.2026. W-01 van toepassing vanaf 1.1.2028.
- **Afhankelijkheden**: UC-01
- **Status / prioriteit**: open vraag
- **Open vragen**: wat is precies de "round trip"?

## C. Interne afname

### UC-04 — Interne afname (LDES)
- **Groep**: C. Interne afname
- **Doel / waarom**: interne afnemers krijgen wijzigingen als een stroom
- **Actoren**: zie "Afnemers van de LDES" hieronder (eerste inventaris, 2026-12-07)
- **Trigger en frequentie**: continu
- **Data-scope**: open vraag
- **Kanaal en formaat**: LDES

#### Afnemers van de LDES (to-be, eerste inventaris)

**De to-be-afnemers zijn wettelijk nog niet vastgelegd.** Het nieuwe MJV-besluit bestaat nog niet (zie "Scope" bovenaan). Wel geldt nu al:
- **[to-be: wet] DABM art. 3.5.3** (W-10, gewijzigd door W-08): de Vlaamse Regering bepaalt aan welke instelling of dienst het milieujaarverslag wordt meegedeeld, en kan die opdragen het geheel of een deel ervan "aan andere instellingen of diensten te bezorgen". Het decreet zelf noemt geen agentschappen.
- **[to-be: wet] W-02:** de gegevens voor de EU-rapportage (bijlagen I en II, termijnen 30/9 en 30/11) moeten beschikbaar zijn voor wie de rapportage opstelt.
- **[to-be: wet] W-15, W-16:** wat openbaar is, mag naar iedereen. Afgeschermde gegevens hebben een grondslag nodig.

**Basis** per afnemer gebruikt de labels uit "Hoe de rechtsgrond gelabeld wordt", aangevuld met:
- **repo**: vermeld in de documentatie van deze repo
- **lijst**: staat in de oorspronkelijke lijst met use cases
- **gebruiker**: bevestigd door de gebruiker in deze analyse

| Afnemer | Basis | Wat ze nodig hebben | Streams (zie openbaarheid hieronder) | Use case |
|---|---|---|---|---|
| **VMM** (eigenaar van de IMJV-gegevens; bevoegde dienst) | [IMJV: wet] W-13 art. 4, 3° (to-be: aanname); repo: `VERSIONERING.md` ("De VMM wil de versie van de installatie zoals deze ingediend is"), `adms:schemaAgency "VMM"` in `migratie.md`, datasets `vmm-*` | alles, inclusief de versie zoals ingediend | openbaar + afgeschermd | UC-04 |
| **Departement Omgeving** | [IMJV: wet] W-13 art. 4, 1° (to-be: aanname) | de relevante delen; vermoedelijk ook de EU-rapportage (te bevestigen) | openbaar + afgeschermd | UC-10 |
| **Team EU-rapportage** (bijlagen I en II van W-02, termijnen 30/9 en 30/11) | [to-be: wet] W-01, W-02; de uitvoerende dienst is [afgeleid] | structuur met inspireId's, emissies, transfers, en ook afgeschermde gegevens (productievolume, bedrijfsuren, grondstoffen, energie) | openbaar + afgeschermd | UC-10 |
| **Omgevingsinformatie Vlaanderen (OIV)** | lijst; [afgeleid] uit UC-08 | emissies lucht en water per exploitatie en emissiepunt, geometrie, NIS-codes | openbaar | UC-08 |
| **Geodata / Mercator** (WMS/WFS-lagen `pf_imjv_exploitaties_<jaar>`) | [afgeleid] uit UC-08 | exploitaties met geometrie, CBB-nummer, vestigingsnummer, dossier-URI per jaar | openbaar (structuur) | UC-08 |
| **data.vlaanderen** | lijst | openbare datasets | openbaar | UC-09 |
| **VITO** | lijst; in de repo alleen als **leverancier** van codelijsten (stoffen, technieken; `migratie.md`) | open vraag: welke rol als afnemer? | open vraag; afgeschermd alleen met grondslag of overeenkomst | UC-07 |
| **CSOR** | lijst; in de repo alleen als **codelijst** voor eenheden (`…/id/concept/csor/eenheid/` in `observaties.md`) | open vraag: is CSOR een afnemer, of eerder een bron van codelijsten? | open vraag | UC-06 |
| **DAV** (archivering) | lijst | aangiftebundels als documenten, eerder geen LDES | – (eigen kanaal) | UC-05 |
| Handhaving / milieu-inspectie | [hypothese]; niet in W-13 art. 4. Toezichthouders hebben wel recht op inzage van de meetgegevens bij de exploitant ([to-be: wet] DABM art. 3.4.1–3.4.3) | emissies, overschrijdingen, structuur van de exploitatie | openbaar + mogelijk afgeschermd | – |
| Vergunningverlening (omgevingsvergunning, W-11) | [hypothese] | structuur, GPBV-installaties, rubrieken | openbaar | – |
| Emissie-inventarissen lucht en water | [hypothese] (vermoedelijk binnen VMM) | emissies per stof, sector, jaar | openbaar | – |
| **OVAM** | gebruiker (2026-12-07); [IMJV: wet] W-13 art. 4, 2° | afvaltransfers (gevaarlijk en niet-gevaarlijk, R/D, binnen- en buitenland; bijlage II, 7–8 W-02); vermoedelijk ook uitstoot naar bodem (bijlage II, 5) | open vraag | – |
| **VEKA** (energie) | [IMJV: wet] W-13 art. 4, 4° (to-be: aanname) | energieverbruik per brandstof (bijlage VI W-02) | afgeschermd? (`Verbruik` = te bepalen) | – |
| VLM (mest, veeteelt) | [hypothese]; niet in W-13 art. 4 | veeteeltactiviteiten B-1 tot B-3 (aantal grootvee-eenheden, bijlage IV W-02; varkens en pluimvee gefaseerd 2030–2032) | open vraag | – |

**Gevolg voor de streams** [afgeleid]: de afnemers vallen in twee groepen.
- **Openbaar:** OIV, geodata en data.vlaanderen hebben genoeg aan de openbare streams.
- **Openbaar en afgeschermd:** de ontvangers van het verslag en het team EU-rapportage hebben ook afgeschermde gegevens nodig. Daarvoor is toegangscontrole nodig, of een aparte stream. Als het nieuwe MJV-besluit de lijn van het IMJV volgt, zijn dat Departement Omgeving, OVAM, VMM en VEKA (zie de referentie hieronder).
- **Toegang per domein** (lucht, water, grondwater, energie, afval, productie) is de veilige keuze. In het IMJV krijgt elke dienst alleen "de relevante delen". Als het MJV-besluit dat overneemt, is dit nodig; als het dat niet doet, kost het niets extra.

**Gevolg van OVAM als afnemer** (gebruiker; [IMJV: wet] W-13 art. 2, 2° b)): in het IMJV is de afvalstoffenmelding een deel van het verslag. `riepr.ttl` modelleert afval niet. Voor de to-be moet beslist worden of afval in het MJV en in RIE-IEPR komt, of in een apart systeem blijft. Ook W-02 vraagt afvaltransfers (zie UC-10).

**Open vragen (to-be):**
- Wanneer komt het nieuwe MJV-besluit, en wie werkt het uit? Welke ontvangers en welke inhoud zijn voorzien?
- Volgt het MJV-besluit de verdeling "relevante delen per dienst" van het IMJV?
- Komt afval (OVAM) in het MJV?
- Welke van de hypothetische afnemers bestaan echt, en wie is daar de contactpersoon?
- Neemt VITO af, of levert VITO alleen codelijsten? Hetzelfde voor CSOR.
- Wie stelt de EU-rapportage op: VMM, Departement Omgeving, of een Belgisch knooppunt?

#### Referentie: huidige verdeling in het IMJV (as-is)

Alles in dit deel is **[IMJV: wet]**. Het beschrijft hoe het integraal milieujaarverslag vandaag verdeeld wordt. Voor de to-be is het een vertrekpunt en een aanname, geen rechtsgrond.

**Ontvangers: W-13, IMJV-besluit van 2 april 2004, art. 4** (geconsolideerde tekst in de Codex, gelezen op 2026-12-07):

> Bij ontvangst van een integraal milieujaarverslag stuurt de administratie de relevante delen ervan door aan de betrokken administratieve diensten:
> 1° het Departement Omgeving;
> 2° de Openbare Vlaamse Afvalstoffenmaatschappij, ter uitvoering van titel II van het VLAREM en van het besluit van de Vlaamse Regering van februari 2012 tot vaststelling van het Vlaams reglement betreffende het duurzaam beheer van materiaalkringlopen en afvalstoffen;
> 3° de Vlaamse Milieumaatschappij ter uitvoering van titel II van het VLAREM;
> 4° het VEKA.
>
> Als de administratie het integrale milieujaarverslag elektronisch ontving of het op een korte termijn elektronisch beschikbaar kan stellen, volstaat het dat zij de informatie via elektronische weg aan bovengenoemde diensten beschikbaar stelt.
>
> De minister, bevoegd voor het leefmilieu, kan extra diensten aanwijzen die delen van het integrale milieujaarverslag moeten ontvangen.

Wat dat betekent in het IMJV:
- **Vier ontvangers:** Departement Omgeving, OVAM, VMM en VEKA, elk met "de relevante delen".
- **Elektronisch beschikbaar stellen volstaat** (art. 4, tweede lid).
- **"De administratie"** is de dienst die de minister aanwijst om het IMJV te beheren (art. 2, 1°). Welke dienst dat vandaag is, staat niet in het besluit.
- **Extra ontvangers** alleen via een aanwijzing door de minister (art. 4, derde lid).

**Deelformulieren: bijlage I van W-13**, zoals vervangen door W-14 (Belgisch Staatsblad 2 maart 2012, blz. 13672 en volgende; als afbeelding gepubliceerd en visueel gelezen), met latere wijzigingen volgens de Codex:
- BVR 17 februari 2012 (VLAREMA), art. 10.4.4: "Afvalstoffen" wordt "Afvalstoffenmelding voor producenten", vanaf 1 juni 2012. De huidige naam in VLAREM II is "Afvalproducent".
- W-17 (BVR 23 juni 2023), art. 5: nieuw deelformulier "Productievolumes".

Het deelformulier Identificatiegegevens vraagt een aparte contactpersoon per onderdeel: luchtemissie (1.4), wateremissie (1.5), afval (1.6) en grondwaterstatistiek (1.7). Het formulier wijst die onderdelen **niet** aan een dienst toe. De kolom "Ontvanger" combineert art. 4 met de regelgeving waarnaar elk deelformulier verwijst; de zekerheid staat per rij. De laatste kolom is de **to-be**: waar het luik in `riepr.ttl` terechtkomt.

| IMJV-deelformulier (luik) | Inhoud (2012-formulier) | Ontvanger in het IMJV (W-13 art. 4) | Zekerheid (IMJV) | To-be: plek in `riepr.ttl` |
|---|---|---|---|---|
| **Identificatiegegevens** | CBB-nummer, exploitatiezetel (adres, vestigingsnummer, NACE-BEL, aantal VTE), maatschappelijke zetel (KBO-nummer), contactpersonen per onderdeel, wijzigingen (stopzetting, overname, met datum en overnemer), ondertekening | alle vier; elk luik heeft deze kop nodig | afgeleid | `Exploitant`, `Exploitatielocatie`, `Exploitatie`, `Contactpersoon`. **Ontbreekt:** VTE; overname of stopzetting als gebeurtenis |
| **Luchtemissies** | activiteiten met emissies naar lucht (productie van energie, opslag en overslag, fakkel, waterzuivering, …), emissiepunten, meetmethoden, overzicht per stof (NMVOS, semi-vluchtige organische stoffen, zware metalen, …), geplande verbeteringen | **VMM** (3°: "ter uitvoering van titel II van het VLAREM"); ook **Departement Omgeving**? | VMM: [afgeleid] (luchtemissie-inventaris; OIV-dataset `vmm-luchtemissie-detail`). Departement: open | `Proces`, `Installatie`, `Emissiepunt`, `Emissie`, `Observatie`, `Resultaat`, meetmethode = `sosa:usedProcedure` |
| **Energiegegevens** | energieverbruik | **VEKA** (4°) | [afgeleid]: VEKA is het energieagentschap, en dit is het enige energieluik | `Verbruik`. Openbaarheid te bepalen |
| **Wateremissies** | watergebruik van de hele exploitatie (herkomst, bestemming), apparatuur voor waterbehandeling en -zuivering (rendement per stof), meetmethoden, geleide lozingen en opgenomen oppervlaktewater, lozingen bij abnormale omstandigheden, overzicht per stof (bruto en netto, drempelwaarde), geplande verbeteringen | **VMM** (3°) | [afgeleid]; past bij de VMM-heffingen en de OIV-datasets `vmm-wateremissie-*` | `Onttrekking`, `Uitwisselpunt`, `Emissie` (geleid of abnormaal), `Observatie`. Zuiveringsrendement: te bepalen |
| **Grondwaterstatistiek** | pompputten (putnummer, diepte, Lambert-coördinaten X/Y, filter, watervoerende laag als HCOV-code, diepte pomp, filterdiepte), opgepompte hoeveelheden | **VMM** (3°) | [afgeleid]: W-13 wijzigt de grondwaterbesluiten van 18 maart 1997 (heffing) en 28 juni 2002. Toezicht op grondwater ligt mogelijk (ook) bij Departement Omgeving | `Onttrekkingspunt`, `Filter`, `Meetpunt`, `Onttrekking`. Geografie: Lambert-coördinaten per put |
| **Afvalstoffenmelding voor producenten** (vroeger "Afvalstoffen") | per afvalstof: EURAL-code, hoeveelheid, verwerker, verwerkingswijze; vakjes "alle afval meegegeven met gemeentelijke inzameling" en "geen afval afgevoerd" | **OVAM** (2°: VLAREM II en het Materialenbesluit) | [IMJV: wet] W-13 art. 2, 2° b) verwijst naar art. 23 van het Materialendecreet | **ontbreekt** (zie UC-10) |
| **Ingevoerde afvalstoffen door verwerkers** | afval dat verwerkers invoeren | **OVAM** (2°) | [IMJV: wet] art. 7.4.3 van het Materialenbesluit, via W-13 art. 2, 2° b) | **ontbreekt** |
| **Productievolumes** (sinds rapporteringsjaar 2023; W-17) | vakje "geen E-PRTR-activiteiten"; tabel **Hoofdactiviteit** en tabel **Nevenactiviteit(en)**, elk met de kolommen *E-PRTR-code*, *omschrijving*, *volume*, *eenheid*, *commentaar* | niet in art. 4. Bestemd voor de E-PRTR/IEPR-rapportage (W-17 art. 1: uitvoering van (EU) 2022/142); vermoedelijk Departement Omgeving | [IMJV: wet] W-17 voor het doel; de ontvangende dienst is open | `Procesvariabele` (output) met `dct:type` hoofd- of nevenactiviteit; activiteitscode als `Proces`-classificatie. **Ontbreekt:** E-PRTR- of IEPR-activiteitscode (bijlage III W-02) |

Bijzonderheden in het IMJV:
- **Productievolumes zijn wettelijk afgeschermd.** De voetnoot op het deelformulier zegt letterlijk: "Productievolumes zullen door de betrokken entiteiten van het Vlaams Gewest niet openbaar gemaakt worden, noch individueel noch geaggregeerd, tenzij zij hiertoe verplicht worden door andere wettelijk bindende bepalingen (waaronder de wetgeving inzake toegang van het publiek tot milieu-informatie)." Ze horen dus in een afgeschermde stream. Openbaarmaking op aanvraag (W-15, W-16) blijft wel mogelijk.
- **Wie moet het invullen** (VLAREM II art. 4.1.8.1, § 5, 4°, ingevoegd door W-17): de inrichtingen van § 1, tweede lid, 4°, die het deelformulier "Luchtemissies", "Wateremissies" of "Afvalproducent" moeten indienen. "Afvalproducent" is de huidige naam van het afvalluik.
- **W-09 heeft dit artikel intussen gewijzigd** ([to-be: wet] W-09 art. 13): § 1, tweede lid, 4° gaat nu over inrichtingen met M1 of M2 in de zesde kolom van de indelingslijst, en § 4 verwijst niet meer naar de deelformulieren Lucht en Water. De deelformulieren zelf blijven tot het nieuwe MJV-besluit in bijlage I van W-13 staan.

**Wat dit voor de to-be betekent** [afgeleid]:
- **Afscherming van productievolumes:** W-02 schermt de individuele waarden van productievolume en bedrijfsuren af voor de EU-publicatie [to-be: wet]. De Vlaamse voetnoot gaat verder (ook geaggregeerd) maar is [IMJV: wet]. Of die voetnoot in het MJV terugkomt, is open.
- **Ontbrekend in `riepr.ttl`:** de twee afvalluiken, het aantal VTE, overname of stopzetting als gebeurtenis, en de activiteitscode (E-PRTR of bijlage III W-02) bij productievolumes.

**Open vragen bij de IMJV-referentie:**
- Is de toewijzing van luik aan dienst ergens formeel vastgelegd, bijvoorbeeld in een ministeriële aanwijzing of een protocol?
- Welke dienst ontvangt vandaag de productievolumes?
- Welk formulier gebruikt het elektronische loket vandaag? Het 2012-formulier is gelezen, maar het loket kan afwijken.

- **Standaarden**: LDES, TREE, OSLO
- **Structuur**: open vraag (event stream-definitie, fragmentatie, views). **De opsplitsing in datasets en streams volgt de openbaarheid** (zie Juridisch).
- **Operationeel**: open vraag (LDES-server, monitoring)
- **Juridisch**: openbaarheid volgens het Bestuursdecreet (W-15) en Richtlijn 2003/4/EG (W-16). Dat bepaalt hoe de datasets en LDES-streams opgesplitst worden:
  - **Emissiegegevens** zijn milieu-informatie met ruimere openbaarheid (art. II.36, §2, tweede lid). Ze horen in een openbare stream of dataset.
  - **Vertrouwelijke bedrijfsinformatie** die geen emissie-informatie is, kan geweigerd worden (art. II.36). Ze hoort in een afgeschermde stream.
  - Voorstel: de grens tussen openbaar en afgeschermd per klasse of property van `riepr.ttl` vastleggen. Elke stream en elke view krijgt dan een openbaarheidsniveau.
- **Afhankelijkheden**: UC-01. De openbare streams voeden de publicaties UC-08 en UC-09
- **Status / prioriteit**: open vraag
- **Open vragen**:
  - Welke velden van het milieujaarverslag zijn geen emissie-informatie en mogen dus vertrouwelijk blijven (bv. productievolumes, procesgegevens, contactpersonen)?
  - ~~Wie beslist over vertrouwelijkheid: de exploitant bij de aangifte, of de overheid achteraf?~~ De overheid, getoetst aan de weigeringsgronden van W-15. Voor emissiegegevens is er geen grond (zie "Vertrouwelijkheid aanvragen door de exploitant" hieronder)
  - Komt er één stream met toegangscontrole per view, of aparte streams per openbaarheidsniveau?

#### Openbaarheid per klasse van `riepr.ttl` (eerste voorstel, 2026-12-07)

Dit is een werkvoorstel, geen juridisch advies. Het moet nagekeken worden door iemand die het Bestuursdecreet (W-15) toepast.

De indeling steunt op:
- **E**: emissie-informatie, waarvoor een ruimere openbaarheid geldt (art. II.36, §2, tweede lid)
- **M**: andere milieu-informatie (art. I.4, 11°), met de beperktere weigeringsgronden van art. II.36
- **P**: persoonsgegevens (AVG, en de weigeringsgrond voor de persoonlijke levenssfeer; het juiste artikel in W-15 moet nog bepaald worden)
- **C**: mogelijk commercieel of industrieel vertrouwelijke informatie
- **Huidige praktijk**: wat vandaag al openbaar is in de graph `imjv-vmm-publiek` en op OIV (zie UC-08)

Niveaus: **openbaar**, **afgeschermd** (niet proactief gepubliceerd; wel vrijgegeven op aanvraag, na afweging door de overheid) en **te bepalen**.

| Klasse | Voorstel | Grond | Huidige praktijk | Opmerking |
|---|---|---|---|---|
| `Exploitant` | openbaar | M | bedrijf als filter op OIV | Bij een natuurlijke persoon (eenmanszaak) gelden naam en adres als persoonsgegevens (P): dan te bepalen |
| `Contactpersoon` | **afgeschermd** | P | niet openbaar | `foaf:name`, `foaf:phone`, `foaf:mbox` |
| `Exploitatielocatie` | openbaar | M | openbaar, met adres, geometrie en vestigingsnummer | |
| `Exploitatie` | openbaar | M | openbaar (jaarversies) | |
| `Rubriek` | openbaar | M | – | Classificatie volgens de regelgeving |
| `Installatie` | openbaar | M | activiteiten (`prov:Activity`) openbaar | `rdfs:comment` nakijken op bedrijfsgevoelige vrije tekst |
| `Emissiepunt` | openbaar | E | openbaar, met geometrie | |
| `Meetpunt` | openbaar | E/M | – | Hoort bij de controle van de uitstoot |
| `Filter` (zuivering) | te bepalen | M, C | – | Gekoppeld aan emissies, maar technische details kunnen vertrouwelijk zijn |
| `Onttrekkingspunt` | openbaar | M | – | Grondwaterputten. Te bepalen: de exacte locatie van een put, om veiligheidsredenen? |
| `Uitwisselpunt` | openbaar | M | – | Idem |
| `Systeemeigenschap` | te bepalen, per `:parameter` | E/M, C | – | Schouwhoogte en -diameter zijn nodig om de verspreiding te beoordelen (openbaar). Andere eigenschappen kunnen vertrouwelijk zijn |
| `Proces` | te bepalen | M, C | – | Procesbeschrijving en procedurestappen kunnen bedrijfsgeheim zijn. Type en label waarschijnlijk wel openbaar |
| `Procesvariabele` | **afgeschermd**, tenzij milieu-informatie | C | – | Productievolumes: individuele waarden niet openbaar in de EU-publicatie ([to-be: wet] W-02). In het IMJV ook geaggregeerd niet openbaar, tenzij een andere wet het verplicht ([IMJV: wet] voetnoot op het deelformulier, W-17); of dat in het MJV terugkomt, is open. Grondstoffen zijn vaak vertrouwelijk. Energie- en waterverbruik is milieu-informatie (M) |
| `Emissie` | openbaar | **E** | openbaar (lucht en water, bruto en netto) | Kern van de ruimere openbaarheid |
| `Onttrekking` | openbaar | M | openbaar (opgenomen oppervlaktewater, oppompen) | Geen emissie, dus de beperktere weigeringsgronden van II.36 blijven mogelijk |
| `Verbruik` | te bepalen | M, C | – | Energie en grondstoffen. Geen emissie-uitzondering, dus commerciële vertrouwelijkheid kan ingeroepen worden |
| `Observatie` | **volgt de feature of interest** | E/M/C | openbaar voor emissies en lozingen | Op een `Emissie` openbaar. Op een `Verbruik` zoals Verbruik |
| `ObservatieVerzameling` | volgt de feature of interest | | | |
| `Resultaat` | volgt de observatie | | openbaar (hoeveelheid, concentratie, debiet, duur) | |
| `ResultaatDataset` | volgt de inhoud | | de drie OIV-cubes openbaar | Een dataset bevat best maar één openbaarheidsniveau |
| `Monster` | volgt de observatie | | – | |
| `Uitvoerder` | openbaar als organisatie, afgeschermd als persoon | M / P | `imjv:controleInstantie` (labo) openbaar | De definitie zegt "persoon": nakijken of het om een organisatie of een natuurlijke persoon gaat |
| `Aangiftebundel`, `Aangifte` | metadata openbaar, document afgeschermd | M, C, P | dossier-URI en jaar openbaar (WFS `pf_imjv_exploitaties_<jaar>`) | Het volledige document kan vertrouwelijke delen en persoonsgegevens bevatten. Vrijgave van het document op aanvraag, na afweging |
| `Exploitatietoestandstuk` | afgeschermd | C, P | – | Voorblad en structuurdocumenten |

**Gevolg voor datasets en LDES-streams (voorstel):**
1. **Openbaar – structuur:** Exploitant (rechtspersoon), Exploitatielocatie, Exploitatie, Rubriek, Installatie, Emissiepunt, Meetpunt, Onttrekkingspunt, Uitwisselpunt en de openbare systeemeigenschappen.
2. **Openbaar – emissies en onttrekkingen:** Emissie en Onttrekking met hun observaties, resultaten en monsters. Dit voedt OIV (UC-08) en data.vlaanderen (UC-09).
3. **Afgeschermd:** Contactpersoon, Procesvariabele, Verbruik met zijn observaties, aangiftedocumenten en de klassen "te bepalen" tot er een beslissing is.

Omdat Observatie en Resultaat "volgen de feature of interest", hangt het openbaarheidsniveau van een observatie af van haar feature of interest (`sosa:hasFeatureOfInterest`), niet van haar klasse. Een stream kan dus niet op klasse alleen splitsen. Hij moet ook het type van de feature of interest bekijken.

**Open vragen bij deze indeling:**
- Welk artikel van W-15 gaat over de persoonlijke levenssfeer bij milieu-informatie?
- Moeten de locaties van grondwaterputten openbaar zijn?
- Welke systeemeigenschappen (`:parameter`) zijn openbaar?


**Vertrouwelijkheid aanvragen door de exploitant (redenering, 2026-12-07):**
- **Een aanvraag tot vertrouwelijkheid is op zich geen wettelijke basis om informatie niet openbaar te maken.** Het Bestuursdecreet (W-15) maakt onderscheid tussen bestuursdocumenten, milieu-informatie en emissiegegevens. Alleen de weigeringsgronden die daar voor de betreffende soort informatie gelden, kunnen openbaarheid beperken. De overheid toetst daaraan, niet de exploitant.
- **Voor emissiegegevens valt een aangevraagde vertrouwelijkheid onder geen enkele uitzondering op de openbaarheid.** De weigeringsgrond van commerciële of industriële vertrouwelijkheid is net een van de gronden die bij emissies niet ingeroepen kunnen worden (art. II.36, §2, tweede lid; Europese basis: Richtlijn 2003/4/EG (W-16), art. 4, lid 2, laatste alinea, nog na te kijken in de tekst).
- **Voor andere milieu-informatie en bestuursdocumenten** (bv. procesvariabelen, verbruik, procesbeschrijvingen) is een aanvraag hoogstens een signaal voor de afweging door de overheid. Ook dan beslist die afweging, niet de aanvraag.
- **Gevolgen voor het model en de streams:**
  - Een vlag "vertrouwelijk" die de exploitant zet, mag nooit automatisch emissiegegevens (Emissie, de observaties en resultaten erop, Emissiepunt) uit de openbare stream halen.
  - Zo'n vlag kan hoogstens bestaan bij de klassen die nu afgeschermd of te bepalen zijn. Daar dient ze als input voor de afweging, met de beslissing en de grond apart vastgelegd.
  - "Afgeschermd" in de tabel hierboven betekent dus: niet proactief publiceren, wel vrijgeven op aanvraag na afweging. Het betekent niet: geheim op vraag van de exploitant.
- **Vertrouwelijkheid in de EU-rapportage:** volgens W-02, art. 7 geeft de lidstaat per gegevenselement aan wat niet openbaar mag, met de reden, en verwijst daarbij naar art. 11 van de IEPR (W-01). Alleen die elementen worden weggelaten (zie UC-10). Nog na te kijken: of art. 11 van W-01 de weigeringsgronden van W-16 overneemt, inclusief de uitzondering voor emissies.

## D. Bewaring

### UC-05 — Archivering aangiftebundels (DAV)
- **Groep**: D. Bewaring
- **Doel / waarom**: ingediende aangiftebundels wettelijk archiveren
- **Actoren**: afnemer: DAV · eigenaar: open vraag
- **Trigger en frequentie**: open vraag
- **Data-scope**: open vraag
- **Kanaal en formaat**: open vraag
- **Standaarden**: open vraag
- **Structuur**: open vraag
- **Operationeel**: open vraag
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Bewaartermijn en archivering:** [to-be: wet] Bestuursdecreet (W-15) titel III, hoofdstuk 3, afdeling 5 (art. III.79–III.89/1) en het uitvoeringsbesluit W-18. Het Archiefdecreet van 2010 is opgeheven door W-15. Wat eruit volgt:
    - De bewaartermijn en de definitieve bestemming (vernietigen of permanent bewaren) staan niet in een wet. Ze staan in de **selectieregels** per categorie bestuursdocumenten (W-15 art. III.87). Die regels stelt de overheidsinstantie op samen met de selectiecommissie (art. III.88).
    - Vernietigen mag alleen volgens bekendgemaakte selectieregels (art. III.89 § 1). Zonder selectieregels alleen met toestemming van de selectiecommissie (art. III.89 § 3). De oude selectielijsten van de Archiefwet 1955 en het Archiefdecreet 2010 bleven gelden tot vijf jaar na de inwerkingtreding van die bepaling (art. III.89 § 2).
    - Selectieregels zijn ten hoogste vijf jaar geldig (art. III.87 § 3).
    - W-18 regelt zorg en beheer, het centrale register (hoofdstuk 3), het depot en de kwaliteitscriteria (hoofdstuk 4) en de selectiecommissies (hoofdstuk 6). De depotaanwijzing in W-18 art. 14–16 gaat over het agentschap Facilitair Bedrijf en vooral over **analoge** documenten.
    - [hypothese] DAV is het depot voor digitale bestuursdocumenten. Dat staat niet in W-18 art. 14–16 en moet nagevraagd worden.
    - Open vraag: bestaan er al selectieregels voor de categorie "milieujaarverslag/aangiftebundel" (Departement Omgeving), met bewaartermijn en bestemming?
  - **Openbaarheid van de gearchiveerde aangiftebundels:** het zijn bestuursdocumenten met milieu-informatie (W-15, W-16). De emissiegegevens erin blijven openbaar, ook na archivering.
  - **Rechtsgrond van de aangiftebundel:** [to-be: wet] W-08 art. 17, W-10, W-12 zoals gewijzigd door W-09. Voor gearchiveerde bundels van vóór RIE-IEPR: [IMJV: wet] W-13 en W-14.
- **Afhankelijkheden**: UC-03
- **Status / prioriteit**: open vraag
- **Open vragen**: open vraag

## E. Externe uitwisseling

### UC-06 — CSOR
- **Groep**: E. Externe uitwisseling
- **Doel / waarom**: open vraag
- **Actoren**: open vraag
- **Trigger en frequentie**: open vraag
- **Data-scope**: open vraag (in de repo staan codelijsten onder `src/main/input/cosr/`)
- **Kanaal en formaat**: open vraag
- **Standaarden**: open vraag
- **Structuur**: open vraag
- **Operationeel**: open vraag
- **Juridisch**: open vraag. Er is nog geen wettekst gekoppeld, omdat doel en richting van de uitwisseling niet gekend zijn. Gaat het om openbare informatie, dan gelden W-15 en W-16
- **Afhankelijkheden**: UC-01
- **Status / prioriteit**: open vraag
- **Open vragen**: gaat de data naar binnen, naar buiten of beide?

### UC-07 — VITO
- **Groep**: E. Externe uitwisseling
- **Doel / waarom**: open vraag
- **Actoren**: afnemer: VITO
- **Trigger en frequentie**: open vraag
- **Data-scope**: open vraag
- **Kanaal en formaat**: open vraag
- **Standaarden**: open vraag
- **Structuur**: open vraag
- **Operationeel**: open vraag
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Welke gegevens gedeeld mogen worden:** W-15 en W-16. Openbare gegevens (emissies, structuur) mogen zonder meer. Voor afgeschermde gegevens (zie UC-04) is een aparte grondslag of overeenkomst nodig.
  - Open vraag: is er een overeenkomst met VITO, en voor welk doel worden de gegevens gebruikt (bv. ondersteuning van de EU-rapportage, W-01/W-02)?
- **Afhankelijkheden**: UC-01, UC-04
- **Status / prioriteit**: open vraag
- **Open vragen**: open vraag

## F. Publicatie

### UC-08 — Publicatie – OIV
- **Groep**: F. Publicatie
- **Doel / waarom**: emissies per bedrijf en per stof publiek raadpleegbaar maken op kaart en in grafiek
- **Actoren**: afnemer: publiek, via Omgevingsinformatie Vlaanderen · leverancier: IMJV · eigenaar: open vraag (de dataset-sleutels beginnen met `vmm-`)
- **Trigger en frequentie**: jaarlijks per MJV-cyclus (veronderstelling)
- **Data-scope**: zie "Huidige publicatie" hieronder
- **Kanaal en formaat**: JSON-API achter de OIV-viewer, en WMS/WFS-lagen op Mercator
- **Standaarden**: OGC WMS/WFS. Stoffen als URI uit `data.omgeving.vlaanderen.be/id/concept/chemische_stof/<InChIKey>`
- **Structuur**: per dataset dimensies + aggregatie per jaar (zie hieronder)
- **Operationeel**: open vraag
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Actieve openbaarheid van emissiegegevens:** W-15 en W-16. Emissies vallen onder de ruimere openbaarheid (art. II.36, §2, tweede lid). Een vertrouwelijkheidsaanvraag van de exploitant is geen grond om ze weg te laten (zie UC-04).
  - **Rechtsgrond van de gegevens:** [to-be: wet] W-08 art. 17, W-10, W-12 zoals gewijzigd door W-09. De historiek tot 2021 is verzameld onder [IMJV: wet] W-13 en W-14.
  - De datasets hebben eigen disclaimers (lucht, water).
- **Afhankelijkheden**: UC-01, UC-04
- **Geografie**: **verplicht**. Puntgeometrie in Lambert 72 voor exploitatie en emissiepunt, plus gemeente en provincie met NIS-code (zie "Geografische vereisten")
- **Status / prioriteit**: **de emissiedatasets lopen maar tot 2021**. 2022 en later ontbreken nog. De API werkt (getest met 1,2-dichloorethaan: 8 exploitaties, cijfers voor 2008–2021)
- **Open vragen**: wie levert deze datasets vandaag aan (VMM)? Hoe worden ze bijgewerkt? Wat is de oorzaak van de achterstand?

#### Huidige publicatie (bevraagd op 2026-12-07)

Domeinpagina: https://informatie.omgeving.vlaanderen.be/gegevens/domeinen/gebiedsbeheer_rapportering

API: `https://informatie.omgeving.vlaanderen.be/api/domeinen/gebiedsbeheer_rapportering/datasets/<sleutel>/{configuraties|aggregaties|locaties|geoms}`

| Dataset (sleutel) | Naam | Jaren | Eenheid | Locatie | Dimensies |
|---|---|---|---|---|---|
| `vmm-luchtemissie-detail` | Uitstoot lucht | 2008–2021 | ton | exploitatie → emissiepunt | stof (80), jaar, gemeente, provincie, bedrijf (574), oorsprong emissie, aard emissie, bepalingsmethode (16) |
| `vmm-wateremissie-detail` | Water – bruto-vrachten | 2004–2021 | kg | exploitatie → emissiepunt | stof (108), jaar, gemeente, provincie, type emissiepunt (lozingsplaats), lozingstype, bedrijf (936), bepalingsmethode |
| `vmm-wateremissie-som` | Water – netto-vrachten | 2004–2021 | kg | exploitatie | stof (108), jaar, gemeente, provincie, lozingstype (lozend/transfer), bedrijf (936), bepalingsmethode |

De codelijsten die gebruikt worden:
- **Stoffen**: `https://data.omgeving.vlaanderen.be/id/concept/{chemische_stof|sommatie_stoffen|fysico-chemisch}/...`
- **Bedrijf**: `https://data.cbb.omgeving.vlaanderen.be/id/exploitant/...`
- **Oorsprong, aard, lozingsplaats, lozingstype, bepalingsmethode**: `https://data.imjv.omgeving.vlaanderen.be/id/concept/...`

#### Bron van de OIV-publicatie: publieke graph `imjv-vmm-publiek`

De drie OIV-datasets komen uit een publieke graph in IMJV-Virtuoso, als RDF Data Cube:
- endpoint `https://data.imjv.omgeving.vlaanderen.be/sparql`, zonder login
- graph `https://data.imjv.omgeving.vlaanderen.be/id/graph/imjv-vmm-publiek`
- cubes `https://data.imjv.omgeving.vlaanderen.be/id/kubus/{vmm-luchtemissie-detail, vmm-wateremissie-detail, vmm-wateremissie-som}`
- verslagjaren 2004–2021 (`imjv:ExploitatieStaat` `imjv:tijdsperiode`)

Aantallen (2026-12-07): 509.934 `qb:Observation`, 359.327 `imjv:Waarde`, 56.768 `imjv:EmissiepuntStaat`, 51.742 `imjv:Emissie`, 17.606 `imjv:ExploitatieStaat`, 15.157 `imjv:GeleideLozing`, 7.900 `imjv:Emissiepunt`, 1.902 `imjv:Exploitatie`, 2.005 `locn:Address`, 1.032 `imjv:AbnormaleLozing`, 568 `imjv:OpgenomenOppervlaktewater`.

Grote aggregaties over de hele graph lopen in een timeout. Bevraag per exploitatie of per resource.

**Een observatie in de cube** (`qb:Observation`):

| Property | Voorbeeld | Betekenis voor OIV | riepr.ttl |
|---|---|---|---|
| `qb:dataSet` | `…/kubus/vmm-luchtemissie-detail` | welke dataset | `qb:dataSet` → `:ResultaatDataset` |
| `imjv:hoeveelheid` | 0 | de waarde (som) | `qudt:numericValue` |
| `sdmx-attribute:unitMeasure` | `…/concept/eenheid/Ton_per_jaar`, `kg_per_jaar` | eenheid | `qudt:hasUnit` |
| `imjv:substantie` | `…/concept/sommatie_stoffen/nox` | stof | `sosa:observedProperty` / `vocab:variabele` |
| `imjv:tijdsperiode` | 2009 | jaar | `:verslagjaar` |
| `dct:spatial` | `http://vocab.belgif.be/auth/refnis2019/10000` en `…/11035` | **provincie en gemeente als NIS-code** | ontbreekt |
| `imjv:bepalingsMethode` | `…/concept/overige_meetmethode`, `meetgegevens` | bepalingsmethode | `vocab:soortWaartbepaling` (te bevestigen) |
| `imjv:exploitatie` / `imjv:exploitatieToestand` | `…/exploitatie/<cbb>` en `…/jaar/<jaar>` | exploitatie | `:Exploitatielocatie` / `:Exploitatie` |
| `imjv:emissiepunt` / `imjv:emissiepuntToestand` | `…/emissiepunt/<cbb>/1` en `…/jaar/<jaar>` | emissiepunt (niet bij netto water) | `:Emissiepunt` |
| `imjv:meetputType` (netto water) | `…/concept/lozend`, `transfer` | lozingstype netto | te bevestigen |
| `schema:about` | `…/emissie/…` of `…/lozing/…` | de emissie of lozing (zie hieronder) | `sosa:hasFeatureOfInterest` → `:Emissie` |
| `dct:source` | `…/document/dossier/2009_<cbb>` | het IMJV-dossier | `:Aangifte` / `:Aangiftebundel` |
| `imjv:concentratie` | URI | concentratie (extra) | – |
| `imjv:controleInstantie` | "tauw" | wie de meting uitvoerde (extra) | `prov:wasAssociatedWith` → `:Uitvoerder` |
| `imjv:meetfrequentie` (water) | 0 | extra | `vocab:meetfrequentie` |

**De emissie** (`imjv:Emissie`, via `schema:about`): `dct:type` (= **aard**: geleid, niet-geleid, abnormaal), `imjv:emissieContext` (= **oorsprong**: energieproductie, fakkel, ...), `imjv:uitGestotenDoor` (emissiepunt), `imjv:debiet`, `imjv:emissieDuur`, `imjv:periode`, `imjv:ritme`, `imjv:inDrogeToestandOpgegeven`. Bij water staan in de plaats daarvan `imjv:GeleideLozing`, `AbnormaleLozing` en `OpgenomenOppervlaktewater`.

**Het emissiepunt** (`imjv:EmissiepuntStaat`): `rdfs:label`, `imjv:exploitatie`, `imjv:tijdsperiode`, `dct:isVersionOf`, `imjv:gekoppeldeActiviteit`, `imjv:lozingsplaats`, `imjv:meetputType`, **`locn:geometry` (WGS84) en `imjv:lambertWktString` (Lambert 72)**. Beide geometrieën zijn ingevuld, bv. ADVARIO `…/emissiepunt/00124526000396/1/jaar/2021` → `POINT(145223 222455)`.

**Let op, de nummering van emissiepunten verschilt.** De publieke graph gebruikt voor ADVARIO `…/emissiepunt/00124526000396/1`. De interne bron waarop de huidige dump gebaseerd is gebruikt `…/emissiepunt/00124526000396/6732`. Er is een mapping nodig tussen beide nummeringen, of een keuze voor één ervan. Anders sluiten de historische OIV-reeksen niet aan op de nieuwe data.

**Gevolgen:**
- Gemeente en provincie hoeven niet ruimtelijk afgeleid te worden: de bron levert ze al als NIS-code (`dct:spatial`, refnis2019). In het model ontbreekt daar nog een plek voor.
- Voor de historische migratie (UC-02) is deze graph de meest volledige publieke bron voor 2004–2021, mét geometrie in Lambert 72.

#### Databehoeften

De velden komen uit de configuratie van de datasets, uit de antwoorden van de API (`geoms`, `locaties`, `aggregaties`) en uit de WFS-laag.

**Hoe de API werkt** (getest op 2026-12-07):
- **Filters gebruiken de naam van een waarde, niet de URI.** Bijvoorbeeld `substantie=1,2-dichloorethaan`, `emissie-aard=Geleide emissie`, `organisatie=INOVYN Belgium`. De URI's uit de configuratie worden niet aanvaard.
- **Het jaarbereik** gaat via `jaar.min` en `jaar.max`.
- **Een locatie kiezen** gaat via `locatieId=<URI>` en `locatieType=site|punt`.

Voorbeeld van het verloop:
- `geoms` geeft de exploitaties (`site`), met daaronder de emissiepunten (`punt`). Telkens met `@id`, `label` en geometrie als WKT in Lambert 72.
- `locaties` geeft bij een site: `ve_nummer`, `address` (locn:Address, label), `gemeente` en `provincie` (label + NIS-code) en `seealso` (de IMJV-exploitatie, per jaar).
- `aggregaties` geeft de som per jaar (`facet`, `som`) in ton of kg. Bij water staan er ook `subFacets.lozingstype` in.

**Geografische vereisten (verplicht voor OIV):**
- **Geometrie is vereist** voor elke exploitatie (site) en elk emissiepunt. Zonder geometrie verschijnt een locatie niet op de kaart en kan ze niet geselecteerd worden. Bij netto water volstaat de exploitatie.
- **Vorm en coördinatenstelsel:** een punt als WKT in **Lambert 72 (EPSG:31370)**, bijvoorbeeld `POINT(143024.25 227370)`.
- **Gemeente en provincie** zijn nodig met naam en NIS-code, als filter en in de locatiedetails.
- **Het adres** van de exploitatie is nodig als `locn:Address` met een label.

**Afstand tot het huidige model en de dumps (vastgesteld op 2026-12-07):**
- **In `riepr.ttl` is `ogc:hasGeometry` optioneel** (0..1) bij alle systemen en bij `:Exploitatielocatie`. Voor OIV is het verplicht. Dat moet een verplichting worden, minstens in een SHACL-profiel voor publicatie.
- **In de huidige dumps is ongeveer 90% van de geometrieën leeg.** Van de 5542 `ogc:asWKT`-waarden in `src/main/input/imjv-transformed/dump/*.ttl` zijn er 5003 `"EMPTY"`. In `all.ttl` zijn **alle geometrieën van systemen leeg**: emissiepunten (3437), pompputten (895), lozingspunten (345) en peilputten (310). Alleen de exploitatielocaties (538, `data.vlaanderen.be/id/geometry/<ve-nummer>`) hebben een punt. OIV toont wél coördinaten voor emissiepunten.
- **Waar de coördinaten zitten (onderzocht op 2026-12-07):** in IMJV-Virtuoso, op de jaarinstantie van het systeem (`…/emissiepunt/<cbb>/<id>/jaar/<jaar>`, type `imjv:EmissiepuntStaat`, `LozingspuntStaat`, `PompputStaat`, `PeilputStaat`):
  - `locn:geometry`: punt in **WGS84**, als literal van type `virtrdf:Geometry`. Ingevuld bij emissiepunten, pompputten en peilputten.
  - `imjv:lambertWktString`: hetzelfde punt in **Lambert 72**, als gewone tekst. Alleen bij een deel van de lozingspunten.
  - Bron: lokale broncopieën in `src/main/output/turtle/imjv-transformed/code/source/*.ttl` (bv. `1.ttl`, `9.ttl`, `10.ttl`). Het publieke endpoint `/sparql` geeft anoniem niets terug, en de LOD-pagina's (`/doc/...`) bevatten alleen metadata.
- **De coördinaten gaan verloren in de CONSTRUCT-query, niet in de bron.** Voorbeeld: `emissiepunt/01787986000160/13005/jaar/2021` heeft in de bron `POINT(5.1554 51.1884)`, maar in `all.ttl` `"EMPTY"`. In `dump/bin/construct_deployment.rq` worden de systeemgeometrieën (`?systeem_wkt`, `?pompput_wkt`, `?peilput_wkt`) als ruwe Virtuoso-geometrie in een subquery geprojecteerd. Pas daarna worden ze in `OPTIONAL { BIND(STRDT(bif:st_astext(...))) }` omgezet. De geometrie van de exploitatielocatie zit in het hoofdpatroon en komt wél goed door. **Vermoedelijke oorzaak** (nog te testen met `/sparql-auth`): Virtuoso verliest geometriewaarden die uit een subquery geprojecteerd worden. **Voorgestelde oplossing:** `bif:st_astext()` al in de subquery toepassen, de CRS-IRI toevoegen, en `imjv:lambertWktString` gebruiken waar die aanwezig is.
- **Tegenspraak met `documentatie/datamodel/afname/migratie.md`:** daar staat dat lozingspunten geen coördinaten hebben. In Virtuoso hebben sommige lozingspunten er toch één, via `locn:geometry` en `imjv:lambertWktString`.
- **Het coördinatenstelsel verschilt.** De ingevulde geometrieën in de dumps staan in WGS84 lengte/breedte (`POINT(4.50 51.21)`), zonder CRS-IRI in de literal. OIV gebruikt Lambert 72. Er is een afspraak nodig over het CRS (opslaan en/of omzetten) en over het vermelden van de CRS-IRI in `ogc:wktLiteral`.
- **Gemeente en provincie met NIS-code** zitten niet in het model. Afleiden uit de geometrie (ruimtelijke join) of uit het adres.

**Steekproef: ADVARIO STOLTHAVEN ANTWERP** (`exploitatie/00124526000396`, 1,2-dichloorethaan, lucht), vergeleken met `all.ttl`:

| | OIV | dump `all.ttl` |
|---|---|---|
| naam | ADVARIO STOLTHAVEN ANTWERP | ADVARIO STOLTHAVEN ANTWERP, plus de vroegere naam OILTANKING STOLTHAVEN ANTWERP |
| geometrie site | `POINT(144684.23 222021.61)` (Lambert 72) | `POINT(4.2925 51.3080)` (WGS84) |
| geometrie emissiepunten | ingevuld | `EMPTY` (bv. `…/emissiepunt/00124526000396/6732/jaar/2021`) |
| adres | Scheldelaan 450, 2040 Antwerpen | `locn:address` aanwezig |
| gemeente/provincie + NIS | Antwerpen 11002 / 10000 | ontbreekt |
| jaren | 2008–2021 | alleen 2021 |
| luchtemissies 1,2-DCE | 0,224–4,14 ton/jaar | geen observaties |

**Wat de dump inhoudt** (`all.ttl`): 564 exploitatielocaties, alleen verslagjaar 2021. 11.807 observaties: lozend 6696, transfer 3950, oppompend 1113, en **maar 48 luchtemissies (geleide emissies)**. De dump volstaat dus nog niet om de luchtdataset van OIV te voeden. Lucht en meerdere jaren moeten mee in de CONSTRUCT-queries (zie ook UC-02).

**Gevolgen voor de levering:**
- **De dimensie "Bedrijf" is de exploitant, niet de exploitatie.** INOVYN Belgium heeft exploitant `…/exploitant/00625535000032`, maar de site is exploitatie `…/exploitatie/00625535000133`. Bij het aanleveren moet je beide kunnen geven.
- **De URI's van exploitaties komen uit CBB.** Die van emissiepunten volgen het IMJV-patroon `data.imjv…/id/emissiepunt/<cbb-nr>/<volgnr>`. Er moet een afspraak komen over de URI's in RIE-IEPR: dezelfde URI's houden, of een mapping voorzien.

**Emissiedatasets (lucht, water bruto, water netto)**

| Veld (OIV) | Betekenis | Type / codelijst | Verplicht | riepr.ttl | Status mapping |
|---|---|---|---|---|---|
| `substantie` | verontreinigende stof | URI `data.omgeving.vlaanderen.be/id/concept/{chemische_stof,sommatie_stoffen,fysico-chemisch}` | ja | `sosa:observedProperty` / dimensie `vocab:variabele` | te bevestigen: dezelfde codelijst? |
| waarde | emissie per jaar (som) | decimaal, ton (lucht) of kg (water) | ja | `:Resultaat` `qudt:numericValue` + `qudt:hasUnit` | gedekt. Omrekening naar ton/kg en optelling zijn afgeleid |
| `jaar` | rapporteringsjaar | gYear, 2004/2008–2021 | ja | `:verslagjaar` | gedekt |
| compartiment | lucht of water (impliciet: aparte dataset) | – | ja | dimensie `vocab:drager` | te bevestigen |
| `organisatie` | bedrijf = **exploitant** (niet de exploitatie) | URI `data.cbb.omgeving.vlaanderen.be/id/exploitant/<cbb-nr>`. Gefilterd wordt op de naam | nee | `:Exploitant` (`prov:hadPrimarySource` → CBB). Koppeling via `:Exploitatielocatie` `prov:wasAttributedTo` | gedekt |
| site `@id`, `label`, `geometrie` | exploitatie op kaart | CBB-URI `…/id/exploitatie/<cbb-nr>`, WKT-punt in Lambert 72 | ja | `:Exploitatie` → `ssn:deployedOnPlatform` → `:Exploitatielocatie` `ogc:hasGeometry` | **in het model maar optioneel. In de dumps grotendeels leeg en in WGS84** (zie "Geografische vereisten"). URI-strategie te bevestigen |
| site `ve_nummer` | KBO-vestigingsnummer | tekst | nee | `:Exploitatielocatie` `adms:identifier` / `prov:hadPrimarySource` | te bevestigen |
| site `address` | adres | locn:Address, label | nee | `:Exploitatielocatie` `locn:address` | gedekt |
| site `seealso` | link naar de IMJV-exploitatie (per jaar) | URI | nee | – | te bevestigen: wat komt hiervoor in de plaats? |
| punt `@id`, `label`, `geometrie` (niet bij netto water) | emissiepunt op kaart | IMJV-URI `…/id/emissiepunt/<cbb-nr>/<volgnr>`, WKT-punt | ja | `:Emissiepunt` `rdfs:label`, `ogc:hasGeometry` | **in het model maar optioneel. In de dumps grotendeels leeg en in WGS84** (zie "Geografische vereisten"). URI-strategie te bevestigen |
| `gemeente` | gemeente van site/punt | label + NIS-code | nee | ontbreekt (bron: `dct:spatial` refnis2019) | ontbreekt in het model. De bron levert de NIS-code al |
| `provincie` | provincie | label + NIS-code | nee | ontbreekt (bron: `dct:spatial` refnis2019) | ontbreekt in het model. De bron levert de NIS-code al |
| `emissie-oorsprong` (lucht) | fakkel, opslag en overslag, productie-eenheid, productie van energie, ... | URI `data.imjv…/id/concept/*` | nee | `:Proces` `dct:type` of `vocab:herkomst` | te bevestigen |
| `emissie-aard` (lucht) | geleid, niet-geleid, abnormaal | URI `data.imjv…/id/concept/*` | nee | `:Emissiepunt` `dct:type`? | te bevestigen |
| `lozingsplaats` (water bruto) | type emissiepunt: collector, oppervlaktewater, grondwater, ... | URI `data.imjv…/id/concept/*` | nee | `:Emissiepunt` / `:Uitwisselpunt` `dct:type` | te bevestigen |
| `lozingstype` (water) | geleid lozend, geleid transfer, abnormaal, opgenomen oppervlaktewater. Netto: lozend/transfer | URI `data.imjv…/id/concept/water/*` | nee | `:Uitwisselpunt` (transfer)? | te bevestigen |
| `bepalingsmethode` | gemeten, berekend, geschat. Lucht: 16 methodes | URI `data.imjv…/id/concept/*` | nee | dimensie `vocab:soortWaartbepaling` / `sosa:usedProcedure` | te bevestigen: twee verschillende codelijsten (lucht en water) |
| netto-vracht | bruto-vracht min de vracht van opgenomen water | berekend | – | – | afgeleid. Rekenregel nog op te vragen |

**WFS-laag `pf_imjv_exploitaties_<jaar>`**

| Veld | Voorbeeld | riepr.ttl | Status mapping |
|---|---|---|---|
| `uri` | `https://data.imjv.omgeving.vlaanderen.be/id/document/dossier/2024_01785509000177` | `:Aangiftebundel` / `:Aangifte` | te bevestigen: welke URI vervangt dit? |
| `titel` | "DURACELL BATTERIES - 01785509000177" | afgeleid uit label + identifier | afgeleid |
| `rapporteringsjaar` | 2024 | `:verslagjaar` | gedekt |
| `exploitatie` | DURACELL BATTERIES | `:Exploitatie` `rdfs:label` | gedekt |
| `cbb_nr_exploitatie` | 01785509000177 | `:Exploitatie` `adms:identifier` | gedekt |
| `vestigingsnummer` | 2.001.330.922 | `:Exploitatielocatie` `adms:identifier` / `prov:hadPrimarySource` (KBO-vestiging) | te bevestigen |
| geometrie | punt | `:Exploitatielocatie` `ogc:hasGeometry` | in het model maar optioneel. Coördinatenstelsel te bevestigen |

Kaartlagen die de viewer gebruikt (Mercator, publiek):
- `https://mercator.vlaanderen.be/raadpleegdienstenmercatorpubliek/pf/pf_imjv_exploitaties_<jaar>/wms` (en `/wfs`), één laag per jaar van 2004 tot 2024. Per exploitatie: `uri` (LOD-fiche `https://data.imjv.omgeving.vlaanderen.be/id/document/dossier/<jaar>_<cbb-nr>`), titel, rapporteringsjaar, exploitatie, cbb_nr_exploitatie, vestigingsnummer. Voor 2024 zijn dat 3051 exploitaties.
- Ook gebruikt: `pf/pf_gpbv/wms` (GPBV), `pf/pf_seveso_con/wms` (Seveso), `lu/lu_omv_iioa_v2/wms`

### UC-09 — Publicatie – data.vlaanderen
- **Groep**: F. Publicatie
- **Doel / waarom**: MJV-data publiceren als open data
- **Actoren**: afnemer: publiek
- **Trigger en frequentie**: open vraag
- **Data-scope**: open vraag (welke data is openbaar en welke vertrouwelijk?)
- **Kanaal en formaat**: open vraag (LDES, dump, SPARQL?)
- **Standaarden**: OSLO, DCAT-AP
- **Structuur**: open vraag
- **Operationeel**: open vraag
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **Wat als open data gepubliceerd mag worden:** W-15 en W-16. Alleen de openbare streams uit UC-04.
  - **Licentie:** [to-be: wet] Bestuursdecreet (W-15) titel II, hoofdstuk 4 (art. II.52–II.66) en het uitvoeringsbesluit W-19:
    - De overheidsinstantie staat onvoorwaardelijk hergebruik toe of gebruikt een **modellicentie** (W-15 art. II.61 § 3).
    - De modellicenties staan in W-19 art. 7: de modellicentie voor gratis hergebruik (bijlage 2), **Creative Commons Naamsvermelding 4.0** (art. 7, 2°/1, toegevoegd voor de hoogwaardige datasets) en de modellicentie voor hergebruik tegen vergoeding (bijlage 3).
    - **Hoogwaardige datasets:** de HVD-verordening (W-21, op basis van de Open Data-richtlijn W-20) noemt in de categorie "Aardobservatie en milieu", onderdeel emissies, de gegevens van Richtlijn 2010/75/EU (art. 24, 32, 55, 72) en Verordening 166/2006 (E-PRTR, art. 7). Voor hoogwaardige datasets gelden: kosteloos hergebruik, machineleesbaar formaat, beschikbaar via API's en als bulkdownload (W-15 art. II.62/3–II.62/4), en een licentie CC BY 4.0 of minder beperkend (W-21 art. 4).
    - [afgeleid] De openbare MJV-data die naar de EU gerapporteerd worden, vallen dan onder de HVD-regels: publicatie via API (bv. LDES), kosteloos, onder CC BY 4.0 of de modellicentie voor gratis hergebruik.
    - W-21 verwijst naar de E-PRTR-verordening 166/2006, die de IEPR intrekt vanaf 1.1.2028. Volgens W-01 art. 20 gelden verwijzingen naar 166/2006 dan als verwijzingen naar de IEPR, volgens de concordantietabel in bijlage III. Art. 7 van 166/2006 komt overeen met IEPR art. 6, lid 10, en art. 7. [afgeleid] De HVD-verplichting schuift dus mee naar de IEPR-rapportage.
    - De IEPR verplicht de lidstaat bovendien om de gerapporteerde gegevens "doorlopend, kosteloos en zonder dat toegang afhankelijk is van registratie" ter beschikking te stellen (W-01 art. 10, lid 3).
- **Afhankelijkheden**: UC-01, UC-04
- **Status / prioriteit**: open vraag
- **Open vragen**: open vraag

### UC-10 — Publicatie – andere
- **Groep**: F. Publicatie
- **Doel / waarom**: open vraag (E-PRTR/IED-rapportering aan de EU? INSPIRE?)
- **Actoren**: open vraag
- **Trigger en frequentie**: open vraag
- **Data-scope**: open vraag
- **Kanaal en formaat**: open vraag
- **Standaarden**: open vraag
- **Structuur**: open vraag
- **Operationeel**: open vraag
- **Juridisch** (koppeling is een voorstel, juridisch na te kijken):
  - **EU-rapportage onder de IEPR:** W-01 (van toepassing vanaf 1.1.2028), W-02 (formaat, frequentie, lijst van grondstoffen; trekt W-03 in), W-07 (definities site/facility/installation).
  - **Tot dan, en voor de historiek:** W-04 (E-PRTR) en W-03.
  - **RIE-rapportage:** W-05 en W-06.
  - **Vertrouwelijkheid in de EU-rapportage:** nog na te kijken in W-01 en W-02, en of die aansluit bij W-16.
- **Afhankelijkheden**: UC-01, UC-04
- **Status / prioriteit**: open vraag
- **Open vragen**: misschien opsplitsen per afnemer zodra die gekend zijn

#### Databehoeften EU-rapportage onder de IEPR (W-01, W-02)

**Bron:** uitvoeringsbesluit (EU) 2026/2267 (W-02), gelezen via LawPlayer (https://lawplayer.com/eu/act/32026D2267 en de bijlagepagina's, stand 2026-10-22). EUR-Lex gaf op 2026-12-07 een leeg antwoord. Controleer de letterlijke tekst dus nog op EUR-Lex.

**Niet gelezen**, want de servers gaven HTTP 503 op 2026-12-07:
- de EEA/ETC-richtlijn "site, facility and installation reporting guidance v1.1" (https://www.eionet.europa.eu/reportnet/industrial-reporting/site-facility-and-installation-reporting-guidance-v1-1.pdf)
- de "EU Registry Manual for Reporters v1.12" (https://cdr.eionet.europa.eu/help/euregistry/Documents/EU%20Registry_Manual%20for%20Reporters_v1.12.pdf)
- de IEPR-"Manual for reporters" v0.9 (https://industry.eea.europa.eu/industrial-emissions/reporting/)

Juist daar staan de regels voor de stabiliteit van identifiers en de codelijsten. Opnieuw proberen.

##### Kalender en regels (artikels van W-02)

| Onderwerp | Regel |
|---|---|
| Eerste verslagjaar | 2027 voor bijlagen I, II, IV, VI en VII; 2028 voor bijlage V (grondstoffen). Varkens en pluimvee die op 3.8.2024 niet onder de RIE vielen: 2030–2032, gefaseerd naar grootte (art. 4) |
| Termijnen | Bijlage I (administratief) uiterlijk **30 september** van het jaar na het verslagjaar. Bijlagen II, IV, V, VI en VII (thematisch) uiterlijk **30 november** (art. 1–2) |
| Hulpmiddel | Het elektronische rapportagehulpmiddel van de Commissie. Vanaf verslagjaar 2028 levert de Commissie met het EEA vooraf ingevulde sjablonen voor bijlage I, op basis van de gegevens van 2027 (art. 5) |
| Stroomgebieden | Vanaf 2027 worden installaties op basis van hun coördinaten aan een stroomgebiedsdistrict (WISE-codes) toegewezen (art. 5) |
| Onder de drempel | De lidstaat meldt dat uitstoot of transfers onder de drempel blijven: elk jaar, of alleen de eerste keer (art. 6) |
| Vertrouwelijkheid | Per facility, installatie en installatiedeel geeft de lidstaat aan welke **gegevenselementen** niet openbaar mogen, met de reden. Alleen die elementen worden weggelaten (art. 7, met verwijzing naar art. 11 van de IEPR). Volgens de gelezen tekst verwijst W-02 niet rechtstreeks naar Richtlijn 2003/4/EG (W-16) |
| Intrekking | 2019/1741 (W-03) ingetrokken met ingang van 31.12.2027. W-02 van toepassing vanaf 1.1.2028 (art. 8–9) |
| Activiteiten | Gerapporteerd met de nomenclatuur van bijlage III, codes zoals `A-1.1`, `A-2.2`, `B-1` en `F-1` (art. 3) |

Opvallend: art. 4 vraagt een eerste rapportage over 2027, terwijl W-02 pas vanaf 1.1.2028 van toepassing is. In de tekst die gelezen werd, wordt dat niet verklaard. Na te kijken.

##### Bijlage I: administratieve gegevens (per object)

In de gelezen tekst staat **geen kolom verplicht/optioneel en geen codelijst** per veld. Die informatie hoort in de EEA-documentatie die niet gelezen kon worden.

| Nr. | Veld (W-02) | riepr.ttl | Status mapping |
|---|---|---|---|
| 1.1 | Country identifier | vaste waarde `BE` | afgeleid |
| 1.2 | Reporting year | `:verslagjaar` / jaar van de `:Exploitatie` | gedekt |
| **Facility** | | **`:Exploitatie`?** De W-07-definities bepalen of het om de exploitatie of de exploitatielocatie gaat | **te bevestigen** |
| 2.1 | inspireId | `:inspireId` (zonder domein in het model) | **ontbreekt als verplicht en stabiel veld**, zie "Identifiers" |
| 2.2 | Name of the facility | `rdfs:label` | gedekt |
| 2.3 | Parent company name | – | **ontbreekt** |
| 2.4 | Owner or operator | `:Exploitant` (via `:Exploitatielocatie` `prov:wasAttributedTo`) | gedekt |
| 2.5 | Address | `:Exploitatielocatie` `locn:address` | gedekt |
| 2.6 | Function (NACE codes) | `:Exploitatie` `org:classification` (hoofdactiviteit, NACE 2.1 geïmporteerd) | gedekt voor één code. Te bevestigen of er meer dan één nodig is |
| 2.7 | Activiteit van bijlage I IEPR (hoofdactiviteit) | `:Proces` type hoofdactiviteit met `:rubriek` (VLAREM-rubriek) | **mapping ontbreekt**: VLAREM-rubriek → bijlage III-code |
| 2.8 | Status | `adms:status` (`:inGebruik`, `:voorgesteld`, `:ontmanteld`, `:definitiefUitDienst`) | te bevestigen: mapping naar de EU-codelijst |
| 2.9 | Site inspireId | `:Exploitatielocatie` `:inspireId` | ontbreekt als verplicht veld |
| 2.10 | Date of start of operation | – (`:inGebruikVanaf` bestaat alleen op `:Proces`) | **ontbreekt** |
| **Installation** | | **`:Installatie`** (type `gpbv`) | te bevestigen (W-07) |
| 3.1 | inspireId | `:inspireId` | ontbreekt als verplicht en stabiel veld |
| 3.2 | Geometry: middelpunt, **ETRS89 (EPSG:4258), 5 decimalen** | `ogc:hasGeometry` (0..1) | **omzetting nodig**: het model en de dumps gebruiken Lambert 72 (EPSG:31370) of WGS84. De geometrie moet verplicht worden |
| 3.3 | Name of the installation | `rdfs:label` | gedekt |
| 3.4 | Activiteit van bijlage I IEPR (hoofd- en andere activiteiten) | `:Proces` hoofd- en nevenactiviteit met `:rubriek` | mapping ontbreekt (rubriek → bijlage III) |
| 3.5 | Status | `adms:status` | te bevestigen |
| 3.6 | Valt onder andere EU-wetgeving (ETS 2003/87/EG, 2024/3019, Seveso 2012/18/EU, MCP 2015/2193), met de ID's uit die dataflows | `adms:identifier` met schema? | **ontbreekt** |
| 3.7 | Date of start of operation | – | **ontbreekt** |
| **Installation part** | middelgrote stookinstallaties van 20 tot 50 MW (2015/2193) | `:Installatie` als subsysteem (`ssn:hasSubSystem`)? | te bevestigen |
| 4.1–4.5 | inspireId, naam, geometrie (EPSG:4258), status, startdatum | zoals bij de installatie | zoals bij de installatie |

##### Bijlage II: thematische gegevens

| Nr. | Veld (W-02) | riepr.ttl | Status mapping |
|---|---|---|---|
| 1.1–1.3 | Facility: inspireId, thematicId (optioneel), opmerkingen (optioneel) | `:inspireId`; thematicId bv. CBB-nummer of `:vlaanderenId` | te bevestigen |
| 2.1–2.2 | Installation: inspireId, thematicId (optioneel) | idem | te bevestigen |
| 2.3 | Stack height (optioneel) | `:Systeemeigenschap` met `:parameter :hoogte` op het **emissiepunt** | **niveauverschil**: de EU vraagt het per installatie, het model heeft het per emissiepunt. Regel nodig (hoogste schouw?) |
| 2.5 | Aantal bedrijfsuren (individuele waarden niet openbaar) | `:Procesvariabele`? | ontbreekt / te bevestigen |
| 3.1–3.4 | **Uitstoot naar lucht**: stofnaam (volgens bijlage II IEPR), onder de drempel, totale massa (**kg/jaar**, methode **M/C/E**), accidentele uitstoot (kg/jaar) | `:Emissie` + `:Observatie` + `:Resultaat`; stof = `sosa:observedProperty`; methode = `sosa:usedProcedure`; accidenteel = emissie van het type abnormaal | gedekt in structuur. **Mappings nodig**: stoffen-URI → IEPR-stoffenlijst; bepalingsmethode → M/C/E; ton → kg; **optellen van emissiepunt naar installatie** |
| 4.1–4.4 | **Uitstoot naar water**, idem | idem (lozend) | idem |
| 5.1–5.4 | **Uitstoot naar bodem**, idem | dimensie `vocab:drager`? | **ontbreekt in de huidige data**; drager bodem nakijken |
| 6.1–6.3 | **Transfer naar afvalwaterzuivering buiten de site**: stof, onder de drempel, massa (kg/jaar, M/C/E) | lozingen van het type `transfer` | gedekt in de bron. Mapping te bevestigen |
| 7.1–7.6 | **Gevaarlijk afval buiten de site**: binnenland/buitenland, nuttige toepassing (R)/verwijdering (D), ton/jaar; bij buitenland naam en adres van de verwerker en van de verwerkingssite, en (optioneel) de inspireId van de installatie van de verwerker | – | **ontbreekt**: afval komt niet voor in `riepr.ttl` |
| 8.1–8.3 | **Niet-gevaarlijk afval buiten de site**: R/D, ton/jaar, onder de drempel | – | **ontbreekt** |
| 9.1 | Productievolume, eenheid volgens bijlage IV (individuele waarden niet openbaar) | `:Procesvariabele` (output van een proces). Referentie [IMJV: wet]: het IMJV-deelformulier "Productievolumes" (W-17) vraagt vandaag E-PRTR-code, volume en eenheid per hoofd- en nevenactiviteit | te bevestigen. Vanaf verslagjaar 2027 omzetten van E-PRTR-code naar bijlage III en van de eenheid naar bijlage IV |
| 10.1 | Gebruik van relevante grondstoffen (bijlage V, ton; 0 als een grondstof niet gebruikt wordt; optioneel in 2027) | `:Verbruik` / `:Procesvariabele` (input) | te bevestigen. Codelijst van bijlage V nodig |
| 10.2 | Energieverbruik (bijlage VI, TJ per brandstoftype; afval als brandstof; hernieuwbare energie op de site; elektriciteit van het net; warmte van buiten) | `:Verbruik` | te bevestigen. Codelijst brandstoftypes nodig |
| 10.3 | Waterverbruik (bijlage VII, m³) | `:Onttrekking` / `:Verbruik` | te bevestigen |
| 11.1–11.4 | Bevoegde autoriteit onder de IEPR: naam, adres, e-mail, telefoon | – | vaste waarde, buiten het model |

**Openbaarheid in W-02 zelf:**
- **Niet openbaar volgens W-02:** de individuele waarden van bedrijfsuren (2.5) en productievolume (9.1). Dat sluit aan bij `:Procesvariabele` = afgeschermd in UC-04.
- **Vertrouwelijkheid per gegevenselement (art. 7):** voor emissies moet die beslissing de ruimere openbaarheid uit W-15 en W-16 respecteren (zie UC-04).

##### Identifiers: wat nodig is en wat ontbreekt

- **Wat W-02 zegt:** de `inspireId` moet voldoen aan de INSPIRE-richtlijn 2007/2/EG, zoals uitgewerkt in Verordening 1089/2010, bijlage IV, punt 8. Elke facility, installatie en installatiedeel heeft er een nodig. De facility verwijst bovendien naar de inspireId van haar site (2.9). De `thematicId` is optioneel.
- **Niet gevonden in W-02:** regels over stabiliteit over de jaren, over een wissel van exploitant, en over het formaat van `localId` en `namespace`. Die staan vermoedelijk in de EEA-documentatie die niet gelezen kon worden.
- **Uit voorkennis, niet nagekeken in de tekst:** INSPIRE eist dat een identifier uniek en persistent is gedurende de hele levenscyclus van het object, en opgebouwd uit `namespace` + `localId` (+ eventueel `versionId`). Daarnaast verwachten de EU-rapportages dat dezelfde facility jaar na jaar dezelfde inspireId krijgt, zodat de reeksen in het Industrial Emissions Portal doorlopen.
- **Gevolgen voor RIE-IEPR:**
  - `documentatie/applicatie/IDENTIFICATIE.md` stelt dat "het loket geen register is dat globaal uniek moet zijn". Voor de EU-rapportage moet RIE-IEPR (of een register waaraan het gekoppeld is) voor site, facility, installatie en installatiedeel wél een persistente, globaal unieke inspireId beheren.
  - Volgens `migratie.md` komen de INSPIRE-id's van de exploitatielocatie uit dOMG. Na te gaan: bestaan er ook al inspireId's voor facility, installatie en installatiedeel, en wie beheert de namespace voor Vlaanderen/België?
  - In het model hoort de inspireId bij het **tijdsloze object** (identity-URI), niet bij een jaarversie (`…/jaar/<jaar>` of `{issued}/{created}`).
  - `:inspireId` heeft in `riepr.ttl` nog geen domein en geen kardinaliteit. Voorstel: verplicht 1..1 op `Exploitatielocatie` (site), `Exploitatie` (facility, als dat de keuze wordt) en `Installatie`, minstens in een SHACL-profiel voor de EU-rapportage.
  - De nummering van emissiepunten in de IMJV-bronnen is niet stabiel (zie UC-08: `…/1` tegenover `…/6732`). Emissiepunten worden niet naar de EU gerapporteerd, maar de optelling per installatie hangt wel af van een stabiele koppeling emissiepunt → installatie.

**Open vragen:**
- Is de EU-"facility" `:Exploitatie` of `:Exploitatielocatie`, en is de EU-"site" `:Exploitatielocatie`? Te toetsen aan W-07.
- Hoe worden VLAREM-rubrieken gemapt naar de activiteitscodes van bijlage III?
- Wie levert de mapping van stoffen naar de IEPR-stoffenlijst, en van de bepalingsmethodes naar M/C/E?
- Komt afval (gevaarlijk en niet-gevaarlijk, R/D) in het model, of wordt het uit een andere bron gehaald?
- Wie rapporteert, en vanaf welk systeem: RIE-IEPR rechtstreeks, of via een nationaal (Belgisch) knooppunt?

---

## Bronnen

### Wetteksten

Aangeleverd op 2026-12-07. De Europese ELI's volgen het vaste EUR-Lex-patroon (`data.europa.eu/eli/…`). De pagina's op ejustice voor de Vlaamse teksten konden niet automatisch geopend worden. Daarom staat bij elke Vlaamse link hoe zeker hij is.

**Lokale kopieën:** alle W-bronnen staan als PDF of als geconsolideerde tekst in [`source/`](source/README.md) (gedownload op 2026-12-10).

#### Europese regelgeving

| ID | Tekst | ELI |
|---|---|---|
| W-01 | Verordening (EU) 2024/1244 (IEPR) | http://data.europa.eu/eli/reg/2024/1244/oj |
| W-02 | Uitvoeringsbesluit (EU) 2026/2267: formaat, frequentie en lijst van grondstoffen voor de IEPR-rapportage. Trekt UB 2019/1741 in | http://data.europa.eu/eli/dec_impl/2026/2267/oj |
| W-03 | Uitvoeringsbesluit (EU) 2019/1741 (oude E-PRTR-rapportage, ingetrokken) | http://data.europa.eu/eli/dec_impl/2019/1741/oj |
| W-04 | Verordening (EG) nr. 166/2006 (E-PRTR, ingetrokken door de IEPR) | http://data.europa.eu/eli/reg/2006/166/oj |
| W-05 | Richtlijn (EU) 2024/1785 (herziene RIE) | http://data.europa.eu/eli/dir/2024/1785/oj |
| W-06 | Richtlijn 2010/75/EU (RIE, basistekst) | http://data.europa.eu/eli/dir/2010/75/oj |
| W-07 | Commissiemededeling: richtsnoeren over de definities site/facility/installation (art. 13(h) IEPR) | http://data.europa.eu/eli/C/2025/6534/oj |

**Timing van de IEPR (W-01):** in werking getreden op 22.5.2024, van toepassing vanaf 1.1.2028 (bron: europa).

#### Vlaamse regelgeving: omzetting van RIE 2.0 en IEPR (2026)

| ID | Tekst | ELI | Status van de link |
|---|---|---|---|
| W-08 | **[to-be]** Decreet van 10 juli 2026 tot wijziging van het DABM en het Omgevingsvergunningendecreet (omzetting RIE 2.0) | https://www.ejustice.just.fgov.be/eli/decreet/2026/07/10/2026006084/staatsblad (gaf 404 op 2026-12-07); Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1042257&param=inhoud | Numac 2026006084 bevestigd via de Codex. Art. 17–19 gelezen in de Codex |
| W-09 | **[to-be]** BVR van 1 oktober 2026 tot wijziging van diverse besluiten inzake leefmilieu (omzetting RIE 2.0: VLAREM II/III e.a.) | https://www.ejustice.just.fgov.be/eli/besluit/2026/10/01/2026008277/staatsblad; Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1042467&param=inhoud | Numac bevestigd. Art. 13–14 en de toelichting erbij gelezen in de Codex |

**Decreet (W-08):** gepubliceerd in het Belgisch Staatsblad van 13 augustus 2026 (blz. 43798 e.v.), met referentie [C − 2026/006084]. Het numac 2026006084 in de ELI is daaruit afgeleid. Het decreet is rechtstreeks relevant voor het milieujaarverslag (bron: europa):
- **Art. 17** vervangt artikel 3.5.1 DABM. De Vlaamse Regering wijst de inrichtingen of activiteiten aan waarvan de exploitanten jaarlijks een milieujaarverslag moeten indienen, en bepaalt welke gegevens het bevat.
- **Art. 18** vervangt artikel 3.5.2 DABM, over meet- en rekenmethodes.
- **Art. 19** vervangt "integraal milieujaarverslag" en "geïntegreerd milieujaarverslag" door "milieujaarverslag".

**Besluit (W-09):** gepubliceerd op 20 november 2026, numac 2026008277. Volgens Prebes traden de meeste gewijzigde bepalingen in werking op 3 november 2026 (bron: prebes). Voor het MJV relevant (gelezen in de Codex):
- **Art. 13** wijzigt VLAREM II art. 4.1.8.1 (toepassingsgebied van het milieujaarverslag, onder meer M1/M2 in de zesde kolom van de indelingslijst).
- **Art. 14** vervangt art. 4.1.8.2: het milieujaarverslag wordt jaarlijks ingevuld "via de digitale rapporteringstoepassing".
- **Toelichting:** het MJV wordt "momenteel grondig herwerkt" voor de IEPR; de concreet te rapporteren gegevens komen in een latere regelgevende wijziging (zie "Scope" bovenaan).

#### Vlaamse basisregelgeving voor het milieujaarverslag

W-10 (DABM) en W-12 (VLAREM II) gelden voor de to-be in hun versie na W-08 en W-09. **W-13 en W-14 zijn de IMJV-teksten (as-is)**: ze blijven van kracht tot het nieuwe MJV-besluit er is, maar zijn geen rechtsgrond voor de to-be.

| ID | Tekst | Link | Status van de link |
|---|---|---|---|
| W-10 | DABM, decreet van 5 april 1995 (titel III, hoofdstuk V "Het milieujaarverslag", art. 3.5.1–3.5.3) | Codex: https://codex.vlaanderen.be/portals/codex/documenten/1002838.html | Numac voor ELI niet gevonden |
| W-11 | Omgevingsvergunningendecreet van 25 april 2014 | Codex: https://codex.vlaanderen.be/portals/codex/documenten/1024690.html | Numac voor ELI niet gevonden |
| W-12 | BVR van 1 juni 1995 (VLAREM II) | Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1003794&param=inhoud | Numac voor ELI niet gevonden |
| W-13 | **[IMJV]** BVR van 2 april 2004 tot invoering van het integrale milieujaarverslag (BS 4 juni 2004); art. 4 = ontvangers | Codex (geconsolideerd): https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1013055&param=inhoud (API: https://codex.opendata.api.vlaanderen.be/api/WetgevingDocument/1013055/VolledigDocument); EMIS: https://navigator.emis.vito.be/detail?woId=275&woLang=nl | Numac voor ELI niet gevonden |
| W-14 | **[IMJV]** BVR van 20 januari 2012 (vervangt bijlage I van het IMJV-besluit: het formulier met de deelformulieren) | BS 2 maart 2012, blz. 13672: http://www.ejustice.just.fgov.be/mopdf/2012/03/02_2.pdf (de ELI-link https://www.ejustice.just.fgov.be/eli/besluit/2012/01/20/2012035161/staatsblad gaf 404 op 2026-12-07); Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1021307&param=inhoud | Numac bevestigd via vlaanderen.be |

**IMJV-besluit (W-13):** het integraal milieujaarverslag werd ingevoerd met een uitvoeringsbesluit, het BVR van 2 april 2004 (BS 4 juni 2004) (bron: vlaanderen).

#### Openbaarheid van (milieu-)informatie

| ID | Tekst | ELI | Status van de link |
|---|---|---|---|
| W-15 | Bestuursdecreet van 7 december 2018 | https://www.ejustice.just.fgov.be/eli/decreet/2018/12/07/2018032457/staatsblad (geconsolideerd: `…/2018032457/justel`); Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1030009&param=inhoud | Numac bevestigd |
| W-16 | Richtlijn 2003/4/EG inzake de toegang van het publiek tot milieu-informatie | http://data.europa.eu/eli/dir/2003/4/oj | EUR-Lex-patroon |
| W-17 | **[IMJV]** BVR van 23 juni 2023 tot wijziging van VLAREM II, het IMJV-besluit en het besluit van 12 december 2008, wat betreft het toevoegen van het deelformulier "Productievolumes" (BS 5 oktober 2023, blz. 83739; formulier blz. 83743) | Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1038677&param=inhoud; Staatsblad: http://www.ejustice.just.fgov.be/mopdf/2023/10/05_1.pdf | Numac 2023044375 (Codex) |

**Bestuursdecreet (W-15):** regelt de openbaarheid van bestuur, en dus ook in welke mate IMJV-gegevens openbaar zijn. In werking sinds 1 januari 2019; vervangt onder meer het vroegere Openbaarheidsdecreet (bron: openjustice, uhasselt). De relevante bepalingen voor IMJV/IEPR-gegevens:
- **Art. I.4, 11°:** definitie van milieu-informatie. Emissie-, afval-, energie- en watergegevens uit het IMJV vallen daar normaal onder (bron: vlaanderen).
- **Art. II.34 en II.35:** weigeringsgronden voor gewone informatie, die geen milieu-informatie is.
- **Art. II.36:** aparte, beperktere weigeringsgronden voor milieu-informatie, in afwijking van II.34 en II.35.
- **Art. II.36, §2, tweede lid:** uitzondering voor emissies. Bij de weigeringsgronden van §1, tweede lid, 3°, 4°, 6°, 8° en 10° moet de overheid meewegen of de gevraagde informatie over emissies in het milieu gaat. Voor emissiegegevens geldt dus een ruimere openbaarheid (bron: vlaanderen).

**Voorbeeld uit de praktijk** van de beroepsinstantie, over een PFAS-rapport van 3M: het deel over PFAS-emissies in het milieu werd volledig openbaar gemaakt. Alleen het commercieel gevoelige deel, waarin geen emissie-informatie stond, werd geanonimiseerd (bron: vlaanderen). Vertrouwelijke bedrijfsinformatie in een IMJV kan dus afgeschermd worden, maar de emissiecijfers zelf zijn moeilijk geheim te houden.

**Toepassing:** W-15 en W-16 bepalen niet alleen wat gepubliceerd mag worden (UC-07, UC-08, UC-09). Ze bepalen ook hoe de datasets en LDES-streams opgesplitst worden (UC-04).

**Europese tegenhanger (W-16):** het Bestuursdecreet zet voor milieu-informatie Richtlijn 2003/4/EG om. Ook de IEPR verwijst voor vertrouwelijkheid naar die richtlijn: W-01 art. 11 (bevestigd in de tekst op 2026-12-10). Als een lidstaat gegevens vertrouwelijk acht op grond van art. 4, lid 2, van Richtlijn 2003/4/EG, vermeldt hij in het rapport per installatie welke gegevens niet openbaar gemaakt kunnen worden en waarom.

#### Archief en hergebruik van overheidsinformatie (licenties)

Het Archiefdecreet van 9 juli 2010 en het Hergebruikdecreet van 27 april 2007 zijn opgeheven door het Bestuursdecreet (W-15). Archief staat nu in W-15 titel III, hoofdstuk 3, afdeling 5 (art. III.79–III.89/1). Open data en hergebruik staan in W-15 titel II, hoofdstuk 4 (art. II.52–II.66). Dat zijn de bepalingen die W-18 en W-19 uitvoeren.

| ID | Tekst | Link | Status van de link |
|---|---|---|---|
| W-18 | BVR van 10 mei 2019 tot regeling van het beheren, bewaren en vernietigen van bestuursdocumenten (BS 6 augustus 2019, blz. 76668) | Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1032003&param=inhoud | Numac 2019041452 (Codex) |
| W-19 | BVR van 16 september 2016 tot uitvoering van titel II, hoofdstuk 4, van het Bestuursdecreet (hergebruik van overheidsinformatie), met de modellicenties in bijlage 1–3 (BS 18 november 2016, blz. 77118) | Codex: https://codex.vlaanderen.be/Zoeken/Document.aspx?DID=1027579&param=inhoud | Numac 2016036531 (Codex) |
| W-20 | Richtlijn (EU) 2019/1024 inzake open data en het hergebruik van overheidsinformatie | http://data.europa.eu/eli/dir/2019/1024/oj | Tekst gedownload via Cellar |
| W-21 | Uitvoeringsverordening (EU) 2023/138 tot vaststelling van een lijst met specifieke hoogwaardige datasets | http://data.europa.eu/eli/reg_impl/2023/138/oj | Tekst gedownload via Cellar |

**Toepassing:** W-15 en W-18 bepalen de bewaartermijn en de archivering van de aangiftebundels (UC-05). W-15, W-19, W-20 en W-21 bepalen de licentie en de manier van publiceren (UC-08, UC-09, UC-10).

**ELI's nog op te zoeken** voor W-10 tot W-13. Het numac vind je het snelst via Justel op ejustice.just.fgov.be. De ELI is dan `https://www.ejustice.just.fgov.be/eli/{decreet|besluit}/JJJJ/MM/DD/{numac}/justel`. Met `/justel` krijg je de geconsolideerde versie, met `/staatsblad` de oorspronkelijke publicatie.
