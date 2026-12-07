package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.Membre;

import org.example.sim.models.Activite;



@Getter @Setter
public class ActivitesMembreSearch {

	private Integer id;

	@JsonAlias("idmembreMembres")
	private Membre idMembre;
	
	@JsonAlias("idactiviteActivites")
	private Activite idActivite;
	
	
}
