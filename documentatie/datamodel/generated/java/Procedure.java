package be.vlaanderen.omgeving.mjv.model.structuur;

import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonValue;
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
 * Procedure
 * <a href="http://www.w3.org/ns/sosa/Procedure">Procedure</a>
 **/
public enum Procedure {
	EMISSIE("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/emissie"),
	HOOFDACTIVITEIT("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/hoofdactiviteit"),
	MEET("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/meting"),
	NEVENACTIVITEIT("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/nevenactiviteit"),
	ONTTREKKING("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/onttrekking"),
	TRANSPORT("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/transport"),
	UITWISSEL("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/uitwissel"),
	VERWERKING("https://data.omgeving.vlaanderen.be/id/concept/riepr/proceduretype/verwerking");

	private final String uri;

	Procedure(String uri) {
		this.uri = uri;
	}

	@JsonValue
	public String getUri() {
		return uri;
	}

	@JsonCreator
	public static Procedure fromUri(String uri) {
		for (Procedure value : values()) {
			if (value.uri.equals(uri)) {
				return value;
			}
		}
		throw new IllegalArgumentException("Unknown Procedure URI: " + uri);
	}
}
