package org.example.sim.models;

import com.fasterxml.jackson.annotation.JsonAlias;
import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.Getter;
import lombok.Setter;

@Setter
@Getter
@Entity
@Table(name="cibles_offres")
public class CiblesOffre  {
	@Id
	@GeneratedValue(strategy=GenerationType.IDENTITY)
	@Column(name="id", unique = true, nullable = false)
	private Integer id;
	@ManyToOne
	@JoinColumn(name="id_offre")
	@NotNull(message = "IdOffre cannot be null")
	@JsonAlias("idoffreOffres")
	private Offre idOffre;
	@ManyToOne
	@JoinColumn(name="id_membre")
	@NotNull(message = "IdMembre cannot be null")
	@JsonAlias("idmembreMembres")
	private Membre idMembre;
	@Column(name="date_envoi", unique = false, nullable = false)
	@NotNull(message = "DateEnvoi cannot be null")
	private java.time.LocalDateTime dateEnvoi;
	

}
