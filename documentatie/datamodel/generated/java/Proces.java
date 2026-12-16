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
 * Proces
 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces">Proces</a>
 * Een (milieu)proces is een door de gebruiker in te vullen industrieel proces op een bepaalde locatie bestaande uit meerdere procedurestappen die het proces beschrijven. Een proces kan hiërarchisch opgebouwd zijn als een plan met substappen.
 **/
@Getter
@Setter
@Entity(name = "Proces")
@Builder(toBuilder = true)
@NoArgsConstructor
@AllArgsConstructor
@Table(name = "proces")
public class Proces implements IriReferentie {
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
	 * Een proces moet een datum hebben waarop het is ingegeven
	 */
	@Column(name = "aangemaakt_op", nullable = false)
	@JsonProperty("created")
	private OffsetDateTime aangemaaktOp;
	/**
	 * issued
	 * <a href="http://purl.org/dc/terms/issued">issued</a>
	 * Een proces kan een geldigheid start hebben
	 */
	@Column(name = "geldig_van", nullable = false)
	@JsonProperty("issued")
	private LocalDate geldigVan;
	/**
	 * valid
	 * <a href="http://purl.org/dc/terms/valid">valid</a>
	 * Een proces kan een geldigheid einde hebben
	 */
	@Column(name = "geldig_tot", nullable = true)
	@JsonProperty("valid")
	private LocalDate geldigTot;
	/**
	 * modified
	 * <a href="http://purl.org/dc/terms/modified">modified</a>
	 * Een proces moet een modificatie datum hebben
	 */
	@Column(name = "aangepast_op", nullable = false)
	@JsonProperty("modified")
	private OffsetDateTime aangepastOp;
	/**
	 * type
	 * <a href="http://purl.org/dc/terms/type">type</a>
	 * Een proces kan zijn afgeleid van een (generieke) procedure (optioneel). Max 1 omdat een proces slechts van 1 procedure afgeleid kan zijn en deze procedure een verzameling van andere procedures zou moeten zijn.
	 */
	@JsonProperty("type")
	private Procedure type;
	/**
	 * hasInputVar
	 * <a href="http://purl.org/net/p-plan#hasInputVar">hasInputVar</a>
	 * Een proces mag minstens één inputvariabele hebben (stof)
	 */
	@ManyToMany
	@JoinTable(
		name = "proces_procesvariabele",
		joinColumns = @JoinColumn(name = "proces_id", referencedColumnName = "id"),
		inverseJoinColumns = @JoinColumn(name = "procesvariabele_id", referencedColumnName = "uuid")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("hasInputVar")
	private List<Procesvariabele> heeftInvoer;
	/**
	 * hasOutputVar
	 * <a href="http://purl.org/net/p-plan#hasOutputVar">hasOutputVar</a>
	 * Een proces mag minstens één outputvariabele hebben (stof)
	 */
	@ManyToMany
	@JoinTable(
		name = "proces_procesvariabele",
		joinColumns = @JoinColumn(name = "proces_id", referencedColumnName = "id"),
		inverseJoinColumns = @JoinColumn(name = "procesvariabele_id", referencedColumnName = "uuid")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("hasOutputVar")
	private List<Procesvariabele> heeftUitvoer;
	/**
	 * hasStep
	 * <a href="http://purl.org/net/p-plan#hasStep">hasStep</a>
	 */
	@ManyToMany
	@JoinTable(
		name = "proces_proces_has_step",
		joinColumns = @JoinColumn(name = "proces_id", referencedColumnName = "id"),
		inverseJoinColumns = @JoinColumn(name = "has_step_proces_id", referencedColumnName = "id")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("hasStep")
	private List<Proces> hasStep;
	/**
	 * isPrecededBy
	 * <a href="http://purl.org/net/p-plan#isPrecededBy">isPrecededBy</a>
	 * Een proces mag een of meer andere processen als voorgaande stap hebben.
	 */
	@ManyToMany
	@JoinTable(
		name = "proces_proces_volgt_op",
		joinColumns = @JoinColumn(name = "proces_id", referencedColumnName = "id"),
		inverseJoinColumns = @JoinColumn(name = "volgt_op_proces_id", referencedColumnName = "id")
	)
	@JsonSerialize(contentUsing = IriReferentieSerializer.class)
	@JsonProperty("isPrecededBy")
	private List<Proces> volgtOp;
	/**
	 * isStepOfPlan
	 * <a href="http://purl.org/net/p-plan#isStepOfPlan">isStepOfPlan</a>
	 * Een proces kan deel uitmaken van een ander proces
	 */
	@ManyToOne
	@JoinColumn(name = "onderdeel_van", referencedColumnName = "id", nullable = true)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("isStepOfPlan")
	private Proces onderdeelVan;
	/**
	 * comment
	 * <a href="http://www.w3.org/2000/01/rdf-schema#comment">comment</a>
	 * Een proces kan een beschrijving hebben
	 */
	@Column(name = "beschrijving", nullable = true)
	@JsonProperty("comment")
	private String beschrijving;
	/**
	 * label
	 * <a href="http://www.w3.org/2000/01/rdf-schema#label">label</a>
	 * Een proces moet een benaming hebben
	 */
	@Column(name = "benaming", nullable = true)
	@JsonProperty("label")
	private String benaming;
	/**
	 * identifier
	 * <a href="http://www.w3.org/ns/adms#identifier">identifier</a>
	 * Een proces kan externe identificaties hebben (optioneel)
	 */
	@ManyToMany
	@JoinTable(
		name = "proces_externe_identificator",
		joinColumns = @JoinColumn(name = "proces_id", referencedColumnName = "id"),
		inverseJoinColumns = @JoinColumn(name = "externe_identificator_id", referencedColumnName = "uuid")
	)
	@JsonProperty("identifier")
	private List<ExterneIdentificator> identifier;
	/**
	 * implementedBy
	 * <a href="http://www.w3.org/ns/ssn/implementedBy">implementedBy</a>
	 * Een proces kan het gebruik van een systeem of van een uitrol (exploitatie) representeren
	 */
	@ManyToOne
	@JoinColumn(name = "systeem", referencedColumnName = "id", nullable = true)
	@JsonSerialize(using = IriReferentieSerializer.class)
	@JsonProperty("implementedBy")
	private ISysteem systeem;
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
	/**
	 * inGebruikTot
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#inGebruikTot">inGebruikTot</a>
	 * De optionele datum waarop het gebruik voor dit proces is gestopt, niet de buitengebruikstellingsdatum van het implementerende systeem.
	 */
	@Column(name = "in_gebruik_tot", nullable = true)
	@JsonProperty("inGebruikTot")
	private LocalDate inGebruikTot;
	/**
	 * inGebruikVanaf
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#inGebruikVanaf">inGebruikVanaf</a>
	 * De optionele datum waarop het gebruik voor dit proces is gestart, niet de ingebruiknamedatum van het implementerende systeem.
	 */
	@Column(name = "in_gebruik_vanaf", nullable = true)
	@JsonProperty("inGebruikVanaf")
	private LocalDate inGebruikVanaf;
	/**
	 * rubriek
	 * <a href="https://data.riepr.omgeving.vlaanderen.be/ns/riepr#rubriek">rubriek</a>
	 * De rubriek die van toepassing is op een proces of installatie.
	 */
	@Column(name = "rubriek", nullable = true)
	@JsonProperty("rubriek")
	private List<String> rubriek;

	@jakarta.persistence.Transient
	@JsonProperty(value = "@type", access = JsonProperty.Access.READ_ONLY)
	public String getRdfType() {
		return "https://data.riepr.omgeving.vlaanderen.be/ns/riepr#Proces";
	}
}
