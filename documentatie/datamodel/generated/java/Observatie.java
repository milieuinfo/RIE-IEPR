package be.vlaanderen.omgeving.mjv.model.structuur;

import java.time.LocalDate;
import java.time.OffsetDateTime;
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
 * Observatie
 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Observatie">Observatie</a>
 * Een observatie is een waarneming of meting uitgevoerd op een emissie of onttrekking.
 **/
@Getter
@Setter
@Entity(name = "Observatie")
@Builder(toBuilder = true)
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "observatie")
public class Observatie implements IriReferentie {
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
	 * created
	 * <a href="http://purl.org/dc/terms/created">created</a>
	 * Een observatie moet een creatie datum hebben
	 */
	@Column(name = "aangemaakt_op", nullable = false)
	@JsonProperty("created")
	private OffsetDateTime aangemaaktOp;
	/**
	 * issued
	 * <a href="http://purl.org/dc/terms/issued">issued</a>
	 */
	@Column(name = "geldig_van", nullable = false)
	@JsonProperty("issued")
	private String geldigVan;
	/**
	 * wasAssociatedWith
	 * <a href="http://www.w3.org/ns/prov#wasAssociatedWith">wasAssociatedWith</a>
	 * Een observatie kan één of meer uitvoerders hebben.
	 */
	@ManyToMany
	@JoinTable(
		name = "observatie_uitvoerder",
		joinColumns = @JoinColumn(name = "observatie_id", referencedColumnName = "id"),
		inverseJoinColumns = @JoinColumn(name = "uitvoerder_id", referencedColumnName = "uuid")
	)
	@JsonProperty("wasAssociatedWith")
	private List<Uitvoerder> verantwoordelijke;
	/**
	 * hasFeatureOfInterest
	 * <a href="http://www.w3.org/ns/sosa/hasFeatureOfInterest">hasFeatureOfInterest</a>
	 * Een observatie is gekoppeld aan een Emissie of Onttrekking
	 */
	@ManyToOne
	@JoinColumn(name = "betrekking_tot", referencedColumnName = "uuid", nullable = false)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("hasFeatureOfInterest")
	private IGebeurtenis betrekkingTot;
	/**
	 * hasResult
	 * <a href="http://www.w3.org/ns/sosa/hasResult">hasResult</a>
	 * Een observatie heeft één resultaat.
	 */
	@ManyToOne
	@JoinColumn(name = "heeft_resultaat", referencedColumnName = "id", nullable = false)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("hasResult")
	private Resultaat heeftResultaat;
	/**
	 * isMemberOf
	 * <a href="http://www.w3.org/ns/sosa/isMemberOf">isMemberOf</a>
	 * Een observatie kan deel uitmaken van een observatieverzameling
	 */
	@ManyToOne
	@JoinColumn(name = "is_lid_van", referencedColumnName = "id", nullable = true)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("isMemberOf")
	private ObservatieVerzameling isLidVan;
	/**
	 * madeBySensor
	 * <a href="http://www.w3.org/ns/sosa/madeBySensor">madeBySensor</a>
	 * Een observatie kan zijn gemaakt door een meetpunt of ander systeem (sosa:madeBySensor)
	 */
	@ManyToOne
	@JoinColumn(name = "waargenomen_met", referencedColumnName = "uuid", nullable = true)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("madeBySensor")
	private ISysteem waargenomenMet;
	/**
	 * observedProperty
	 * <a href="http://www.w3.org/ns/sosa/observedProperty">observedProperty</a>
	 * Een observatie moet precies één geobserveerde eigenschap hebben
	 */
	@Column(name = "eigenschap", nullable = false)
	@JsonProperty("observedProperty")
	private String eigenschap;
	/**
	 * phenomenonTime
	 * <a href="http://www.w3.org/ns/sosa/phenomenonTime">phenomenonTime</a>
	 * Een observatie kan een verschijnsel tijdsinterval hebben
	 */
	@Column(name = "verschijnseltijd", nullable = true)
	@JsonProperty("phenomenonTime")
	private String verschijnseltijd;
	/**
	 * resultTime
	 * <a href="http://www.w3.org/ns/sosa/resultTime">resultTime</a>
	 * Een observatie kan een resultaat tijdstip hebben
	 */
	@Column(name = "resultaattijd", nullable = true)
	@JsonProperty("resultTime")
	private LocalDate resultaattijd;
	/**
	 * usedProcedure
	 * <a href="http://www.w3.org/ns/sosa/usedProcedure">usedProcedure</a>
	 * Een observatie kan een gebruikte bepalingsmethode hebben
	 */
	@Column(name = "gebruikte_procedure", nullable = true)
	@JsonProperty("usedProcedure")
	private String gebruikteProcedure;
	/**
	 * aangifte
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#aangifte">aangifte</a>
	 * De aangifte die gerelateerd is aan een exploitatielocatie of observatie.
	 */
	@ManyToOne
	@JoinColumn(name = "aangifte", referencedColumnName = "id", nullable = true)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("aangifte")
	private Aangifte aangifte;

	@jakarta.persistence.Transient
	@JsonProperty(value = "@type", access = JsonProperty.Access.READ_ONLY)
	public String getRdfType() {
		return "https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Observatie";
	}
}
