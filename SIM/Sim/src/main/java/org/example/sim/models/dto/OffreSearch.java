package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.TypeOffre;

import org.example.sim.models.Membre;



@Getter @Setter
public class OffreSearch {

	private Integer id;

	@JsonAlias("idtypeoffreTypeOffres")
	private TypeOffre idTypeOffre;
	
	@JsonAlias("idmembreMembres")
	private Membre idMembre;
	
	private String titreOffre;
	private String descriptions;
	private String conditions;
	private java.time.LocalDateTime dateCreation;
	private java.time.LocalDateTime dateCreationMin;
	private java.time.LocalDateTime dateCreationMax;

	private java.time.LocalDate dateFinValidite;
	private java.time.LocalDate dateFinValiditeMin;
	private java.time.LocalDate dateFinValiditeMax;

	
}
