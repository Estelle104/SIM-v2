<template>
  <div class="card bg-base-100">
    <div class="card-body">
      <form @submit.prevent="handleSubmit" class="grid grid-cols-1 w-7/12 gap-4 mx-auto">
      <!-- <form @submit.prevent="handleSubmit" class=""> -->
        <div class="grid grid-cols-1 gap-4">
          <!-- Iddemandeur membres FK -->
          <GenesisSelectSearchCriteria
            v-if="idDemandeurSearchField?.multicriteriaSelect"
            label="Iddemandeur membres"
            key="rendezVouIdDemandeur"
            :search-function="idDemandeurSearchField?.multicriteriaSelect.searchFunction"
            :filters="idDemandeurSearchField?.multicriteriaSelect.filters"
            :default-value="idDemandeurDefaultValue"
            :violation="violations ? violations['idDemandeur'] : undefined"
            @option-selected="(selectedValue) => (formModel.idDemandeur = String(selectedValue))"
          />
          
          <!-- Idreceveur sujets membres FK -->
          <GenesisSelectSearchCriteria
            v-if="idReceveurSearchField?.multicriteriaSelect"
            label="Idreceveur sujets membres"
            key="rendezVouIdReceveur"
            :search-function="idReceveurSearchField?.multicriteriaSelect.searchFunction"
            :filters="idReceveurSearchField?.multicriteriaSelect.filters"
            :default-value="idReceveurDefaultValue"
            :violation="violations ? violations['idReceveur'] : undefined"
            @option-selected="(selectedValue) => (formModel.idReceveur = String(selectedValue))"
          />
          
          <!-- Contexte -->
          <GenesisInput
            label="Contexte"
            :violation="violations ? violations['contexte'] : undefined"
            placeholder="Enter Contexte"
            type="text"
            v-model="formModel.contexte"
            :value="formModel.contexte"
          />
          
          <!-- Date rdv -->
          <GenesisInput
            label="Date rdv"
            :violation="violations ? violations['dateRdv'] : undefined"
            placeholder="Enter Date rdv"
            type="datetime-local"
            v-model="formModel.dateRdv"
            :value="formModel.dateRdv"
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
import { RendezVou, RendezVouFormDTO } from '@/models/RendezVouModel.ts'
import GenesisButton from '@/components/button/GenesisButton.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'


const props = defineProps<{
  rendezVou?: RendezVou
  violations?: Record<string, string> | null
  submitLabel?: string
}>()

const emit = defineEmits<{
  (e: 'submit', payload: Partial<RendezVouFormDTO>): void
  (e: 'cancel', payload: Partial<RendezVouFormDTO>): void
}>()


const formModel = ref<Partial<RendezVouFormDTO>>({ ...RendezVouFormDTO.parse(props.rendezVou) })

const idDemandeurSearchField = RendezVou.getSearchFieldByKey('idDemandeur')
const idDemandeurDefaultValue = props.rendezVou
? (props.rendezVou?.idDemandeur?.getKeyValue?.() ?? undefined)
: undefined
const idReceveurSearchField = RendezVou.getSearchFieldByKey('idReceveur')
const idReceveurDefaultValue = props.rendezVou
? (props.rendezVou?.idReceveur?.getKeyValue?.() ?? undefined)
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
