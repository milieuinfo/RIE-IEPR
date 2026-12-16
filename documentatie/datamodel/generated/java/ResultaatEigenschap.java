package be.vlaanderen.omgeving.mjv.model.structuur;

import com.fasterxml.jackson.annotation.JsonProperty;
import com.fasterxml.jackson.annotation.JsonIgnore;
import com.fasterxml.jackson.annotation.JsonSetter;
import com.fasterxml.jackson.databind.annotation.JsonSerialize;
import lombok.Getter;
import lombok.Setter;
import lombok.Builder;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;
import lombok.EqualsAndHashCode;
import jakarta.persistence.Table;
import jakarta.persistence.Entity;
import jakarta.persistence.Column;
import jakarta.persistence.Id;
import jakarta.persistence.IdClass;
import jakarta.persistence.EmbeddedId;
import jakarta.persistence.Embeddable;
import jakarta.persistence.OneToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.JoinTable;
import jakarta.persistence.JoinColumns;
import java.io.Serializable;
import java.util.List;

/**
 * ResultaatEigenschap
 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap">Eigenschap</a>
 **/
@Getter
@Setter
@Entity(name = "ResultaatEigenschap")
@Builder(toBuilder = true)
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "resultaat_eigenschap")
public class ResultaatEigenschap {
	/**
	 * id
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/id">id</a>
	 */
	@Id
	@Column(name = "id", nullable = false)
	@JsonProperty("id")
	private String id;
	/**
	 * objectwaarde
	 * <a href="http://www.w3.org/1999/02/22-rdf-syntax-ns#object">objectwaarde</a>
	 */
	@Column(name = "objectwaarde", nullable = false)
	@JsonProperty("objectwaarde")
	private String objectwaarde;
	/**
	 * predicaat
	 * <a href="http://www.w3.org/1999/02/22-rdf-syntax-ns#predicate">predicaat</a>
	 */
	@Column(name = "predicaat", nullable = false)
	@JsonProperty("predicaat")
	private String predicaat;
	/**
	 * datatype
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/datatype">datatype</a>
	 */
	@Column(name = "datatype", nullable = true)
	@JsonProperty("datatype")
	private String datatype;
	/**
	 * taal
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/language">taal</a>
	 */
	@Column(name = "taal", nullable = true)
	@JsonProperty("taal")
	private String taal;
	/**
	 * objectsoort
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap/objectKind">objectsoort</a>
	 */
	@Column(name = "objectsoort", nullable = false)
	@JsonProperty("objectsoort")
	private String objectsoort;
	/**
	 * resultaat
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/metadata-reference">resultaat</a>
	 */
	@ManyToOne
	@JoinColumn(name = "resultaat", referencedColumnName = "id", nullable = false)
	@JsonIgnore
	private Resultaat resultaat;

	@jakarta.persistence.Transient
	@JsonProperty(value = "@type", access = JsonProperty.Access.READ_ONLY)
	public String getRdfType() {
		return "https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Resultaat/Eigenschap";
	}
}
