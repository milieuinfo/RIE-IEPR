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
 * Onttrekking
 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking">Onttrekking</a>
 * Een onttrekking is een specifiek onttrekkingsevent dat betrekking heeft op het winnen of bemonsteren van grondstoffen aan onttrekkingspunten over of op een bepaalde periode of momentopname.
 **/
@Getter
@Setter
@Entity(name = "Onttrekking")
@Builder(toBuilder = true)
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "onttrekking")
public class Onttrekking implements IGebeurtenis, IriReferentie {
	/**
	 * id
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#id">id</a>
	 */
	@Id
	@Column(name = "id", nullable = false)
	@JsonProperty("id")
	private String id;
	/**
	 * uuid
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#localId">uuid</a>
	 * UUID
	 */
	@Column(name = "gebeurtenis_uuid", nullable = false)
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
	 * created
	 * <a href="http://purl.org/dc/terms/created">created</a>
	 */
	@Column(name = "aangemaakt_op", nullable = false)
	@JsonProperty("created")
	private String aangemaaktOp;
	/**
	 * issued
	 * <a href="http://purl.org/dc/terms/issued">issued</a>
	 */
	@Column(name = "geldig_van", nullable = false)
	@JsonProperty("issued")
	private String geldigVan;
	/**
	 * wasDerivedFrom
	 * <a href="http://www.w3.org/ns/prov#wasDerivedFrom">wasDerivedFrom</a>
	 * Een onttrekking moet gekoppeld zijn aan een proces
	 */
	@ManyToMany
	@JoinTable(
		name = "onttrekking_proces",
		joinColumns = @JoinColumn(name = "onttrekking_id", referencedColumnName = "gebeurtenis_uuid"),
		inverseJoinColumns = @JoinColumn(name = "proces_id", referencedColumnName = "id")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("wasDerivedFrom")
	private List<Proces> wasDerivedFrom;
	/**
	 * isFeatureOfInterestOf
	 * <a href="http://www.w3.org/ns/sosa/isFeatureOfInterestOf">isFeatureOfInterestOf</a>
	 */
	@ManyToMany
	@JoinTable(
		name = "onttrekking_observatie",
		joinColumns = @JoinColumn(name = "onttrekking_id", referencedColumnName = "gebeurtenis_uuid"),
		inverseJoinColumns = @JoinColumn(name = "observatie_id", referencedColumnName = "id")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("isFeatureOfInterestOf_observatie")
	private List<Observatie> wordtGeobserveerdInObservatie;
	@ManyToMany
	@JoinTable(
		name = "onttrekking_observatie_verzameling",
		joinColumns = @JoinColumn(name = "onttrekking_id", referencedColumnName = "gebeurtenis_uuid"),
		inverseJoinColumns = @JoinColumn(name = "observatie_verzameling_id", referencedColumnName = "id")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("isFeatureOfInterestOf_observatie_verzameling")
	private List<ObservatieVerzameling> wordtGeobserveerdInObservatieVerzameling;
	/**
	 * productiejaar
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#productiejaar">productiejaar</a>
	 * Het jaar waarop een gerapporteerde emissie, onttrekking of verbruik betrekking heeft.
	 */
	@Column(name = "productiejaar", nullable = false)
	@JsonProperty("productiejaar")
	private String productiejaar;

	@jakarta.persistence.Transient
	@JsonProperty(value = "@type", access = JsonProperty.Access.READ_ONLY)
	public String getRdfType() {
		return "https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Onttrekking";
	}
}
