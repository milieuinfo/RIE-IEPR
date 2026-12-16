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
 * Adres
 * <a href="http://www.w3.org/ns/locn#Address">Address</a>
 **/
@Getter
@Setter
@Entity(name = "Adres")
@Builder(toBuilder = true)
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "adres")
public class Adres implements IriReferentie {
	/**
	 * uuid
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId">uuid</a>
	 * UUID
	 */
	@Id
	@Column(name = "uuid", nullable = false)
	@JsonProperty("uuid")
	private String uuid;
	/**
	 * uri
	 * <a href="http://example.org/vocab/uri">uri</a>
	 * URI
	 */
	@Column(name = "uri", nullable = false)
	@JsonProperty("uri")
	private String uri;
	/**
	 * fullAddress
	 * <a href="http://www.w3.org/ns/locn#fullAddress">fullAddress</a>
	 * Een adres kan een volledig adres hebben als vrije tekst
	 */
	@Column(name = "full_address", nullable = true)
	@JsonProperty("fullAddress")
	private String fullAddress;
	/**
	 * locatorDesignator
	 * <a href="http://www.w3.org/ns/locn#locatorDesignator">locatorDesignator</a>
	 * Een adres kan een huisnummer of locatieaanduiding hebben
	 */
	@Column(name = "locator_designator", nullable = true)
	@JsonProperty("locatorDesignator")
	private String locatorDesignator;

	@jakarta.persistence.Transient
	@JsonProperty(value = "@type", access = JsonProperty.Access.READ_ONLY)
	public String getRdfType() {
		return "http://www.w3.org/ns/locn#Address";
	}
}
