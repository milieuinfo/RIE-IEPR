import { Resultaat } from './resultaat.model';
import { jsonObject, jsonMember, jsonArrayMember } from 'typedjson';

/**
 * ResultaatEigenschap
 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap}
 */
@jsonObject
export class ResultaatEigenschap {
	/**
	 * id
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/id}
	 */
	@jsonMember({ name: 'id' })
	id: string;

	/**
	 * objectwaarde
	 * @see {@link http://www.w3.org/1999/02/22-rdf-syntax-ns#object}
	 */
	@jsonMember({ name: 'objectwaarde' })
	objectwaarde: string;

	/**
	 * predicaat
	 * @see {@link http://www.w3.org/1999/02/22-rdf-syntax-ns#predicate}
	 */
	@jsonMember({ name: 'predicaat' })
	predicaat: string;

	/**
	 * datatype
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/datatype}
	 */
	@jsonMember({ name: 'datatype' })
	datatype?: string;

	/**
	 * taal
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/language}
	 */
	@jsonMember({ name: 'taal' })
	taal?: string;

	/**
	 * objectsoort
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/objectKind}
	 */
	@jsonMember({ name: 'objectsoort' })
	objectsoort: string;

	/**
	 * resultaat
	 * @see {@link https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/metadata-reference}
	 */
	resultaat: Resultaat;

}
