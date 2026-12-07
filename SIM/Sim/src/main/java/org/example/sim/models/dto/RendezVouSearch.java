package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.Membre;

import org.example.sim.models.SujetsMembre;



@Getter @Setter
public class RendezVouSearch {

	private Integer id;

	@JsonAlias("iddemandeurMembres")
	private Membre idDemandeur;
	
	@JsonAlias("idreceveurSujetsMembres")
	private SujetsMembre idReceveur;
	
	private String contexte;
	private java.time.LocalDateTime dateRdv;
	private java.time.LocalDateTime dateRdvMin;
	private java.time.LocalDateTime dateRdvMax;

	
}
