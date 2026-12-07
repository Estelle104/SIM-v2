package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.Membre;

import org.example.sim.models.Sujet;



@Getter @Setter
public class SujetsMembreSearch {

	private Integer id;

	@JsonAlias("idmembreMembres")
	private Membre idMembre;
	
	@JsonAlias("idsujetSujets")
	private Sujet idSujet;
	private String nom;
	private String prenom;
	private String telephone;
	private String email;
	private String whatsapp;
	private String adresse;
	
}
