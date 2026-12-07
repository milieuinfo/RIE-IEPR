# Systemen: installaties, emissiepunten en meetpunten

!!! info "Structurele stroom"
    Deze pagina beschrijft **structurele gegevens**: de organisatie en infrastructuur van de exploitatie. Metingen, emissies en observaties komen hier niet aan bod — die staan in [Observaties en emissies](./observaties.md). De grens tussen beide stromen staat in [Twee stromen](./datamodel.md).

Dit document beschrijft systemen — installaties, emissiepunten, onttrekkingspunten, meetpunten en filters — en hun onderlinge relaties in het RIE-IEPR-datamodel.

## 1. Systemen: een gemeenschappelijk patroon

Installaties, emissiepunten, onttrekkingspunten, meetpunten en filters zijn allemaal **systemen**. Ze delen een gemeenschappelijk basispatroon:

| Eigenschap | Type | Cardinaliteit | Beschrijving |
|---|---|---|---|
| `rdfs:label` | string | 1..n | Naam van het systeem |
| `dct:type` | skos:Concept | 0..1 | Type uit de codelijst (bijv. `schoorsteen_verticale_uitstroom`) |
| `dct:issued` | date | 1..1 | Start van de geldigheid |
| `dct:valid` | date | 0..1 | Einde geldigheid (zie [Versiebeheer](./versiebeheer.md)) |
| `dct:created` | dateTime | 1..1 | Aanmaakdatum |
| `dct:modified` | dateTime | 1..1 | Laatste wijziging |
| `adms:status` | skos:Concept | 1..1 | Status (`in_dienst`, `ontmanteld`, …) |
| `ssn:hasProperty` | Systeemeigenschap | 0..n | Eigenschappen van het systeem |
| `ogc:hasGeometry` | ogc:Geometry | 0..1 | Geometrie, waar de bron coördinaten levert |
| `riepr:aangifte` | riepr:Aangifte | 0..1 | De aangifte waaraan dit systeem gerelateerd is |
| `adms:identifier` | adms:Identifier | 0..n | Externe (bron/migratie) identificatoren |
| `sosa:isHostedBy` | Exploitatielocatie | — | Locatie waar het systeem gehost wordt (zie §9) |

Alle systemen zijn subklassen van `ssn:System` en `ogc:SpatialObject`.

`riepr:inGebruikVanaf` en `riepr:inGebruikTot` staan **niet op het systeem**, maar op
het `riepr:Proces` dat via `ssn:implementedBy` naar het systeem verwijst. Beide zijn
optioneel (`xsd:date`, elk `0..1`). Ze beschrijven het gebruik voor die activiteit,
niet de geldigheid van een systeemversie (`dct:issued`/`dct:valid`). Onbekende datums
blijven weg; er is geen mockdatum nodig.

!!! note "Twee nuances"
    - `riepr:Filter` kent in de ontologie **geen** `ssn:hasProperty`-restrictie, terwijl de bron wél filtereigenschappen levert en de codelijst `filter_eigenschappen` die concepten inmiddels bevat. Het datavoorbeeld hangt de eigenschappen dus wél op de filter; het axioma in `riepr.ttl` moet nog bijgewerkt worden.
    - `sosa:isHostedBy` staat niet in de ontologie: het is een conventie die in het datavoorbeeld consequent wordt toegepast, maar er is geen OWL-restrictie die het afdwingt (zie §9).

> **Externe identificatoren**: `adms:identifier` bewaart codes uit bron-systemen (VMM-migratie, DOMG/INSPIRE) naast de eigen RIE-IEPR-URI. Zie [Basisaannames: externe identificatoren](./basisaanname.md#9-externe-identificatoren-admsidentifier).

> **Codelijsten en Systeemeigenschappen**: Het `dct:type` van een systeem (bijv. `installatie_type`, `emissiepunt_type`) bepaalt welke `Systeemeigenschap`-concepten relevant zijn. De codelijsten in [milieuinfo/codelijst-rie-iepr](https://github.com/milieuinfo/codelijst-rie-iepr) bevatten per eigenschap metadata zoals `relevantDataType`, `relevantUnit`, `isVerplicht` en `isMeervoudig`, en koppelen eigenschappen aan systeemtypes via `relevantRiepr`. Dit maakt het mogelijk om te weten welke eigenschappen verplicht zijn voor een bepaald systeemtype en welk datatype/eenheid verwacht wordt.

## 2. Installaties

Een **installatie** is een stuk infrastructuur met een specifieke functie. Het type wordt bepaald door de codelijst **`installatie_type`** ([beheerd in milieuinfo/codelijst-rie-iepr](https://github.com/milieuinfo/codelijst-rie-iepr/)). In het AGC Glass-voorbeeld vinden we verschillende types:

```turtle
@prefix riepr: <https://data.riepr.omgeving.vlaanderen.be/ns/riepr#> .
@prefix dct:   <http://purl.org/dc/terms/> .
@prefix adms:  <http://www.w3.org/ns/adms#> .

# Waterzuiveringsinstallatie
<https://data.mjv.omgeving.vlaanderen.be/id/installatie/019e9271-1456-7a2f-ac4e-8904bab88f37/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Installatie, ssn:System ;
    dct:isVersionOf <https://data.mjv.omgeving.vlaanderen.be/id/installatie/019e9271-1456-7a2f-ac4e-8904bab88f37> ;
    rdfs:label "waterzuiveringsinstallatie"@nl ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatietype/waterzuivering> ;
    adms:status <https://data.omgeving.vlaanderen.be/id/concept/riepr/status/in_dienst> ;
    dct:issued "2026-01-01"^^xsd:date .

# GPBV-installatie
<https://data.mjv.omgeving.vlaanderen.be/id/installatie/BE_VL_000000002_INSTALLATION/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Installatie, ssn:System ;
    dct:isVersionOf <https://data.mjv.omgeving.vlaanderen.be/id/installatie/BE_VL_000000002_INSTALLATION> ;
    rdfs:label "AGC Glass Mol"@nl ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatietype/gpbv> .
```

**Opmerking:** GPBV-installaties gebruiken een andere identifier (GPBV-identificator) in plaats van een UUID.

### Meerdere activiteiten op één GPBV-installatie

Een GPBV-installatie implementeert een proces van type `proceduretype/hoofdactiviteit`
en kan meerdere processen van type `proceduretype/nevenactiviteit` implementeren.
Elk van die processen heeft precies één `riepr:rubriek` en eigen optionele
`riepr:inGebruikVanaf`/`riepr:inGebruikTot`. Een nevenactiviteit kan dus stoppen
terwijl de hoofdactiviteit en het systeem zelf blijven bestaan.

Het OWL-axioma beperkt per systeem alleen het aantal **hoofdactiviteitprocessen** tot
maximaal één, niet het totale aantal processen. Dat staat los van het hoofdproces
van de exploitatie: dat verwijst met `ssn:implementedBy` naar de exploitatie, niet
naar de GPBV-installatie. Zie het [AGC Glass-voorbeeld](./datavoorbeelden/agc-glass.md)
en de [proceshiërarchie](./procesketen.md#2-de-hiërarchie-is-niet-plat).

### Installatie-eigenschappen

Installaties kunnen verschillende eigenschappen hebben, zoals:

```turtle
# Verwijderingsrendement (met parameter als concept)
<.../systeemeigenschap/019ecf80-eae8-730f-8fc4-c09b55661a9f>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatie-eigenschappen/verwijderingsrendement> ;
    rdfs:value "0"^^xsd:decimal ;
    qudt:hasUnit unit:PERCENT ;
    riepr:parameter <https://data.omgeving.vlaanderen.be/id/concept/chemische_stof/VEXZGXHMUGYJMC-UHFFFAOYSA-M> .

# Geïnstalleerd vermogen
<.../systeemeigenschap/019edc4a-1a2b-71f3-8c45-d9e8f7a6b5c4>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatie-eigenschappen/geinstalleerd_vermogen> ;
    rdfs:value "1500"^^xsd:decimal ;
    qudt:hasUnit unit:KW .

# Geïnstalleerde productiecapaciteit
<.../systeemeigenschap/019edc4a-1a2c-72e4-9d56-e0f9a8b7c6d5>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatie-eigenschappen/geinstalleerde_productiecapaciteit> ;
    rdfs:value "100"^^xsd:decimal ;
    qudt:hasUnit unit:TONNE-PER-YR .

# Waterzuiveringstechniek (met parameter als concept)
<.../systeemeigenschap/019edc4a-1a2d-73f5-ae67-f1a9d8c7e6f5>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/installatie-eigenschappen/waterzuiveringstechniek> ;
    rdfs:value "ultrafiltratie"@nl ;
    riepr:parameter <https://data.omgeving.vlaanderen.be/id/concept/chemische_stof/IJGRMHOSHXDMSA-UHFFFAOYSA-N> .
```

## 3. Emissiepunten

Een **emissiepunt** is een punt waar stoffen de exploitatie verlaten. Het is een subklasse van `ssn:System` en `ogc:SpatialObject`. Emissiepunten zijn **disjoint** met meetpunten; met onttrekkingspunten niet — een punt dat zowel emissies als onttrekkingen toelaat is een **uitwisselpunt** (zie [Basisaannames §5](./basisaanname.md#5-disjuncte-klassen)). Het type wordt bepaald door de codelijst **`emissiepunt_type`**.

### Types emissiepunten

In het AGC Glass-voorbeeld komen verschillende types voor, zoals `schoorsteen_verticale_uitstroom` en `lozingspunt`:

```turtle
# Schoorsteen (lucht)
<.../emissiepunt/019eaca0-b8c6-7096-886c-103c3e21466c/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Emissiepunt, ssn:System ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/emissiepunttype/schoorsteen_verticale_uitstroom> .

# Lozingspunt (water)
<.../emissiepunt/019e9271-145b-75f5-83d9-fe9b0b7e9540/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Emissiepunt, ssn:System ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/emissiepunttype/lozingspunt> .
```

### Emissiepunt-eigenschappen

Emissiepunten hebben specifieke eigenschappen zoals aantal punten, hoogte en equivalente diameter. Het **`dct:type`** benoemt de eigenschap (uit `emissiepunt_eigenschappen`); de waarde staat in `rdfs:value` met een `qudt:hasUnit`:

```turtle
# Aantal punten
<.../systeemeigenschap/019ecf80-eae8-7a2f-a407-9e4892c4debd>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/emissiepunteigenschappen/aantal_punten> ;
    rdfs:value "1"^^xsd:integer .

# Hoogte van de schouw (in meter)
<.../systeemeigenschap/019ecf80-eae8-7f51-881b-55d6b3278a90>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/emissiepunteigenschappen/hoogte> ;
    rdfs:value "80.0"^^xsd:decimal ;
    qudt:hasUnit unit:M .

# Diameter van de schouw (in meter)
<.../systeemeigenschap/019ecf80-eae8-78e1-aeb9-c19e6918e530>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/emissiepunteigenschappen/diameter> ;
    rdfs:value "2.2"^^xsd:decimal ;
    qudt:hasUnit unit:M .
```

> **Let op**: `riepr:parameter` is een **objectproperty** en mag dus geen tekstliteral als waarde krijgen. Ze wijst naar een concept (bijvoorbeeld een chemische stof) *waarover* de eigenschap gaat, niet naar de naam van de eigenschap zelf — die staat in `dct:type`. Het datavoorbeeld van 01/07/2026 gebruikt nog de slugs `hoogte` en `equivalente-diameter`; in de codelijst heten ze `schouw-hoogte` en `schouw-diameter`.

### Meerdere bronnen op één emissiepunt

Een emissiepunt hoort **niet** één-op-één bij één installatie. Twee crematieovens die op
dezelfde schoorsteen uitkomen, zijn eerder regel dan uitzondering. Die koppeling wordt niet
met één predicaat tussen de systemen gelegd, maar via de processen: elke bron krijgt een
eigen verwerkingsproces en een eigen transportproces, en die transportprocessen komen samen
op **één** emissieproces dat het gedeelde emissiepunt implementeert (zie §8).

```turtle
# Eén emissieproces per emissiepunt, met één isPrecededBy per bron die erop uitstoot
<.../proces/EMISSIE-SCHOORSTEEN-1/...>
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/emissie> ;
    ssn:implementedBy <.../emissiepunt/SCHOORSTEEN-1/...> ;
    pplan:isPrecededBy <.../proces/TRANSPORT-OVEN-1/...>, <.../proces/TRANSPORT-OVEN-2/...> .
```

De structurele relatie `ssn:hasSubSystem` (§7) mag daarnaast dezelfde schoorsteen onder
meerdere installaties hangen — ze is in de ontologie een *-op-*-relatie — maar ze drukt
samenstelling uit, geen stroom, en vervangt de proceslijn niet.

> Volledig uitgewerkt in het datavoorbeeld [Crematorium](./datavoorbeelden/crematorium.md),
> met de tegenvoorbeelden, het spiegelbeeld (één bron, meerdere emissiepunten) en een
> SPARQL-query die per emissiepunt de bijhorende bronnen oplevert.

## 4. Onttrekkingspunten en uitwisselpunten

Een **onttrekkingspunt** is een punt waar grondstoffen gewonnen worden. Het is een subklasse van `ssn:System` en `ogc:SpatialObject`. Het type komt uit de codelijst **`onttrekkingspunttypes`** (bv. `opnamepunt` voor opgenomen oppervlaktewater).

```turtle
@prefix riepr: <https://data.riepr.omgeving.vlaanderen.be/ns/riepr#> .

<https://data.mjv.omgeving.vlaanderen.be/id/onttrekkingspunt/019e9271-145e-7f05-8a58-f670d6672c99/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Onttrekkingspunt, ssn:System ;
    dct:isVersionOf <https://data.mjv.omgeving.vlaanderen.be/id/onttrekkingspunt/019e9271-145e-7f05-8a58-f670d6672c99> ;
    rdfs:label "Opgenomen oppervlaktewater"@nl ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/onttrekkingspunttype/opnamepunt> .
```

Een grondwaterput (**pompput**) is een **uitwisselpunt**: grondwater kan er onttrokken of geïnjecteerd worden. Het type komt uit de codelijst **`uitwisselpunttypes`**; de onttrekking zelf is het proces van de exploitatie aan die put.

```turtle
<https://data.mjv.omgeving.vlaanderen.be/id/uitwisselpunt/019e9271-1465-72f2-8291-c289676c3ded/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Uitwisselpunt, ssn:System ;
    dct:isVersionOf <https://data.mjv.omgeving.vlaanderen.be/id/uitwisselpunt/019e9271-1465-72f2-8291-c289676c3ded> ;
    rdfs:label "1 (FL koeltoren)"@nl ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/uitwisselpunttype/pompput> .
```

### Uitwisselpunt-eigenschappen

```turtle
# Diepte van de pompput
<.../systeemeigenschap/019edc4a-1a35-7b33-9e4f-1c2d3e4f5a6b>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/uitwisselpunteigenschappen/diepte> ;
    rdfs:value "45.5"^^xsd:decimal ;
    qudt:hasUnit unit:M .
```

## 5. Meetpunten

Een **meetpunt** is een punt waar metingen worden uitgevoerd. Het is een subklasse van `ssn:System` en `ogc:SpatialObject`. Meetpunten zijn **disjoint** met emissiepunten en onttrekkingspunten.

```turtle
<https://data.mjv.omgeving.vlaanderen.be/id/meetpunt/019e9271-1465-72f2-8291-c289676c3ded/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Meetpunt, ssn:System ;
    dct:isVersionOf <https://data.mjv.omgeving.vlaanderen.be/id/meetpunt/019e9271-1465-72f2-8291-c289676c3ded> ;
    rdfs:label "Meetpunt 1"@nl .
```

## 6. Filters

Filters zijn ook systemen, maar treden nooit zelfstandig op: ze hangen altijd via `ssn:hasSubSystem` onder een bovenliggend systeem.

### Filter als subsysteem

Filters kunnen gekoppeld zijn aan:
- **Onttrekkingspunten** (voor grondwaterwinning)
- **Meetpunten** (voor bemonstering)

```turtle
# Filter als subsysteem van een onttrekkingspunt
<.../onttrekkingspunt/019e9271-1463-719b-948f-22a102653d02/2026-01-01/2026-01-01T10:00:00Z>
    ssn:hasSubSystem <.../filter/019e9682-6644-7edf-b3c1-487ce3d798f5/2026-01-01/2026-01-01T10:00:00Z> .

# Filter als subsysteem van een meetpunt
<.../meetpunt/019e9271-1469-7d16-975e-2b00841913e6/2026-01-01/2026-01-01T10:00:00Z>
    ssn:hasSubSystem <.../filter/019e9682-6644-711a-b032-2a0aea8fcdcb/2026-01-01/2026-01-01T10:00:00Z> .
```

### Filter-proces

Ook een filter is een systeem en krijgt dus een eigen `riepr:Proces` ([Migratie §6.1](./migratie.md#61-elk-systeem-krijgt-een-proces)). Omdat een filter nooit zelfstandig optreedt, is dat proces een stap in het proces van de put waaronder de filter hangt — niet in het hoofdproces van de exploitatie. Systeemhiërarchie en proceshiërarchie lopen dus parallel:

```turtle
# Pompfilter onder een pompput: stap in het onttrekkingsproces van die put
<.../proces/01a0a02c-e670-7c22-8ab9-61e92f24d447/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Proces ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/onttrekking> ;
    ssn:implementedBy <.../filter/019e9682-6644-7edf-b3c1-487ce3d798f5/2026-01-01/2026-01-01T10:00:00Z> ;
    pplan:isStepOfPlan <.../proces/019e9271-147c-78e0-9d71-20a8271b5e02/2026-01-01/2026-01-01T10:00:00Z> .

# Peilfilter onder een peilput: stap in het meetproces van die put
<.../proces/01a0a02c-e66d-7b63-b8dc-c23cac8156af/2026-01-01/2026-01-01T10:00:00Z>
    a riepr:Proces ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/meting> ;
    ssn:implementedBy <.../filter/019e9682-6644-711a-b032-2a0aea8fcdcb/2026-01-01/2026-01-01T10:00:00Z> ;
    pplan:isStepOfPlan <.../proces/019e9271-1482-7435-84b7-d9598ab331a1/2026-01-01/2026-01-01T10:00:00Z> .
```

De codelijst `procedure_type` kent nog geen filter-specifiek concept; de filter neemt daarom het proceduretype van de bovenliggende put over. Zie [Migratie §6.1](./migratie.md#61-elk-systeem-krijgt-een-proces).

### Filter-eigenschappen

De bron levert per filter een watervoerende laag, een diepte en een lengte. Die horen op de **filter** zelf en worden getypeerd met concepten uit `filter_eigenschappen`:

```turtle
# Watervoerende laag, diepte en lengte, op de filter
<.../systeemeigenschap/019ecf80-eae8-7511-b394-11b36f0d8374>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/filtereigenschappen/watervoerendeLaag> ;
    rdfs:value "0100" .

<.../systeemeigenschap/019ecf80-eae8-70c9-a2ed-258f21b11a8e>
    a riepr:Systeemeigenschap ;
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/filtereigenschappen/diepte> ;
    rdfs:value "7.940"^^xsd:decimal ;
    qudt:hasUnit unit:M .
```

De diepte en de watervoerende laag van de **put** zelf blijven op het onttrekkingspunt staan, via `onttrekkingspunt_eigenschappen` (zie §4). Voor `DieptePomp` van een pompfilter bestaat nog geen concept in `filter_eigenschappen`; dat brongegeven wordt daarom nog niet gemigreerd.

## 7. Systeemhiërarchie via `ssn:hasSubSystem`

Systemen kunnen genest zijn: een installatie kan subsystemen bevatten (emissiepunten, onttrekkingspunten, meetpunten, filters).

```mermaid
graph TD
    Installatie["Installatie<br/>System"] -->|hasSubSystem| Emissiepunt["Emissiepunt<br/>System"]
    Installatie -->|hasSubSystem| Onttrekkingspunt["Onttrekkingspunt<br/>System"]
    Installatie -->|hasSubSystem| Meetpunt["Meetpunt<br/>System"]
    Installatie -->|hasSubSystem| Filter["Filter<br/>System"]
    Onttrekkingspunt -->|hasSubSystem| Filter
    Meetpunt -->|hasSubSystem| Filter
    
    style Installatie fill:#007A87,stroke:#005f6a,color:#fff
    style Emissiepunt fill:#e6f4f5,stroke:#007A87,color:#000
    style Onttrekkingspunt fill:#e6f4f5,stroke:#007A87,color:#000
    style Meetpunt fill:#e6f4f5,stroke:#007A87,color:#000
    style Filter fill:#b2e0e3,stroke:#007A87,color:#000
```

```turtle
# GPBV-installatie als bovenliggend systeem
<.../installatie/BE_VL_000000002_INSTALLATION/2026-01-01/2026-01-01T10:00:00Z>
    ssn:hasSubSystem <.../emissiepunt/019eaca0-c589-72bc-a42c-b7140527c79f/2026-01-01/2026-01-01T10:00:00Z> ;
    ssn:hasSubSystem <.../onttrekkingspunt/019e9271-145e-7f05-8a58-f670d6672c99/2026-01-01/2026-01-01T10:00:00Z> ;
    ssn:hasSubSystem <.../meetpunt/019e9271-145f-75f2-8222-342e7028bb37/2026-01-01/2026-01-01T10:00:00Z> .
```

## 8. Relatie tussen processen en systemen

Processen koppelen aan systemen via `ssn:implementedBy`. Dit is een **OWL-axioma** in de ontologie:

```turtle
# Emissieproces → emissiepunt
<.../proces/019eaca0-b8c6-7240-ac66-b7831d1b3623/2026-01-01/2026-01-01T10:00:00Z>
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/emissie> ;
    ssn:implementedBy <.../emissiepunt/019eaca0-b8c6-7096-886c-103c3e21466c/2026-01-01/2026-01-01T10:00:00Z> .

# Verwerkingsproces → installatie
<.../proces/019eaca0-b8c6-7351-bd77-c8942e32577d/2026-01-01/2026-01-01T10:00:00Z>
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/verwerking> ;
    ssn:implementedBy <.../installatie/019e9271-1456-7a2f-ac4e-8904bab88f37/2026-01-01/2026-01-01T10:00:00Z> .

# Meetproces → meetpunt
<.../proces/019eaca0-b8c6-7462-ce88-d9a53f43688e/2026-01-01/2026-01-01T10:00:00Z>
    dct:type <https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/meting> ;
    ssn:implementedBy <.../meetpunt/019e9271-1465-72f2-8291-c289676c3ded/2026-01-01/2026-01-01T10:00:00Z> .
```

## 9. Relatie systeem → exploitatielocatie

In het datavoorbeeld is elk systeem rechtstreeks gekoppeld aan een exploitatielocatie via `sosa:isHostedBy`. Die koppeling is redundant met de omweg exploitatie → exploitatielocatie, maar maakt het mogelijk een locatie aan een andere exploitatie te koppelen zonder het systeem te wijzigen. De ontologie legt de relatie **niet** als restrictie op; in `riepr.ttl` loopt de band tussen systeem en exploitatie via `ssn:hasDeployment` / `ssn:deployedSystem`.

```turtle
<.../installatie/019e9271-1456-7a2f-ac4e-8904bab88f37/2026-01-01/2026-01-01T10:00:00Z>
    sosa:isHostedBy <.../exploitatielocatie/019e9271-1453-7810-92ea-ccac2e6932b1/2026-01-01/2026-01-01T10:00:00Z> .

<.../emissiepunt/019e9271-145b-75f5-83d9-fe9b0b7e9540/2026-01-01/2026-01-01T10:00:00Z>
    sosa:isHostedBy <.../exploitatielocatie/019e9271-1453-7810-92ea-ccac2e6932b1/2026-01-01/2026-01-01T10:00:00Z> .
```

## 10. Uitgebreide systeemrelaties

Hieronder een overzicht van alle belangrijke relaties tussen systemen en andere entiteiten:

```mermaid
classDiagram
    %% System classes
    class Installatie {
      +String uuid
      String uri
    }
    class Emissiepunt {
      +String uuid
      String uri
    }
    class Onttrekkingspunt {
      +String uuid
      String uri
    }
    class Meetpunt {
      +String uuid
      String uri
    }
    class Uitwisselpunt {
      +String uuid
      String uri
    }
    class Filter {
      +String uuid
      String uri
    }
    
    %% Process classes
    class Proces {
      +String uuid
      String uri
    }
    class Exploitatielocatie {
      +String uuid
      String uri
    }
    
    %% System hierarchy (subclasses)
    ssn:System <|-- Installatie
    ssn:System <|-- Emissiepunt
    ssn:System <|-- Onttrekkingspunt
    ssn:System <|-- Meetpunt
    ssn:System <|-- Filter
    ssn:System <|-- Uitwisselpunt
    
    %% Process → System links (implementedBy)
    Proces --> Emissiepunt : implementedBy
    Proces --> Installatie : implementedBy
    Proces --> Meetpunt : implementedBy
    Proces --> Onttrekkingspunt : implementedBy
    Proces --> Uitwisselpunt : implementedBy

    %% System → Location links (isHostedBy)
    Installatie --> Exploitatielocatie : isHostedBy
    Emissiepunt --> Exploitatielocatie : isHostedBy
    Onttrekkingspunt --> Exploitatielocatie : isHostedBy
    Meetpunt --> Exploitatielocatie : isHostedBy
    Uitwisselpunt --> Exploitatielocatie : isHostedBy
    Filter --> Exploitatielocatie : isHostedBy
    
    %% System → System links (hasSubSystem)
    Installatie --> Emissiepunt : hasSubSystem
    Installatie --> Onttrekkingspunt : hasSubSystem
    Installatie --> Meetpunt : hasSubSystem
    Installatie --> Filter : hasSubSystem
    Onttrekkingspunt --> Filter : hasSubSystem
    Meetpunt --> Filter : hasSubSystem
    
    classDef system fill:#e6f4f5,stroke:#007A87,stroke-width:2px
    classDef process fill:#b2e0e3,stroke:#007A87,stroke-width:2px
    classDef location fill:#fff3cd,stroke:#b8860b,stroke-width:2px
    
    class Installatie system
    class Emissiepunt system
    class Onttrekkingspunt system
    class Meetpunt system
    class Uitwisselpunt system
    class Filter system
    class Proces process
    class Exploitatielocatie location
```

Dit diagram bevat **uitsluitend structurele entiteiten**. De operationele stroom (emissie, onttrekking, observatie, resultaat) hangt aan het `Proces` via `prov:wasDerivedFrom` en aan het `Meetpunt` via `sosa:madeBySensor` — zie [Twee stromen](./datamodel.md#de-drie-predicaten-die-de-grens-oversteken).

## Referenties

- [Basisaannames](./basisaanname.md) — proces-procedurekoppels, disjuncte klassen
- [Exploitant- en exploitatiemodel](./exploitant.md) — de relatie exploitatie → systeem
- [Observaties en emissies](./observaties.md) — *operationele stroom*: metingen op deze systemen
- **Codelijsten**: de `dct:type`-waarden (installatie_type, emissiepunt_type, onttrekkingspunt_type, meetpunt_type, filter_type) verwijzen naar gecontroleerde vocabulaires uit [milieuinfo/codelijst-rie-iepr](https://github.com/milieuinfo/codelijst-rie-iepr/).
