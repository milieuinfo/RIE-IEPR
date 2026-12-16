import { jsonObject, jsonMember, jsonArrayMember } from 'typedjson';

/**
 * ResultaatDataset
 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#ResultaatDataset}
 * Een RDF Cube-dataset voor een bronrapportversie, verslagjaar en DSD. De bronobservatie maakt deel uit van de dimensiesleutel.
 */
@jsonObject
export class ResultaatDataset {
	/**
	 * id
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id}
	 */
	@jsonMember({ name: 'id' })
	id: string;

	/**
	 * uuid
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId}
	 * UUID
	 */
	@jsonMember({ name: 'uuid' })
	uuid: string;

	/**
	 * uri
	 * @see {@link http://example.org/vocab/uri}
	 * URI
	 */
	@jsonMember({ name: 'uri' })
	uri: string;

	/**
	 * created
	 * @see {@link http://purl.org/dc/terms/created}
	 */
	@jsonMember({ name: 'created' })
	aangemaaktOp: string;

	/**
	 * issued
	 * @see {@link http://purl.org/dc/terms/issued}
	 */
	@jsonMember({ name: 'issued' })
	geldigVan: string;

	/**
	 * source
	 * @see {@link http://purl.org/dc/terms/source}
	 */
	@jsonMember({ name: 'source' })
	source: string;

	/**
	 * structure
	 * @see {@link http://purl.org/linked-data/cube#structure}
	 */
	@jsonMember({ name: 'structure' })
	structure: string;

	/**
	 * productiejaar
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#productiejaar}
	 * Het jaar waarop een gerapporteerde emissie, onttrekking of verbruik betrekking heeft.
	 */
	@jsonMember({ name: 'productiejaar' })
	productiejaar: string;

}
