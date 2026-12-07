<template>
  <div class="card bg-base-100">
    <div class="card-body">
      <form @submit.prevent="handleSubmit" class="grid grid-cols-1 w-7/12 gap-4 mx-auto">
      <!-- <form @submit.prevent="handleSubmit" class=""> -->
        <div class="grid grid-cols-1 gap-4">
          <!-- Idrendezvous rendez vous FK -->
          <GenesisSelectSearchCriteria
            v-if="idRendezVousSearchField?.multicriteriaSelect"
            label="Idrendezvous rendez vous"
            key="statutRendezVouIdRendezVous"
            :search-function="idRendezVousSearchField?.multicriteriaSelect.searchFunction"
            :filters="idRendezVousSearchField?.multicriteriaSelect.filters"
            :default-value="idRendezVousDefaultValue"
            :violation="violations ? violations['idRendezVous'] : undefined"
            @option-selected="(selectedValue) => (formModel.idRendezVous = String(selectedValue))"
          />
          
          <!-- Idstatut statut FK -->
          <GenesisSelectSearchCriteria
            v-if="idStatutSearchField?.multicriteriaSelect"
            label="Idstatut statut"
            key="statutRendezVouIdStatut"
            :search-function="idStatutSearchField?.multicriteriaSelect.searchFunction"
            :filters="idStatutSearchField?.multicriteriaSelect.filters"
            :default-value="idStatutDefaultValue"
            :violation="violations ? violations['idStatut'] : undefined"
            @option-selected="(selectedValue) => (formModel.idStatut = String(selectedValue))"
          />
          
          <!-- Date -->
          <GenesisInput
            label="Date"
            :violation="violations ? violations['date'] : undefined"
            placeholder="Enter Date"
            type="datetime-local"
            v-model="formModel.date"
            :value="formModel.date"
          />
          
          <!-- Remarque -->
          <GenesisInput
            label="Remarque"
            :violation="violations ? violations['remarque'] : undefined"
            placeholder="Enter Remarque"
            type="text"
            v-model="formModel.remarque"
            :value="formModel.remarque"
          />
          
        </div>
        
        <!-- Action buttons -->
        <div class="flex justify-end gap-3 mt-6">
          <GenesisButton type="submit" class="btn btn-primary text-primary-content" :label="submitLabel" />
          <GenesisButton @click="cancelForm" class="btn btn-outline btn-error" :label="$t('button.cancel')" />
        </div>
      </form>
    </div>
  </div>
  
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { StatutRendezVou, StatutRendezVouFormDTO } from '@/models/StatutRendezVouModel.ts'
import GenesisButton from '@/components/button/GenesisButton.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'


const props = defineProps<{
  statutRendezVou?: StatutRendezVou
  violations?: Record<string, string> | null
  submitLabel?: string
}>()

const emit = defineEmits<{
  (e: 'submit', payload: Partial<StatutRendezVouFormDTO>): void
  (e: 'cancel', payload: Partial<StatutRendezVouFormDTO>): void
}>()


const formModel = ref<Partial<StatutRendezVouFormDTO>>({ ...StatutRendezVouFormDTO.parse(props.statutRendezVou) })

const idRendezVousSearchField = StatutRendezVou.getSearchFieldByKey('idRendezVous')
const idRendezVousDefaultValue = props.statutRendezVou
? (props.statutRendezVou?.idRendezVous?.getKeyValue?.() ?? undefined)
: undefined
const idStatutSearchField = StatutRendezVou.getSearchFieldByKey('idStatut')
const idStatutDefaultValue = props.statutRendezVou
? (props.statutRendezVou?.idStatut?.getKeyValue?.() ?? undefined)
: undefined


async function handleSubmit() {
  const data: any = { ...formModel.value }
  const fileFieldNames = [
    
  ]
  Object.keys(data).forEach(key => {
    if (data[key] === ''
            || data[key] === undefined
            || (data[key] === null && !fileFieldNames.includes(key))) {
        delete data[key];
    }
  });
  
  emit('submit', data)
}

function cancelForm() {
  emit('cancel', formModel.value)
}

</script>
<style scoped></style>
