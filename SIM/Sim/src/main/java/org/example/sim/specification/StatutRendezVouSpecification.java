package org.example.sim.specification;

import org.example.sim.models.StatutRendezVou;
import org.example.sim.models.dto.StatutRendezVouSearch;
import org.example.sim.utils.WebUtils;
import org.springframework.data.jpa.domain.Specification;
import jakarta.persistence.criteria.Predicate;

import java.util.ArrayList;
import java.util.List;

public class StatutRendezVouSpecification {

    public static Specification<StatutRendezVou> filter(StatutRendezVouSearch object) {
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
            
            System.out.println("🔍 TEMPLATE DEBUG: name=idRendezVous | columnType=[integer] | isText=false | isNumeric=true");

            
            if(object.getIdRendezVous()!=null){
                predicates.add(
                    criteriaBuilder.equal(
                        root.get("idRendezVous"), object.getIdRendezVous()
                    )
                );
            }
            
            System.out.println("🔍 TEMPLATE DEBUG: name=idStatut | columnType=[integer] | isText=false | isNumeric=true");

            
            if(object.getIdStatut()!=null){
                predicates.add(
                    criteriaBuilder.equal(
                        root.get("idStatut"), object.getIdStatut()
                    )
                );
            }
            
            System.out.println("🔍 TEMPLATE DEBUG: name=date | columnType=[timestamp] | isText=false | isNumeric=false");

            
            if(object.getDate()!=null){
                predicates.add(
                    criteriaBuilder.equal(
                        root.get("date"), object.getDate()
                    )
                );
            }
            WebUtils.addInterval(criteriaBuilder, root.get("date"), object.getDateMin(), object.getDateMax(), predicates);
            
            System.out.println("🔍 TEMPLATE DEBUG: name=remarque | columnType=[text] | isText=true | isNumeric=false");

            
            WebUtils.addLikeIfPresent(criteriaBuilder, root.get("remarque"), object.getRemarque(), predicates);
            
            
            return criteriaBuilder.and(predicates.toArray(new Predicate[predicates.size()]));
        };
    }
}
