package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.Offre;

import org.example.sim.models.Membre;



@Getter @Setter
public class CiblesOffreSearch {

	private Integer id;

	@JsonAlias("idoffreOffres")
	private Offre idOffre;
	
	@JsonAlias("idmembreMembres")
	private Membre idMembre;
	
	private java.time.LocalDateTime dateEnvoi;
	private java.time.LocalDateTime dateEnvoiMin;
	private java.time.LocalDateTime dateEnvoiMax;

	
}
