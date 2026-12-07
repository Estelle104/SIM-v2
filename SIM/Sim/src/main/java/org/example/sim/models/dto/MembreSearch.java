package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.Secteur;



@Getter @Setter
public class MembreSearch {

	private Integer id;

	@JsonAlias("idsecteurSecteurs")
	private Secteur idSecteur;
	
	private String intitule;
	private String logo;
	private String telephone;
	private String email;
	private String whatsapp;
	private String adresse;
	
}
