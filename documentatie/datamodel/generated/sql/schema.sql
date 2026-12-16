-- Auto-generated SQL schema from ODDToolkit
-- Ontology: null
-- Generated: 2026-12-16T10:49:38.716493897Z[GMT]

-- http://www.w3.org/ns/sosa/Procedure
CREATE TYPE procedure AS ENUM (
  'EMISSIE',
  'HOOFDACTIVITEIT',
  'MEET',
  'NEVENACTIVITEIT',
  'ONTTREKKING',
  'TRANSPORT',
  'UITWISSEL',
  'VERWERKING'
);

CREATE TYPE proces_procesvariabele_merge_type AS ENUM (
  'HEEFT_INVOER_PROCESVARIABELE',
  'HEEFT_UITVOER_PROCESVARIABELE'
);

-- http://www.w3.org/ns/adms#Status
CREATE TYPE status AS ENUM (
  'DEFINITIEF_UIT_DIENST',
  'IN_GEBRUIK',
  'ONTMANTELD',
  'VOORGESTELD'
);

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Aangifte
CREATE TABLE aangifte (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op DATE,
  -- Foreign key referencing aangiftebundel(id)
  onderdeel_van VARCHAR,
  aangepast_op DATE,
  vlaanderen_id VARCHAR,
  informatieclassificatie VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Aangifte';
COMMENT ON COLUMN aangifte.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN aangifte.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN aangifte.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN aangifte.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN aangifte.onderdeel_van IS 'http://purl.org/dc/terms/isPartOf';
COMMENT ON COLUMN aangifte.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN aangifte.vlaanderen_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#vlaanderenId';
COMMENT ON COLUMN aangifte.informatieclassificatie IS 'https://data.vlaanderen.be/ns/dossier#informatieclassificatie';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Aangifte
-- Table type: JOIN
-- Original relation: onderwerp_exploitatie
CREATE TABLE aangifte_exploitatie (
  -- Foreign key referencing aangifte(id)
  aangifte_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op DATE,
  PRIMARY KEY (aangifte_id, exploitatie_id)
);

COMMENT ON TABLE aangifte_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Aangifte';
COMMENT ON COLUMN aangifte_exploitatie.aangifte_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN aangifte_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN aangifte_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Aangiftebundel
CREATE TABLE aangiftebundel (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op DATE,
  -- Foreign key referencing exploitant(uuid)
  creator VARCHAR,
  aangepast_op DATE,
  type VARCHAR,
  status VARCHAR,
  vlaanderen_id VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE aangiftebundel IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Aangiftebundel';
COMMENT ON COLUMN aangiftebundel.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN aangiftebundel.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN aangiftebundel.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN aangiftebundel.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN aangiftebundel.creator IS 'http://purl.org/dc/terms/creator';
COMMENT ON COLUMN aangiftebundel.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN aangiftebundel.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN aangiftebundel.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN aangiftebundel.vlaanderen_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#vlaanderenId';

----------------------------------------------------------------------

-- http://www.w3.org/ns/locn#Address
CREATE TABLE adres (
  uuid VARCHAR,
  uri VARCHAR,
  full_address VARCHAR,
  locator_designator VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE adres IS 'http://www.w3.org/ns/locn#Address';
COMMENT ON COLUMN adres.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN adres.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN adres.full_address IS 'http://www.w3.org/ns/locn#fullAddress';
COMMENT ON COLUMN adres.locator_designator IS 'http://www.w3.org/ns/locn#locatorDesignator';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Contactpersoon
CREATE TABLE contactpersoon (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van VARCHAR,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  beschrijving VARCHAR,
  -- Foreign key referencing exploitatie(id)
  has_target VARCHAR,
  email VARCHAR,
  naam VARCHAR,
  telefoonnummer VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE contactpersoon IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Contactpersoon';
COMMENT ON COLUMN contactpersoon.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN contactpersoon.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN contactpersoon.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN contactpersoon.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN contactpersoon.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN contactpersoon.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN contactpersoon.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN contactpersoon.beschrijving IS 'http://www.w3.org/2000/01/rdf-schema#comment';
COMMENT ON COLUMN contactpersoon.has_target IS 'http://www.w3.org/ns/oa#hasTarget';
COMMENT ON COLUMN contactpersoon.email IS 'http://xmlns.com/foaf/0.1/mbox';
COMMENT ON COLUMN contactpersoon.naam IS 'http://xmlns.com/foaf/0.1/name';
COMMENT ON COLUMN contactpersoon.telefoonnummer IS 'http://xmlns.com/foaf/0.1/phone';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie
CREATE TABLE emissie (
  id VARCHAR,
  -- Foreign key referencing emissie_identity(gebeurtenis_uuid)
  gebeurtenis_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  productiejaar VARCHAR,
  PRIMARY KEY (id, gebeurtenis_uuid)
);

COMMENT ON TABLE emissie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie';
COMMENT ON COLUMN emissie.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN emissie.gebeurtenis_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissie.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN emissie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN emissie.productiejaar IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#productiejaar';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie
-- Table type: IDENTITY
CREATE TABLE emissie_identity (
  -- Foreign key referencing gebeurtenis(uuid)
  gebeurtenis_uuid VARCHAR,
  PRIMARY KEY (gebeurtenis_uuid)
);

COMMENT ON TABLE emissie_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie';
COMMENT ON COLUMN emissie_identity.gebeurtenis_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie
-- Table type: JOIN
-- Original relation: wordt_geobserveerd_in_observatie
CREATE TABLE emissie_observatie (
  -- Foreign key referencing emissie_identity(gebeurtenis_uuid)
  emissie_id VARCHAR,
  -- Foreign key referencing observatie(id)
  observatie_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (emissie_id, observatie_id)
);

COMMENT ON TABLE emissie_observatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie';
COMMENT ON COLUMN emissie_observatie.emissie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissie_observatie.observatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN emissie_observatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissie_observatie.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie
-- Table type: JOIN
-- Original relation: wordt_geobserveerd_in_observatie_verzameling
CREATE TABLE emissie_observatie_verzameling (
  -- Foreign key referencing emissie_identity(gebeurtenis_uuid)
  emissie_id VARCHAR,
  -- Foreign key referencing observatie_verzameling(id)
  observatie_verzameling_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (emissie_id, observatie_verzameling_id)
);

COMMENT ON TABLE emissie_observatie_verzameling IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie';
COMMENT ON COLUMN emissie_observatie_verzameling.emissie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissie_observatie_verzameling.observatie_verzameling_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN emissie_observatie_verzameling.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissie_observatie_verzameling.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie
-- Table type: JOIN
-- Original relation: was_derived_from_proces
CREATE TABLE emissie_proces (
  -- Foreign key referencing emissie_identity(gebeurtenis_uuid)
  emissie_id VARCHAR,
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (emissie_id, proces_id)
);

COMMENT ON TABLE emissie_proces IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissie';
COMMENT ON COLUMN emissie_proces.emissie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissie_proces.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN emissie_proces.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissie_proces.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt
CREATE TABLE emissiepunt (
  id VARCHAR,
  -- Foreign key referencing emissiepunt_identity(systeem_uuid)
  systeem_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  benaming VARCHAR,
  status VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id, systeem_uuid)
);

COMMENT ON TABLE emissiepunt IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt';
COMMENT ON COLUMN emissiepunt.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN emissiepunt.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN emissiepunt.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissiepunt.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN emissiepunt.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN emissiepunt.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN emissiepunt.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN emissiepunt.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN emissiepunt.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN emissiepunt.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN emissiepunt.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt
-- Table type: JOIN
-- Original relation: has_deployment_exploitatie
CREATE TABLE emissiepunt_exploitatie (
  -- Foreign key referencing emissiepunt_identity(systeem_uuid)
  emissiepunt_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (emissiepunt_id, exploitatie_id)
);

COMMENT ON TABLE emissiepunt_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt';
COMMENT ON COLUMN emissiepunt_exploitatie.emissiepunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN emissiepunt_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissiepunt_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN emissiepunt_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE emissiepunt_externe_identificator (
  -- Foreign key referencing emissiepunt_identity(systeem_uuid)
  emissiepunt_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (emissiepunt_id, externe_identificator_id)
);

COMMENT ON TABLE emissiepunt_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt';
COMMENT ON COLUMN emissiepunt_externe_identificator.emissiepunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissiepunt_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN emissiepunt_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt
-- Table type: IDENTITY
CREATE TABLE emissiepunt_identity (
  -- Foreign key referencing systeem(uuid)
  systeem_uuid VARCHAR,
  PRIMARY KEY (systeem_uuid)
);

COMMENT ON TABLE emissiepunt_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt';
COMMENT ON COLUMN emissiepunt_identity.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt
-- Table type: JOIN
-- Original relation: heeft_sub_systeem_systeem
CREATE TABLE emissiepunt_systeem (
  -- Foreign key referencing emissiepunt_identity(systeem_uuid)
  emissiepunt_id VARCHAR,
  -- Foreign key referencing systeem(uuid)
  systeem_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (emissiepunt_id, systeem_id)
);

COMMENT ON TABLE emissiepunt_systeem IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt';
COMMENT ON COLUMN emissiepunt_systeem.emissiepunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_systeem.systeem_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_systeem.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissiepunt_systeem.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN emissiepunt_systeem.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt
-- Table type: JOIN
-- Original relation: heeft_eigenschap_systeemeigenschap
CREATE TABLE emissiepunt_systeemeigenschap (
  -- Foreign key referencing emissiepunt_identity(systeem_uuid)
  emissiepunt_id VARCHAR,
  -- Foreign key referencing systeemeigenschap(uuid)
  systeemeigenschap_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (emissiepunt_id, systeemeigenschap_id)
);

COMMENT ON TABLE emissiepunt_systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Emissiepunt';
COMMENT ON COLUMN emissiepunt_systeemeigenschap.emissiepunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_systeemeigenschap.systeemeigenschap_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN emissiepunt_systeemeigenschap.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN emissiepunt_systeemeigenschap.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN emissiepunt_systeemeigenschap.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitant
CREATE TABLE exploitant (
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  aangepast_op TIMESTAMP,
  benaming VARCHAR,
  -- Foreign key referencing adres(uuid)
  adres VARCHAR,
  -- Foreign key referencing organisatie(uuid)
  primaire_bron VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE exploitant IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitant';
COMMENT ON COLUMN exploitant.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitant.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN exploitant.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitant.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN exploitant.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN exploitant.adres IS 'http://www.w3.org/ns/locn#address';
COMMENT ON COLUMN exploitant.primaire_bron IS 'http://www.w3.org/ns/prov#hadPrimarySource';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatie
CREATE TABLE exploitatie (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  benaming VARCHAR,
  status VARCHAR,
  classification VARCHAR,
  -- Foreign key referencing exploitatielocatie(id)
  locatie VARCHAR,
  -- Foreign key referencing proces(id)
  implementeert_proces VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatie';
COMMENT ON COLUMN exploitatie.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatie.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitatie.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN exploitatie.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN exploitatie.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN exploitatie.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN exploitatie.classification IS 'http://www.w3.org/ns/org#classification';
COMMENT ON COLUMN exploitatie.locatie IS 'http://www.w3.org/ns/ssn/deployedOnPlatform';
COMMENT ON COLUMN exploitatie.implementeert_proces IS 'http://www.w3.org/ns/ssn/implements';
COMMENT ON COLUMN exploitatie.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatie
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE exploitatie_externe_identificator (
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (exploitatie_id, externe_identificator_id)
);

COMMENT ON TABLE exploitatie_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatie';
COMMENT ON COLUMN exploitatie_externe_identificator.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatie_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitatie_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatie_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN exploitatie_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatie
-- Table type: JOIN
-- Original relation: systemen_systeem
CREATE TABLE exploitatie_systeem (
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  -- Foreign key referencing systeem(uuid)
  systeem_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (exploitatie_id, systeem_id)
);

COMMENT ON TABLE exploitatie_systeem IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatie';
COMMENT ON COLUMN exploitatie_systeem.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatie_systeem.systeem_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitatie_systeem.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatie_systeem.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN exploitatie_systeem.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatielocatie
CREATE TABLE exploitatielocatie (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  beschrijving VARCHAR,
  benaming VARCHAR,
  -- Foreign key referencing adres(uuid)
  adres VARCHAR,
  -- Foreign key referencing vestiging(uuid)
  primaire_bron VARCHAR,
  -- Foreign key referencing exploitant(uuid)
  toegewezen_aan VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE exploitatielocatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatielocatie';
COMMENT ON COLUMN exploitatielocatie.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatielocatie.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitatielocatie.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN exploitatielocatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatielocatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN exploitatielocatie.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN exploitatielocatie.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN exploitatielocatie.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN exploitatielocatie.beschrijving IS 'http://www.w3.org/2000/01/rdf-schema#comment';
COMMENT ON COLUMN exploitatielocatie.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN exploitatielocatie.adres IS 'http://www.w3.org/ns/locn#address';
COMMENT ON COLUMN exploitatielocatie.primaire_bron IS 'http://www.w3.org/ns/prov#hadPrimarySource';
COMMENT ON COLUMN exploitatielocatie.toegewezen_aan IS 'http://www.w3.org/ns/prov#wasAttributedTo';
COMMENT ON COLUMN exploitatielocatie.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatielocatie
-- Table type: JOIN
-- Original relation: in_deployment_exploitatie
CREATE TABLE exploitatielocatie_exploitatie (
  -- Foreign key referencing exploitatielocatie(id)
  exploitatielocatie_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (exploitatielocatie_id, exploitatie_id)
);

COMMENT ON TABLE exploitatielocatie_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatielocatie';
COMMENT ON COLUMN exploitatielocatie_exploitatie.exploitatielocatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatielocatie_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatielocatie_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatielocatie_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN exploitatielocatie_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatielocatie
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE exploitatielocatie_externe_identificator (
  -- Foreign key referencing exploitatielocatie(id)
  exploitatielocatie_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (exploitatielocatie_id, externe_identificator_id)
);

COMMENT ON TABLE exploitatielocatie_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatielocatie';
COMMENT ON COLUMN exploitatielocatie_externe_identificator.exploitatielocatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN exploitatielocatie_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitatielocatie_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatielocatie_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN exploitatielocatie_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatietoestandstuk
CREATE TABLE exploitatietoestandstuk (
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  formaat VARCHAR,
  -- Foreign key referencing aangifte(id)
  onderdeel_van VARCHAR,
  aangepast_op TIMESTAMP,
  -- Foreign key referencing exploitatie(id)
  onderwerp VARCHAR,
  type VARCHAR,
  status VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE exploitatietoestandstuk IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Exploitatietoestandstuk';
COMMENT ON COLUMN exploitatietoestandstuk.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN exploitatietoestandstuk.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN exploitatietoestandstuk.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN exploitatietoestandstuk.formaat IS 'http://purl.org/dc/terms/format';
COMMENT ON COLUMN exploitatietoestandstuk.onderdeel_van IS 'http://purl.org/dc/terms/isPartOf';
COMMENT ON COLUMN exploitatietoestandstuk.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN exploitatietoestandstuk.onderwerp IS 'http://purl.org/dc/terms/subject';
COMMENT ON COLUMN exploitatietoestandstuk.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN exploitatietoestandstuk.status IS 'http://www.w3.org/ns/adms#status';

----------------------------------------------------------------------

-- http://www.w3.org/ns/adms#Identifier
CREATE TABLE externe_identificator (
  uuid VARCHAR,
  uri VARCHAR,
  notatie VARCHAR,
  notatie_datatype VARCHAR,
  schema_agency VARCHAR,
  notatietype VARCHAR,
  notatietype_datatype VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE externe_identificator IS 'http://www.w3.org/ns/adms#Identifier';
COMMENT ON COLUMN externe_identificator.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN externe_identificator.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN externe_identificator.notatie IS 'http://www.w3.org/2004/02/skos/core#notation';
COMMENT ON COLUMN externe_identificator.notatie_datatype IS 'http://www.w3.org/2004/02/skos/core#notation';
COMMENT ON COLUMN externe_identificator.schema_agency IS 'http://www.w3.org/ns/adms#schemaAgency';
COMMENT ON COLUMN externe_identificator.notatietype IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#notatietype';
COMMENT ON COLUMN externe_identificator.notatietype_datatype IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#notatietype';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter
CREATE TABLE filter (
  -- Foreign key referencing systeem(uuid)
  systeem_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  benaming VARCHAR,
  status VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (systeem_uuid)
);

COMMENT ON TABLE filter IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter';
COMMENT ON COLUMN filter.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN filter.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN filter.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN filter.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN filter.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN filter.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN filter.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN filter.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN filter.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN filter.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN filter.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter
-- Table type: JOIN
-- Original relation: has_deployment_exploitatie
CREATE TABLE filter_exploitatie (
  -- Foreign key referencing filter(systeem_uuid)
  filter_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (filter_id, exploitatie_id)
);

COMMENT ON TABLE filter_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter';
COMMENT ON COLUMN filter_exploitatie.filter_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN filter_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN filter_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN filter_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN filter_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE filter_externe_identificator (
  -- Foreign key referencing filter(systeem_uuid)
  filter_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (filter_id, externe_identificator_id)
);

COMMENT ON TABLE filter_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter';
COMMENT ON COLUMN filter_externe_identificator.filter_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN filter_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN filter_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN filter_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN filter_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter
-- Table type: JOIN
-- Original relation: heeft_eigenschap_systeemeigenschap
CREATE TABLE filter_systeemeigenschap (
  -- Foreign key referencing filter(systeem_uuid)
  filter_id VARCHAR,
  -- Foreign key referencing systeemeigenschap(uuid)
  systeemeigenschap_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (filter_id, systeemeigenschap_id)
);

COMMENT ON TABLE filter_systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Filter';
COMMENT ON COLUMN filter_systeemeigenschap.filter_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN filter_systeemeigenschap.systeemeigenschap_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN filter_systeemeigenschap.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN filter_systeemeigenschap.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN filter_systeemeigenschap.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- http://www.w3.org/ns/sosa/FeatureOfInterest
CREATE TABLE gebeurtenis (
  uuid VARCHAR,
  uri VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE gebeurtenis IS 'http://www.w3.org/ns/sosa/FeatureOfInterest';
COMMENT ON COLUMN gebeurtenis.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN gebeurtenis.uri IS 'http://example.org/vocab/uri';

----------------------------------------------------------------------

-- http://www.opengis.net/ont/geosparql#Geometry
CREATE TABLE geometry (
  uuid VARCHAR,
  uri VARCHAR,
  as_wkt VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE geometry IS 'http://www.opengis.net/ont/geosparql#Geometry';
COMMENT ON COLUMN geometry.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN geometry.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN geometry.as_wkt IS 'http://www.opengis.net/ont/geosparql#asWKT';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie
CREATE TABLE installatie (
  id VARCHAR,
  -- Foreign key referencing installatie_identity(systeem_uuid)
  systeem_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  beschrijving VARCHAR,
  benaming VARCHAR,
  status VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  ingediend VARCHAR,
  PRIMARY KEY (id, systeem_uuid)
);

COMMENT ON TABLE installatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie';
COMMENT ON COLUMN installatie.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN installatie.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN installatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN installatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN installatie.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN installatie.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN installatie.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN installatie.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN installatie.beschrijving IS 'http://www.w3.org/2000/01/rdf-schema#comment';
COMMENT ON COLUMN installatie.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN installatie.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN installatie.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';
COMMENT ON COLUMN installatie.ingediend IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ingediend';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie
-- Table type: JOIN
-- Original relation: has_deployment_exploitatie
CREATE TABLE installatie_exploitatie (
  -- Foreign key referencing installatie_identity(systeem_uuid)
  installatie_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (installatie_id, exploitatie_id)
);

COMMENT ON TABLE installatie_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie';
COMMENT ON COLUMN installatie_exploitatie.installatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN installatie_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN installatie_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN installatie_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE installatie_externe_identificator (
  -- Foreign key referencing installatie_identity(systeem_uuid)
  installatie_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (installatie_id, externe_identificator_id)
);

COMMENT ON TABLE installatie_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie';
COMMENT ON COLUMN installatie_externe_identificator.installatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN installatie_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN installatie_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie
-- Table type: IDENTITY
CREATE TABLE installatie_identity (
  -- Foreign key referencing systeem(uuid)
  systeem_uuid VARCHAR,
  PRIMARY KEY (systeem_uuid)
);

COMMENT ON TABLE installatie_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie';
COMMENT ON COLUMN installatie_identity.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie
-- Table type: JOIN
-- Original relation: heeft_sub_systeem_systeem
CREATE TABLE installatie_systeem (
  -- Foreign key referencing installatie_identity(systeem_uuid)
  installatie_id VARCHAR,
  -- Foreign key referencing systeem(uuid)
  systeem_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (installatie_id, systeem_id)
);

COMMENT ON TABLE installatie_systeem IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie';
COMMENT ON COLUMN installatie_systeem.installatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_systeem.systeem_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_systeem.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN installatie_systeem.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN installatie_systeem.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie
-- Table type: JOIN
-- Original relation: heeft_eigenschap_systeemeigenschap
CREATE TABLE installatie_systeemeigenschap (
  -- Foreign key referencing installatie_identity(systeem_uuid)
  installatie_id VARCHAR,
  -- Foreign key referencing systeemeigenschap(uuid)
  systeemeigenschap_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (installatie_id, systeemeigenschap_id)
);

COMMENT ON TABLE installatie_systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Installatie';
COMMENT ON COLUMN installatie_systeemeigenschap.installatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_systeemeigenschap.systeemeigenschap_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN installatie_systeemeigenschap.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN installatie_systeemeigenschap.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN installatie_systeemeigenschap.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt
CREATE TABLE meetpunt (
  id VARCHAR,
  -- Foreign key referencing meetpunt_identity(systeem_uuid)
  systeem_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  benaming VARCHAR,
  status VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id, systeem_uuid)
);

COMMENT ON TABLE meetpunt IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt';
COMMENT ON COLUMN meetpunt.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN meetpunt.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN meetpunt.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN meetpunt.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN meetpunt.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN meetpunt.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN meetpunt.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN meetpunt.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN meetpunt.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN meetpunt.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN meetpunt.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt
-- Table type: JOIN
-- Original relation: has_deployment_exploitatie
CREATE TABLE meetpunt_exploitatie (
  -- Foreign key referencing meetpunt_identity(systeem_uuid)
  meetpunt_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (meetpunt_id, exploitatie_id)
);

COMMENT ON TABLE meetpunt_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt';
COMMENT ON COLUMN meetpunt_exploitatie.meetpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN meetpunt_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN meetpunt_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN meetpunt_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE meetpunt_externe_identificator (
  -- Foreign key referencing meetpunt_identity(systeem_uuid)
  meetpunt_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (meetpunt_id, externe_identificator_id)
);

COMMENT ON TABLE meetpunt_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt';
COMMENT ON COLUMN meetpunt_externe_identificator.meetpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN meetpunt_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN meetpunt_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt
-- Table type: JOIN
-- Original relation: heeft_sub_systeem_filter
CREATE TABLE meetpunt_filter (
  -- Foreign key referencing meetpunt_identity(systeem_uuid)
  meetpunt_id VARCHAR,
  -- Foreign key referencing filter(systeem_uuid)
  filter_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (meetpunt_id, filter_id)
);

COMMENT ON TABLE meetpunt_filter IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt';
COMMENT ON COLUMN meetpunt_filter.meetpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_filter.filter_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_filter.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN meetpunt_filter.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN meetpunt_filter.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt
-- Table type: IDENTITY
CREATE TABLE meetpunt_identity (
  -- Foreign key referencing systeem(uuid)
  systeem_uuid VARCHAR,
  PRIMARY KEY (systeem_uuid)
);

COMMENT ON TABLE meetpunt_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt';
COMMENT ON COLUMN meetpunt_identity.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt
-- Table type: JOIN
-- Original relation: heeft_eigenschap_systeemeigenschap
CREATE TABLE meetpunt_systeemeigenschap (
  -- Foreign key referencing meetpunt_identity(systeem_uuid)
  meetpunt_id VARCHAR,
  -- Foreign key referencing systeemeigenschap(uuid)
  systeemeigenschap_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (meetpunt_id, systeemeigenschap_id)
);

COMMENT ON TABLE meetpunt_systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Meetpunt';
COMMENT ON COLUMN meetpunt_systeemeigenschap.meetpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_systeemeigenschap.systeemeigenschap_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN meetpunt_systeemeigenschap.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN meetpunt_systeemeigenschap.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN meetpunt_systeemeigenschap.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Monster
CREATE TABLE monster (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE monster IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Monster';
COMMENT ON COLUMN monster.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN monster.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN monster.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN monster.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN monster.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Observatie
CREATE TABLE observatie (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van VARCHAR,
  -- Foreign key referencing gebeurtenis(uuid)
  betrekking_tot VARCHAR,
  -- Foreign key referencing resultaat(id)
  heeft_resultaat VARCHAR,
  -- Foreign key referencing observatie_verzameling(id)
  is_lid_van VARCHAR,
  -- Foreign key referencing systeem(uuid)
  waargenomen_met VARCHAR,
  eigenschap VARCHAR,
  verschijnseltijd VARCHAR,
  resultaattijd DATE,
  gebruikte_procedure VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE observatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Observatie';
COMMENT ON COLUMN observatie.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN observatie.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN observatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN observatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN observatie.betrekking_tot IS 'http://www.w3.org/ns/sosa/hasFeatureOfInterest';
COMMENT ON COLUMN observatie.heeft_resultaat IS 'http://www.w3.org/ns/sosa/hasResult';
COMMENT ON COLUMN observatie.is_lid_van IS 'http://www.w3.org/ns/sosa/isMemberOf';
COMMENT ON COLUMN observatie.waargenomen_met IS 'http://www.w3.org/ns/sosa/madeBySensor';
COMMENT ON COLUMN observatie.eigenschap IS 'http://www.w3.org/ns/sosa/observedProperty';
COMMENT ON COLUMN observatie.verschijnseltijd IS 'http://www.w3.org/ns/sosa/phenomenonTime';
COMMENT ON COLUMN observatie.resultaattijd IS 'http://www.w3.org/ns/sosa/resultTime';
COMMENT ON COLUMN observatie.gebruikte_procedure IS 'http://www.w3.org/ns/sosa/usedProcedure';
COMMENT ON COLUMN observatie.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Observatie
-- Table type: JOIN
-- Original relation: verantwoordelijke_uitvoerder
CREATE TABLE observatie_uitvoerder (
  -- Foreign key referencing observatie(id)
  observatie_id VARCHAR,
  -- Foreign key referencing uitvoerder(uuid)
  uitvoerder_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van VARCHAR,
  PRIMARY KEY (observatie_id, uitvoerder_id)
);

COMMENT ON TABLE observatie_uitvoerder IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Observatie';
COMMENT ON COLUMN observatie_uitvoerder.observatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie_uitvoerder.uitvoerder_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN observatie_uitvoerder.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN observatie_uitvoerder.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ObservatieVerzameling
CREATE TABLE observatie_verzameling (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van VARCHAR,
  -- Foreign key referencing gebeurtenis(uuid)
  betrekking_tot VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE observatie_verzameling IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ObservatieVerzameling';
COMMENT ON COLUMN observatie_verzameling.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie_verzameling.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN observatie_verzameling.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN observatie_verzameling.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN observatie_verzameling.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN observatie_verzameling.betrekking_tot IS 'http://www.w3.org/ns/sosa/hasFeatureOfInterest';
COMMENT ON COLUMN observatie_verzameling.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ObservatieVerzameling
-- Table type: JOIN
-- Original relation: heeft_lid_observatie
CREATE TABLE observatie_verzameling_observatie (
  -- Foreign key referencing observatie_verzameling(id)
  observatie_verzameling_id VARCHAR,
  -- Foreign key referencing observatie(id)
  observatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van VARCHAR,
  PRIMARY KEY (observatie_verzameling_id, observatie_id)
);

COMMENT ON TABLE observatie_verzameling_observatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ObservatieVerzameling';
COMMENT ON COLUMN observatie_verzameling_observatie.observatie_verzameling_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie_verzameling_observatie.observatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie_verzameling_observatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN observatie_verzameling_observatie.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ObservatieVerzameling
-- Table type: JOIN
-- Original relation: heeft_lid_observatie_verzameling
CREATE TABLE observatie_verzameling_observatie_verzameling (
  -- Foreign key referencing observatie_verzameling(id)
  observatie_verzameling_id VARCHAR,
  -- Foreign key referencing observatie_verzameling(id)
  heeft_lid_observatie_verzameling_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van VARCHAR,
  PRIMARY KEY (observatie_verzameling_id, heeft_lid_observatie_verzameling_id)
);

COMMENT ON TABLE observatie_verzameling_observatie_verzameling IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ObservatieVerzameling';
COMMENT ON COLUMN observatie_verzameling_observatie_verzameling.observatie_verzameling_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie_verzameling_observatie_verzameling.heeft_lid_observatie_verzameling_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN observatie_verzameling_observatie_verzameling.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN observatie_verzameling_observatie_verzameling.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking
CREATE TABLE onttrekking (
  id VARCHAR,
  -- Foreign key referencing onttrekking_identity(gebeurtenis_uuid)
  gebeurtenis_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  productiejaar VARCHAR,
  PRIMARY KEY (id, gebeurtenis_uuid)
);

COMMENT ON TABLE onttrekking IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking';
COMMENT ON COLUMN onttrekking.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN onttrekking.gebeurtenis_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekking.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN onttrekking.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekking.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN onttrekking.productiejaar IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#productiejaar';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking
-- Table type: IDENTITY
CREATE TABLE onttrekking_identity (
  -- Foreign key referencing gebeurtenis(uuid)
  gebeurtenis_uuid VARCHAR,
  PRIMARY KEY (gebeurtenis_uuid)
);

COMMENT ON TABLE onttrekking_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking';
COMMENT ON COLUMN onttrekking_identity.gebeurtenis_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking
-- Table type: JOIN
-- Original relation: wordt_geobserveerd_in_observatie
CREATE TABLE onttrekking_observatie (
  -- Foreign key referencing onttrekking_identity(gebeurtenis_uuid)
  onttrekking_id VARCHAR,
  -- Foreign key referencing observatie(id)
  observatie_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (onttrekking_id, observatie_id)
);

COMMENT ON TABLE onttrekking_observatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking';
COMMENT ON COLUMN onttrekking_observatie.onttrekking_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekking_observatie.observatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN onttrekking_observatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekking_observatie.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking
-- Table type: JOIN
-- Original relation: wordt_geobserveerd_in_observatie_verzameling
CREATE TABLE onttrekking_observatie_verzameling (
  -- Foreign key referencing onttrekking_identity(gebeurtenis_uuid)
  onttrekking_id VARCHAR,
  -- Foreign key referencing observatie_verzameling(id)
  observatie_verzameling_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (onttrekking_id, observatie_verzameling_id)
);

COMMENT ON TABLE onttrekking_observatie_verzameling IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking';
COMMENT ON COLUMN onttrekking_observatie_verzameling.onttrekking_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekking_observatie_verzameling.observatie_verzameling_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN onttrekking_observatie_verzameling.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekking_observatie_verzameling.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking
-- Table type: JOIN
-- Original relation: was_derived_from_proces
CREATE TABLE onttrekking_proces (
  -- Foreign key referencing onttrekking_identity(gebeurtenis_uuid)
  onttrekking_id VARCHAR,
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (onttrekking_id, proces_id)
);

COMMENT ON TABLE onttrekking_proces IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking';
COMMENT ON COLUMN onttrekking_proces.onttrekking_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekking_proces.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN onttrekking_proces.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekking_proces.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt
CREATE TABLE onttrekkingspunt (
  id VARCHAR,
  -- Foreign key referencing onttrekkingspunt_identity(systeem_uuid)
  systeem_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  benaming VARCHAR,
  status VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id, systeem_uuid)
);

COMMENT ON TABLE onttrekkingspunt IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt';
COMMENT ON COLUMN onttrekkingspunt.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN onttrekkingspunt.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN onttrekkingspunt.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekkingspunt.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN onttrekkingspunt.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN onttrekkingspunt.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN onttrekkingspunt.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN onttrekkingspunt.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN onttrekkingspunt.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN onttrekkingspunt.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN onttrekkingspunt.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt
-- Table type: JOIN
-- Original relation: has_deployment_exploitatie
CREATE TABLE onttrekkingspunt_exploitatie (
  -- Foreign key referencing onttrekkingspunt_identity(systeem_uuid)
  onttrekkingspunt_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (onttrekkingspunt_id, exploitatie_id)
);

COMMENT ON TABLE onttrekkingspunt_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt';
COMMENT ON COLUMN onttrekkingspunt_exploitatie.onttrekkingspunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN onttrekkingspunt_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekkingspunt_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN onttrekkingspunt_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE onttrekkingspunt_externe_identificator (
  -- Foreign key referencing onttrekkingspunt_identity(systeem_uuid)
  onttrekkingspunt_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (onttrekkingspunt_id, externe_identificator_id)
);

COMMENT ON TABLE onttrekkingspunt_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt';
COMMENT ON COLUMN onttrekkingspunt_externe_identificator.onttrekkingspunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekkingspunt_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN onttrekkingspunt_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt
-- Table type: JOIN
-- Original relation: heeft_sub_systeem_filter
CREATE TABLE onttrekkingspunt_filter (
  -- Foreign key referencing onttrekkingspunt_identity(systeem_uuid)
  onttrekkingspunt_id VARCHAR,
  -- Foreign key referencing filter(systeem_uuid)
  filter_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (onttrekkingspunt_id, filter_id)
);

COMMENT ON TABLE onttrekkingspunt_filter IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt';
COMMENT ON COLUMN onttrekkingspunt_filter.onttrekkingspunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_filter.filter_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_filter.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekkingspunt_filter.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN onttrekkingspunt_filter.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt
-- Table type: IDENTITY
CREATE TABLE onttrekkingspunt_identity (
  -- Foreign key referencing systeem(uuid)
  systeem_uuid VARCHAR,
  PRIMARY KEY (systeem_uuid)
);

COMMENT ON TABLE onttrekkingspunt_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt';
COMMENT ON COLUMN onttrekkingspunt_identity.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt
-- Table type: JOIN
-- Original relation: heeft_eigenschap_systeemeigenschap
CREATE TABLE onttrekkingspunt_systeemeigenschap (
  -- Foreign key referencing onttrekkingspunt_identity(systeem_uuid)
  onttrekkingspunt_id VARCHAR,
  -- Foreign key referencing systeemeigenschap(uuid)
  systeemeigenschap_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (onttrekkingspunt_id, systeemeigenschap_id)
);

COMMENT ON TABLE onttrekkingspunt_systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekkingspunt';
COMMENT ON COLUMN onttrekkingspunt_systeemeigenschap.onttrekkingspunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_systeemeigenschap.systeemeigenschap_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN onttrekkingspunt_systeemeigenschap.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN onttrekkingspunt_systeemeigenschap.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN onttrekkingspunt_systeemeigenschap.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- http://www.w3.org/ns/org#Organization
CREATE TABLE organisatie (
  uuid VARCHAR,
  uri VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE organisatie IS 'http://www.w3.org/ns/org#Organization';
COMMENT ON COLUMN organisatie.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN organisatie.uri IS 'http://example.org/vocab/uri';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces
CREATE TABLE proces (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing proces(id)
  onderdeel_van VARCHAR,
  beschrijving VARCHAR,
  benaming VARCHAR,
  -- Foreign key referencing exploitatie(id)
  systeem VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  in_gebruik_tot DATE,
  in_gebruik_vanaf DATE,
  rubriek VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE proces IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces';
COMMENT ON COLUMN proces.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN proces.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN proces.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN proces.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN proces.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN proces.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN proces.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN proces.onderdeel_van IS 'http://purl.org/net/p-plan#isStepOfPlan';
COMMENT ON COLUMN proces.beschrijving IS 'http://www.w3.org/2000/01/rdf-schema#comment';
COMMENT ON COLUMN proces.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN proces.systeem IS 'http://www.w3.org/ns/ssn/implementedBy';
COMMENT ON COLUMN proces.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';
COMMENT ON COLUMN proces.in_gebruik_tot IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#inGebruikTot';
COMMENT ON COLUMN proces.in_gebruik_vanaf IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#inGebruikVanaf';
COMMENT ON COLUMN proces.rubriek IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#rubriek';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE proces_externe_identificator (
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (proces_id, externe_identificator_id)
);

COMMENT ON TABLE proces_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces';
COMMENT ON COLUMN proces_externe_identificator.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN proces_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN proces_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN proces_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces
-- Table type: JOIN
-- Original relation: has_step_proces
CREATE TABLE proces_proces_has_step (
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  -- Foreign key referencing proces(id)
  has_step_proces_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (proces_id, has_step_proces_id)
);

COMMENT ON TABLE proces_proces_has_step IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces';
COMMENT ON COLUMN proces_proces_has_step.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces_proces_has_step.has_step_proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces_proces_has_step.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN proces_proces_has_step.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN proces_proces_has_step.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces
-- Table type: JOIN
-- Original relation: volgt_op_proces
CREATE TABLE proces_proces_volgt_op (
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  -- Foreign key referencing proces(id)
  volgt_op_proces_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (proces_id, volgt_op_proces_id)
);

COMMENT ON TABLE proces_proces_volgt_op IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces';
COMMENT ON COLUMN proces_proces_volgt_op.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces_proces_volgt_op.volgt_op_proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces_proces_volgt_op.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN proces_proces_volgt_op.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN proces_proces_volgt_op.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces
-- Table type: JOIN
-- Original relation: proces_procesvariabele
CREATE TABLE proces_procesvariabele (
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  -- Foreign key referencing procesvariabele(uuid)
  procesvariabele_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  relation_type proces_procesvariabele_merge_type,
  PRIMARY KEY (proces_id, procesvariabele_id, relation_type)
);

COMMENT ON TABLE proces_procesvariabele IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces';
COMMENT ON COLUMN proces_procesvariabele.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN proces_procesvariabele.procesvariabele_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN proces_procesvariabele.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN proces_procesvariabele.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN proces_procesvariabele.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Procesvariabele
CREATE TABLE procesvariabele (
  uuid VARCHAR,
  uri VARCHAR,
  type VARCHAR,
  eenheid VARCHAR,
  waarde DECIMAL,
  benaming VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE procesvariabele IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Procesvariabele';
COMMENT ON COLUMN procesvariabele.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN procesvariabele.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN procesvariabele.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN procesvariabele.eenheid IS 'http://qudt.org/schema/qudt/hasUnit';
COMMENT ON COLUMN procesvariabele.waarde IS 'http://qudt.org/schema/qudt/numericValue';
COMMENT ON COLUMN procesvariabele.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Procesvariabele
-- Table type: JOIN
-- Original relation: is_input_var_of_proces
CREATE TABLE procesvariabele_proces (
  -- Foreign key referencing procesvariabele(uuid)
  procesvariabele_id VARCHAR,
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  PRIMARY KEY (procesvariabele_id, proces_id)
);

COMMENT ON TABLE procesvariabele_proces IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Procesvariabele';
COMMENT ON COLUMN procesvariabele_proces.procesvariabele_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN procesvariabele_proces.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat
CREATE TABLE resultaat (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  -- Foreign key referencing resultaat_dataset(id)
  data_set VARCHAR,
  eenheid VARCHAR,
  waarde DECIMAL,
  beschrijving VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE resultaat IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat';
COMMENT ON COLUMN resultaat.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN resultaat.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN resultaat.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN resultaat.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN resultaat.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN resultaat.data_set IS 'http://purl.org/linked-data/cube#dataSet';
COMMENT ON COLUMN resultaat.eenheid IS 'http://qudt.org/schema/qudt/hasUnit';
COMMENT ON COLUMN resultaat.waarde IS 'http://qudt.org/schema/qudt/numericValue';
COMMENT ON COLUMN resultaat.beschrijving IS 'http://www.w3.org/2000/01/rdf-schema#comment';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ResultaatDataset
CREATE TABLE resultaat_dataset (
  id VARCHAR,
  uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  source VARCHAR,
  structure VARCHAR,
  productiejaar VARCHAR,
  PRIMARY KEY (id)
);

COMMENT ON TABLE resultaat_dataset IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ResultaatDataset';
COMMENT ON COLUMN resultaat_dataset.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN resultaat_dataset.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN resultaat_dataset.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN resultaat_dataset.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN resultaat_dataset.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN resultaat_dataset.source IS 'http://purl.org/dc/terms/source';
COMMENT ON COLUMN resultaat_dataset.structure IS 'http://purl.org/linked-data/cube#structure';
COMMENT ON COLUMN resultaat_dataset.productiejaar IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#productiejaar';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap
CREATE TABLE resultaat_eigenschap (
  id VARCHAR NOT NULL,
  objectwaarde VARCHAR NOT NULL,
  predicaat VARCHAR NOT NULL,
  datatype VARCHAR,
  taal VARCHAR,
  objectsoort VARCHAR NOT NULL,
  -- Foreign key referencing resultaat(id)
  resultaat VARCHAR NOT NULL,
  PRIMARY KEY (id),
  CHECK (objectsoort IN ('IRI', 'LITERAL')),
  CHECK (objectsoort <> 'IRI' OR (datatype IS NULL AND taal IS NULL)),
  CHECK (taal IS NULL OR (taal <> '' AND (datatype IS NULL OR datatype = 'http://www.w3.org/1999/02/22-rdf-syntax-ns#langString'))),
  CHECK (datatype IS NULL OR datatype <> 'http://www.w3.org/1999/02/22-rdf-syntax-ns#langString' OR taal IS NOT NULL)
);

COMMENT ON TABLE resultaat_eigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap';
COMMENT ON COLUMN resultaat_eigenschap.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/id';
COMMENT ON COLUMN resultaat_eigenschap.objectwaarde IS 'http://www.w3.org/1999/02/22-rdf-syntax-ns#object';
COMMENT ON COLUMN resultaat_eigenschap.predicaat IS 'http://www.w3.org/1999/02/22-rdf-syntax-ns#predicate';
COMMENT ON COLUMN resultaat_eigenschap.datatype IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/datatype';
COMMENT ON COLUMN resultaat_eigenschap.taal IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/language';
COMMENT ON COLUMN resultaat_eigenschap.objectsoort IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/objectKind';
COMMENT ON COLUMN resultaat_eigenschap.resultaat IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/metadata-reference';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Rubriek
CREATE TABLE rubriek (
  uuid VARCHAR,
  uri VARCHAR,
  type VARCHAR,
  definition VARCHAR,
  notatie VARCHAR,
  notatie_datatype VARCHAR,
  primaire_bron VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE rubriek IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Rubriek';
COMMENT ON COLUMN rubriek.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN rubriek.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN rubriek.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN rubriek.definition IS 'http://www.w3.org/2004/02/skos/core#definition';
COMMENT ON COLUMN rubriek.notatie IS 'http://www.w3.org/2004/02/skos/core#notation';
COMMENT ON COLUMN rubriek.notatie_datatype IS 'http://www.w3.org/2004/02/skos/core#notation';
COMMENT ON COLUMN rubriek.primaire_bron IS 'http://www.w3.org/ns/prov#hadPrimarySource';

----------------------------------------------------------------------

-- http://www.w3.org/ns/ssn/System
CREATE TABLE systeem (
  uuid VARCHAR,
  uri VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE systeem IS 'http://www.w3.org/ns/ssn/System';
COMMENT ON COLUMN systeem.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN systeem.uri IS 'http://example.org/vocab/uri';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Systeemeigenschap
CREATE TABLE systeemeigenschap (
  uuid VARCHAR,
  uri VARCHAR,
  type VARCHAR,
  eenheid VARCHAR,
  benaming VARCHAR,
  value VARCHAR,
  datatype VARCHAR,
  datatype_datatype VARCHAR,
  -- Foreign key referencing rubriek(uuid)
  parameter VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Systeemeigenschap';
COMMENT ON COLUMN systeemeigenschap.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN systeemeigenschap.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN systeemeigenschap.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN systeemeigenschap.eenheid IS 'http://qudt.org/schema/qudt/hasUnit';
COMMENT ON COLUMN systeemeigenschap.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN systeemeigenschap.value IS 'http://www.w3.org/2000/01/rdf-schema#value';
COMMENT ON COLUMN systeemeigenschap.datatype IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#datatype';
COMMENT ON COLUMN systeemeigenschap.datatype_datatype IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#datatype';
COMMENT ON COLUMN systeemeigenschap.parameter IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#parameter';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitvoerder
CREATE TABLE uitvoerder (
  uuid VARCHAR,
  uri VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE uitvoerder IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitvoerder';
COMMENT ON COLUMN uitvoerder.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitvoerder.uri IS 'http://example.org/vocab/uri';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt
CREATE TABLE uitwisselpunt (
  id VARCHAR,
  -- Foreign key referencing uitwisselpunt_identity(systeem_uuid)
  systeem_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  aangepast_op TIMESTAMP,
  type VARCHAR,
  -- Foreign key referencing geometry(uuid)
  geometrie VARCHAR,
  benaming VARCHAR,
  status VARCHAR,
  -- Foreign key referencing aangifte(id)
  aangifte VARCHAR,
  PRIMARY KEY (id, systeem_uuid)
);

COMMENT ON TABLE uitwisselpunt IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt';
COMMENT ON COLUMN uitwisselpunt.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN uitwisselpunt.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN uitwisselpunt.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN uitwisselpunt.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN uitwisselpunt.geldig_tot IS 'http://purl.org/dc/terms/valid';
COMMENT ON COLUMN uitwisselpunt.aangepast_op IS 'http://purl.org/dc/terms/modified';
COMMENT ON COLUMN uitwisselpunt.type IS 'http://purl.org/dc/terms/type';
COMMENT ON COLUMN uitwisselpunt.geometrie IS 'http://www.opengis.net/ont/geosparql#hasGeometry';
COMMENT ON COLUMN uitwisselpunt.benaming IS 'http://www.w3.org/2000/01/rdf-schema#label';
COMMENT ON COLUMN uitwisselpunt.status IS 'http://www.w3.org/ns/adms#status';
COMMENT ON COLUMN uitwisselpunt.aangifte IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt
-- Table type: JOIN
-- Original relation: has_deployment_exploitatie
CREATE TABLE uitwisselpunt_exploitatie (
  -- Foreign key referencing uitwisselpunt_identity(systeem_uuid)
  uitwisselpunt_id VARCHAR,
  -- Foreign key referencing exploitatie(id)
  exploitatie_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (uitwisselpunt_id, exploitatie_id)
);

COMMENT ON TABLE uitwisselpunt_exploitatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt';
COMMENT ON COLUMN uitwisselpunt_exploitatie.uitwisselpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_exploitatie.exploitatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN uitwisselpunt_exploitatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN uitwisselpunt_exploitatie.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN uitwisselpunt_exploitatie.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt
-- Table type: JOIN
-- Original relation: identifier_externe_identificator
CREATE TABLE uitwisselpunt_externe_identificator (
  -- Foreign key referencing uitwisselpunt_identity(systeem_uuid)
  uitwisselpunt_id VARCHAR,
  -- Foreign key referencing externe_identificator(uuid)
  externe_identificator_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (uitwisselpunt_id, externe_identificator_id)
);

COMMENT ON TABLE uitwisselpunt_externe_identificator IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt';
COMMENT ON COLUMN uitwisselpunt_externe_identificator.uitwisselpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_externe_identificator.externe_identificator_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_externe_identificator.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN uitwisselpunt_externe_identificator.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN uitwisselpunt_externe_identificator.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt
-- Table type: JOIN
-- Original relation: heeft_sub_systeem_filter
CREATE TABLE uitwisselpunt_filter (
  -- Foreign key referencing uitwisselpunt_identity(systeem_uuid)
  uitwisselpunt_id VARCHAR,
  -- Foreign key referencing filter(systeem_uuid)
  filter_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (uitwisselpunt_id, filter_id)
);

COMMENT ON TABLE uitwisselpunt_filter IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt';
COMMENT ON COLUMN uitwisselpunt_filter.uitwisselpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_filter.filter_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_filter.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN uitwisselpunt_filter.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN uitwisselpunt_filter.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt
-- Table type: IDENTITY
CREATE TABLE uitwisselpunt_identity (
  -- Foreign key referencing systeem(uuid)
  systeem_uuid VARCHAR,
  PRIMARY KEY (systeem_uuid)
);

COMMENT ON TABLE uitwisselpunt_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt';
COMMENT ON COLUMN uitwisselpunt_identity.systeem_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt
-- Table type: JOIN
-- Original relation: heeft_eigenschap_systeemeigenschap
CREATE TABLE uitwisselpunt_systeemeigenschap (
  -- Foreign key referencing uitwisselpunt_identity(systeem_uuid)
  uitwisselpunt_id VARCHAR,
  -- Foreign key referencing systeemeigenschap(uuid)
  systeemeigenschap_id VARCHAR,
  aangemaakt_op TIMESTAMP,
  geldig_van DATE,
  geldig_tot DATE,
  PRIMARY KEY (uitwisselpunt_id, systeemeigenschap_id)
);

COMMENT ON TABLE uitwisselpunt_systeemeigenschap IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Uitwisselpunt';
COMMENT ON COLUMN uitwisselpunt_systeemeigenschap.uitwisselpunt_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_systeemeigenschap.systeemeigenschap_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN uitwisselpunt_systeemeigenschap.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN uitwisselpunt_systeemeigenschap.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN uitwisselpunt_systeemeigenschap.geldig_tot IS 'http://purl.org/dc/terms/valid';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik
CREATE TABLE verbruik (
  id VARCHAR,
  -- Foreign key referencing verbruik_identity(gebeurtenis_uuid)
  gebeurtenis_uuid VARCHAR,
  uri VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  productiejaar VARCHAR,
  PRIMARY KEY (id, gebeurtenis_uuid)
);

COMMENT ON TABLE verbruik IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik';
COMMENT ON COLUMN verbruik.id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN verbruik.gebeurtenis_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN verbruik.uri IS 'http://example.org/vocab/uri';
COMMENT ON COLUMN verbruik.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN verbruik.geldig_van IS 'http://purl.org/dc/terms/issued';
COMMENT ON COLUMN verbruik.productiejaar IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#productiejaar';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik
-- Table type: IDENTITY
CREATE TABLE verbruik_identity (
  -- Foreign key referencing gebeurtenis(uuid)
  gebeurtenis_uuid VARCHAR,
  PRIMARY KEY (gebeurtenis_uuid)
);

COMMENT ON TABLE verbruik_identity IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik';
COMMENT ON COLUMN verbruik_identity.gebeurtenis_uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik
-- Table type: JOIN
-- Original relation: wordt_geobserveerd_in_observatie
CREATE TABLE verbruik_observatie (
  -- Foreign key referencing verbruik_identity(gebeurtenis_uuid)
  verbruik_id VARCHAR,
  -- Foreign key referencing observatie(id)
  observatie_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (verbruik_id, observatie_id)
);

COMMENT ON TABLE verbruik_observatie IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik';
COMMENT ON COLUMN verbruik_observatie.verbruik_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN verbruik_observatie.observatie_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN verbruik_observatie.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN verbruik_observatie.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik
-- Table type: JOIN
-- Original relation: wordt_geobserveerd_in_observatie_verzameling
CREATE TABLE verbruik_observatie_verzameling (
  -- Foreign key referencing verbruik_identity(gebeurtenis_uuid)
  verbruik_id VARCHAR,
  -- Foreign key referencing observatie_verzameling(id)
  observatie_verzameling_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (verbruik_id, observatie_verzameling_id)
);

COMMENT ON TABLE verbruik_observatie_verzameling IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik';
COMMENT ON COLUMN verbruik_observatie_verzameling.verbruik_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN verbruik_observatie_verzameling.observatie_verzameling_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN verbruik_observatie_verzameling.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN verbruik_observatie_verzameling.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik
-- Table type: JOIN
-- Original relation: was_derived_from_proces
CREATE TABLE verbruik_proces (
  -- Foreign key referencing verbruik_identity(gebeurtenis_uuid)
  verbruik_id VARCHAR,
  -- Foreign key referencing proces(id)
  proces_id VARCHAR,
  aangemaakt_op VARCHAR,
  geldig_van VARCHAR,
  PRIMARY KEY (verbruik_id, proces_id)
);

COMMENT ON TABLE verbruik_proces IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Verbruik';
COMMENT ON COLUMN verbruik_proces.verbruik_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN verbruik_proces.proces_id IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id';
COMMENT ON COLUMN verbruik_proces.aangemaakt_op IS 'http://purl.org/dc/terms/created';
COMMENT ON COLUMN verbruik_proces.geldig_van IS 'http://purl.org/dc/terms/issued';

----------------------------------------------------------------------

-- http://www.w3.org/ns/org#Site
CREATE TABLE vestiging (
  uuid VARCHAR,
  uri VARCHAR,
  PRIMARY KEY (uuid)
);

COMMENT ON TABLE vestiging IS 'http://www.w3.org/ns/org#Site';
COMMENT ON COLUMN vestiging.uuid IS 'https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId';
COMMENT ON COLUMN vestiging.uri IS 'http://example.org/vocab/uri';

----------------------------------------------------------------------

-- Foreign key constraints

ALTER TABLE aangifte ADD FOREIGN KEY (onderdeel_van) REFERENCES aangiftebundel(id);
ALTER TABLE aangifte_exploitatie ADD FOREIGN KEY (aangifte_id) REFERENCES aangifte(id);
ALTER TABLE aangifte_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE aangiftebundel ADD FOREIGN KEY (creator) REFERENCES exploitant(uuid);
ALTER TABLE contactpersoon ADD FOREIGN KEY (has_target) REFERENCES exploitatie(id);
ALTER TABLE emissie ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES emissie_identity(gebeurtenis_uuid);
ALTER TABLE emissie ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES emissie_identity(gebeurtenis_uuid);
ALTER TABLE emissie_identity ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES gebeurtenis(uuid);
ALTER TABLE emissie_observatie ADD FOREIGN KEY (emissie_id) REFERENCES emissie_identity(gebeurtenis_uuid);
ALTER TABLE emissie_observatie ADD FOREIGN KEY (observatie_id) REFERENCES observatie(id);
ALTER TABLE emissie_observatie_verzameling ADD FOREIGN KEY (emissie_id) REFERENCES emissie_identity(gebeurtenis_uuid);
ALTER TABLE emissie_observatie_verzameling ADD FOREIGN KEY (observatie_verzameling_id) REFERENCES observatie_verzameling(id);
ALTER TABLE emissie_proces ADD FOREIGN KEY (emissie_id) REFERENCES emissie_identity(gebeurtenis_uuid);
ALTER TABLE emissie_proces ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE emissiepunt ADD FOREIGN KEY (systeem_uuid) REFERENCES emissiepunt_identity(systeem_uuid);
ALTER TABLE emissiepunt ADD FOREIGN KEY (systeem_uuid) REFERENCES emissiepunt_identity(systeem_uuid);
ALTER TABLE emissiepunt ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE emissiepunt ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE emissiepunt_exploitatie ADD FOREIGN KEY (emissiepunt_id) REFERENCES emissiepunt_identity(systeem_uuid);
ALTER TABLE emissiepunt_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE emissiepunt_externe_identificator ADD FOREIGN KEY (emissiepunt_id) REFERENCES emissiepunt_identity(systeem_uuid);
ALTER TABLE emissiepunt_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE emissiepunt_identity ADD FOREIGN KEY (systeem_uuid) REFERENCES systeem(uuid);
ALTER TABLE emissiepunt_systeem ADD FOREIGN KEY (emissiepunt_id) REFERENCES emissiepunt_identity(systeem_uuid);
ALTER TABLE emissiepunt_systeem ADD FOREIGN KEY (systeem_id) REFERENCES systeem(uuid);
ALTER TABLE emissiepunt_systeemeigenschap ADD FOREIGN KEY (emissiepunt_id) REFERENCES emissiepunt_identity(systeem_uuid);
ALTER TABLE emissiepunt_systeemeigenschap ADD FOREIGN KEY (systeemeigenschap_id) REFERENCES systeemeigenschap(uuid);
ALTER TABLE exploitant ADD FOREIGN KEY (adres) REFERENCES adres(uuid);
ALTER TABLE exploitant ADD FOREIGN KEY (primaire_bron) REFERENCES organisatie(uuid);
ALTER TABLE exploitatie ADD FOREIGN KEY (locatie) REFERENCES exploitatielocatie(id);
ALTER TABLE exploitatie ADD FOREIGN KEY (implementeert_proces) REFERENCES proces(id);
ALTER TABLE exploitatie ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE exploitatie_externe_identificator ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE exploitatie_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE exploitatie_systeem ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE exploitatie_systeem ADD FOREIGN KEY (systeem_id) REFERENCES systeem(uuid);
ALTER TABLE exploitatielocatie ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE exploitatielocatie ADD FOREIGN KEY (adres) REFERENCES adres(uuid);
ALTER TABLE exploitatielocatie ADD FOREIGN KEY (primaire_bron) REFERENCES vestiging(uuid);
ALTER TABLE exploitatielocatie ADD FOREIGN KEY (toegewezen_aan) REFERENCES exploitant(uuid);
ALTER TABLE exploitatielocatie ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE exploitatielocatie_exploitatie ADD FOREIGN KEY (exploitatielocatie_id) REFERENCES exploitatielocatie(id);
ALTER TABLE exploitatielocatie_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE exploitatielocatie_externe_identificator ADD FOREIGN KEY (exploitatielocatie_id) REFERENCES exploitatielocatie(id);
ALTER TABLE exploitatielocatie_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE exploitatietoestandstuk ADD FOREIGN KEY (onderdeel_van) REFERENCES aangifte(id);
ALTER TABLE exploitatietoestandstuk ADD FOREIGN KEY (onderwerp) REFERENCES exploitatie(id);
ALTER TABLE filter ADD FOREIGN KEY (systeem_uuid) REFERENCES systeem(uuid);
ALTER TABLE filter ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE filter ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE filter_exploitatie ADD FOREIGN KEY (filter_id) REFERENCES filter(systeem_uuid);
ALTER TABLE filter_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE filter_externe_identificator ADD FOREIGN KEY (filter_id) REFERENCES filter(systeem_uuid);
ALTER TABLE filter_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE filter_systeemeigenschap ADD FOREIGN KEY (filter_id) REFERENCES filter(systeem_uuid);
ALTER TABLE filter_systeemeigenschap ADD FOREIGN KEY (systeemeigenschap_id) REFERENCES systeemeigenschap(uuid);
ALTER TABLE installatie ADD FOREIGN KEY (systeem_uuid) REFERENCES installatie_identity(systeem_uuid);
ALTER TABLE installatie ADD FOREIGN KEY (systeem_uuid) REFERENCES installatie_identity(systeem_uuid);
ALTER TABLE installatie ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE installatie ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE installatie_exploitatie ADD FOREIGN KEY (installatie_id) REFERENCES installatie_identity(systeem_uuid);
ALTER TABLE installatie_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE installatie_externe_identificator ADD FOREIGN KEY (installatie_id) REFERENCES installatie_identity(systeem_uuid);
ALTER TABLE installatie_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE installatie_identity ADD FOREIGN KEY (systeem_uuid) REFERENCES systeem(uuid);
ALTER TABLE installatie_systeem ADD FOREIGN KEY (installatie_id) REFERENCES installatie_identity(systeem_uuid);
ALTER TABLE installatie_systeem ADD FOREIGN KEY (systeem_id) REFERENCES systeem(uuid);
ALTER TABLE installatie_systeemeigenschap ADD FOREIGN KEY (installatie_id) REFERENCES installatie_identity(systeem_uuid);
ALTER TABLE installatie_systeemeigenschap ADD FOREIGN KEY (systeemeigenschap_id) REFERENCES systeemeigenschap(uuid);
ALTER TABLE meetpunt ADD FOREIGN KEY (systeem_uuid) REFERENCES meetpunt_identity(systeem_uuid);
ALTER TABLE meetpunt ADD FOREIGN KEY (systeem_uuid) REFERENCES meetpunt_identity(systeem_uuid);
ALTER TABLE meetpunt ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE meetpunt ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE meetpunt_exploitatie ADD FOREIGN KEY (meetpunt_id) REFERENCES meetpunt_identity(systeem_uuid);
ALTER TABLE meetpunt_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE meetpunt_externe_identificator ADD FOREIGN KEY (meetpunt_id) REFERENCES meetpunt_identity(systeem_uuid);
ALTER TABLE meetpunt_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE meetpunt_filter ADD FOREIGN KEY (meetpunt_id) REFERENCES meetpunt_identity(systeem_uuid);
ALTER TABLE meetpunt_filter ADD FOREIGN KEY (filter_id) REFERENCES filter(systeem_uuid);
ALTER TABLE meetpunt_identity ADD FOREIGN KEY (systeem_uuid) REFERENCES systeem(uuid);
ALTER TABLE meetpunt_systeemeigenschap ADD FOREIGN KEY (meetpunt_id) REFERENCES meetpunt_identity(systeem_uuid);
ALTER TABLE meetpunt_systeemeigenschap ADD FOREIGN KEY (systeemeigenschap_id) REFERENCES systeemeigenschap(uuid);
ALTER TABLE observatie ADD FOREIGN KEY (betrekking_tot) REFERENCES gebeurtenis(uuid);
ALTER TABLE observatie ADD FOREIGN KEY (heeft_resultaat) REFERENCES resultaat(id);
ALTER TABLE observatie ADD FOREIGN KEY (is_lid_van) REFERENCES observatie_verzameling(id);
ALTER TABLE observatie ADD FOREIGN KEY (waargenomen_met) REFERENCES systeem(uuid);
ALTER TABLE observatie ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE observatie_uitvoerder ADD FOREIGN KEY (observatie_id) REFERENCES observatie(id);
ALTER TABLE observatie_uitvoerder ADD FOREIGN KEY (uitvoerder_id) REFERENCES uitvoerder(uuid);
ALTER TABLE observatie_verzameling ADD FOREIGN KEY (betrekking_tot) REFERENCES gebeurtenis(uuid);
ALTER TABLE observatie_verzameling ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE observatie_verzameling_observatie ADD FOREIGN KEY (observatie_verzameling_id) REFERENCES observatie_verzameling(id);
ALTER TABLE observatie_verzameling_observatie ADD FOREIGN KEY (observatie_id) REFERENCES observatie(id);
ALTER TABLE observatie_verzameling_observatie_verzameling ADD FOREIGN KEY (observatie_verzameling_id) REFERENCES observatie_verzameling(id);
ALTER TABLE observatie_verzameling_observatie_verzameling ADD FOREIGN KEY (heeft_lid_observatie_verzameling_id) REFERENCES observatie_verzameling(id);
ALTER TABLE onttrekking ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES onttrekking_identity(gebeurtenis_uuid);
ALTER TABLE onttrekking ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES onttrekking_identity(gebeurtenis_uuid);
ALTER TABLE onttrekking_identity ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES gebeurtenis(uuid);
ALTER TABLE onttrekking_observatie ADD FOREIGN KEY (onttrekking_id) REFERENCES onttrekking_identity(gebeurtenis_uuid);
ALTER TABLE onttrekking_observatie ADD FOREIGN KEY (observatie_id) REFERENCES observatie(id);
ALTER TABLE onttrekking_observatie_verzameling ADD FOREIGN KEY (onttrekking_id) REFERENCES onttrekking_identity(gebeurtenis_uuid);
ALTER TABLE onttrekking_observatie_verzameling ADD FOREIGN KEY (observatie_verzameling_id) REFERENCES observatie_verzameling(id);
ALTER TABLE onttrekking_proces ADD FOREIGN KEY (onttrekking_id) REFERENCES onttrekking_identity(gebeurtenis_uuid);
ALTER TABLE onttrekking_proces ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE onttrekkingspunt ADD FOREIGN KEY (systeem_uuid) REFERENCES onttrekkingspunt_identity(systeem_uuid);
ALTER TABLE onttrekkingspunt ADD FOREIGN KEY (systeem_uuid) REFERENCES onttrekkingspunt_identity(systeem_uuid);
ALTER TABLE onttrekkingspunt ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE onttrekkingspunt ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE onttrekkingspunt_exploitatie ADD FOREIGN KEY (onttrekkingspunt_id) REFERENCES onttrekkingspunt_identity(systeem_uuid);
ALTER TABLE onttrekkingspunt_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE onttrekkingspunt_externe_identificator ADD FOREIGN KEY (onttrekkingspunt_id) REFERENCES onttrekkingspunt_identity(systeem_uuid);
ALTER TABLE onttrekkingspunt_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE onttrekkingspunt_filter ADD FOREIGN KEY (onttrekkingspunt_id) REFERENCES onttrekkingspunt_identity(systeem_uuid);
ALTER TABLE onttrekkingspunt_filter ADD FOREIGN KEY (filter_id) REFERENCES filter(systeem_uuid);
ALTER TABLE onttrekkingspunt_identity ADD FOREIGN KEY (systeem_uuid) REFERENCES systeem(uuid);
ALTER TABLE onttrekkingspunt_systeemeigenschap ADD FOREIGN KEY (onttrekkingspunt_id) REFERENCES onttrekkingspunt_identity(systeem_uuid);
ALTER TABLE onttrekkingspunt_systeemeigenschap ADD FOREIGN KEY (systeemeigenschap_id) REFERENCES systeemeigenschap(uuid);
ALTER TABLE proces ADD FOREIGN KEY (onderdeel_van) REFERENCES proces(id);
ALTER TABLE proces ADD FOREIGN KEY (systeem) REFERENCES exploitatie(id);
ALTER TABLE proces ADD FOREIGN KEY (systeem) REFERENCES systeem(uuid);
ALTER TABLE proces ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE proces_externe_identificator ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE proces_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE proces_proces_has_step ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE proces_proces_has_step ADD FOREIGN KEY (has_step_proces_id) REFERENCES proces(id);
ALTER TABLE proces_proces_volgt_op ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE proces_proces_volgt_op ADD FOREIGN KEY (volgt_op_proces_id) REFERENCES proces(id);
ALTER TABLE proces_procesvariabele ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE proces_procesvariabele ADD FOREIGN KEY (procesvariabele_id) REFERENCES procesvariabele(uuid);
ALTER TABLE procesvariabele_proces ADD FOREIGN KEY (procesvariabele_id) REFERENCES procesvariabele(uuid);
ALTER TABLE procesvariabele_proces ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
ALTER TABLE resultaat ADD FOREIGN KEY (data_set) REFERENCES resultaat_dataset(id);
ALTER TABLE resultaat_eigenschap ADD FOREIGN KEY (resultaat) REFERENCES resultaat(id);
ALTER TABLE systeemeigenschap ADD FOREIGN KEY (parameter) REFERENCES rubriek(uuid);
ALTER TABLE uitwisselpunt ADD FOREIGN KEY (systeem_uuid) REFERENCES uitwisselpunt_identity(systeem_uuid);
ALTER TABLE uitwisselpunt ADD FOREIGN KEY (systeem_uuid) REFERENCES uitwisselpunt_identity(systeem_uuid);
ALTER TABLE uitwisselpunt ADD FOREIGN KEY (geometrie) REFERENCES geometry(uuid);
ALTER TABLE uitwisselpunt ADD FOREIGN KEY (aangifte) REFERENCES aangifte(id);
ALTER TABLE uitwisselpunt_exploitatie ADD FOREIGN KEY (uitwisselpunt_id) REFERENCES uitwisselpunt_identity(systeem_uuid);
ALTER TABLE uitwisselpunt_exploitatie ADD FOREIGN KEY (exploitatie_id) REFERENCES exploitatie(id);
ALTER TABLE uitwisselpunt_externe_identificator ADD FOREIGN KEY (uitwisselpunt_id) REFERENCES uitwisselpunt_identity(systeem_uuid);
ALTER TABLE uitwisselpunt_externe_identificator ADD FOREIGN KEY (externe_identificator_id) REFERENCES externe_identificator(uuid);
ALTER TABLE uitwisselpunt_filter ADD FOREIGN KEY (uitwisselpunt_id) REFERENCES uitwisselpunt_identity(systeem_uuid);
ALTER TABLE uitwisselpunt_filter ADD FOREIGN KEY (filter_id) REFERENCES filter(systeem_uuid);
ALTER TABLE uitwisselpunt_identity ADD FOREIGN KEY (systeem_uuid) REFERENCES systeem(uuid);
ALTER TABLE uitwisselpunt_systeemeigenschap ADD FOREIGN KEY (uitwisselpunt_id) REFERENCES uitwisselpunt_identity(systeem_uuid);
ALTER TABLE uitwisselpunt_systeemeigenschap ADD FOREIGN KEY (systeemeigenschap_id) REFERENCES systeemeigenschap(uuid);
ALTER TABLE verbruik ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES verbruik_identity(gebeurtenis_uuid);
ALTER TABLE verbruik ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES verbruik_identity(gebeurtenis_uuid);
ALTER TABLE verbruik_identity ADD FOREIGN KEY (gebeurtenis_uuid) REFERENCES gebeurtenis(uuid);
ALTER TABLE verbruik_observatie ADD FOREIGN KEY (verbruik_id) REFERENCES verbruik_identity(gebeurtenis_uuid);
ALTER TABLE verbruik_observatie ADD FOREIGN KEY (observatie_id) REFERENCES observatie(id);
ALTER TABLE verbruik_observatie_verzameling ADD FOREIGN KEY (verbruik_id) REFERENCES verbruik_identity(gebeurtenis_uuid);
ALTER TABLE verbruik_observatie_verzameling ADD FOREIGN KEY (observatie_verzameling_id) REFERENCES observatie_verzameling(id);
ALTER TABLE verbruik_proces ADD FOREIGN KEY (verbruik_id) REFERENCES verbruik_identity(gebeurtenis_uuid);
ALTER TABLE verbruik_proces ADD FOREIGN KEY (proces_id) REFERENCES proces(id);
