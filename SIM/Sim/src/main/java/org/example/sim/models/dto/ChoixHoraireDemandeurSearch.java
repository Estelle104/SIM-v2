package org.example.sim.models.dto;

import com.fasterxml.jackson.annotation.JsonAlias;
import lombok.Getter;
import lombok.Setter;
import org.example.sim.models.RendezVou;



@Getter @Setter
public class ChoixHoraireDemandeurSearch {

	private Integer id;

	@JsonAlias("idrendezvousRendezVous")
	private RendezVou idRendezVous;
	
	private java.time.LocalDateTime dateChoix;
	private java.time.LocalDateTime dateChoixMin;
	private java.time.LocalDateTime dateChoixMax;

	
}
