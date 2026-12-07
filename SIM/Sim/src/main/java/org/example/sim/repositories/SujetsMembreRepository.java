package org.example.sim.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.example.sim.models.SujetsMembre;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;

import java.util.List;
import org.example.sim.models.Membre;
import org.example.sim.models.Sujet;



public interface SujetsMembreRepository extends JpaRepository<SujetsMembre, Integer>, JpaSpecificationExecutor<SujetsMembre> {

List<SujetsMembre> findByIdMembre(Membre idMembre);
List<SujetsMembre> findByIdSujet(Sujet idSujet);
SujetsMembre findFirstByIdMembreAndIdSujet(Membre idMembre, Sujet idSujet);

}
