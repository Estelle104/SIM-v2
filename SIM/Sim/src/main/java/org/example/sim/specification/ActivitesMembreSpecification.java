package org.example.sim.specification;

import org.example.sim.models.ActivitesMembre;
import org.example.sim.models.dto.ActivitesMembreSearch;
import org.example.sim.utils.WebUtils;
import org.springframework.data.jpa.domain.Specification;
import jakarta.persistence.criteria.Predicate;

import java.util.ArrayList;
import java.util.List;

public class ActivitesMembreSpecification {

    public static Specification<ActivitesMembre> filter(ActivitesMembreSearch object) {
        return (root, query, criteriaBuilder) -> {
            List<Predicate> predicates = new ArrayList<>();
            System.out.println("🔍 TEMPLATE DEBUG: name=id | columnType=[serial] | isText=false | isNumeric=true");

            
            if(object.getId()!=null){
                predicates.add(
                    criteriaBuilder.equal(
                        root.get("id"), object.getId()
                    )
                );
            }
            
            System.out.println("🔍 TEMPLATE DEBUG: name=idMembre | columnType=[integer] | isText=false | isNumeric=true");

            
            if(object.getIdMembre()!=null){
                predicates.add(
                    criteriaBuilder.equal(
                        root.get("idMembre"), object.getIdMembre()
                    )
                );
            }
            
            System.out.println("🔍 TEMPLATE DEBUG: name=idActivite | columnType=[integer] | isText=false | isNumeric=true");

            
            if(object.getIdActivite()!=null){
                predicates.add(
                    criteriaBuilder.equal(
                        root.get("idActivite"), object.getIdActivite()
                    )
                );
            }
            
            
            return criteriaBuilder.and(predicates.toArray(new Predicate[predicates.size()]));
        };
    }
}
