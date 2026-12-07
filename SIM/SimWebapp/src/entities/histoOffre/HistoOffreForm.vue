<template>
  <div class="card bg-base-100">
    <div class="card-body">
      <form @submit.prevent="handleSubmit" class="grid grid-cols-1 w-7/12 gap-4 mx-auto">
      <!-- <form @submit.prevent="handleSubmit" class=""> -->
        <div class="grid grid-cols-1 gap-4">
          <!-- Idoffre offres FK -->
          <GenesisSelectSearchCriteria
            v-if="idOffreSearchField?.multicriteriaSelect"
            label="Idoffre offres"
            key="histoOffreIdOffre"
            :search-function="idOffreSearchField?.multicriteriaSelect.searchFunction"
            :filters="idOffreSearchField?.multicriteriaSelect.filters"
            :default-value="idOffreDefaultValue"
            :violation="violations ? violations['idOffre'] : undefined"
            @option-selected="(selectedValue) => (formModel.idOffre = String(selectedValue))"
          />
          
          <!-- Idstatutoffre statut offres FK -->
          <GenesisSelectSearchCriteria
            v-if="idStatutOffreSearchField?.multicriteriaSelect"
            label="Idstatutoffre statut offres"
            key="histoOffreIdStatutOffre"
            :search-function="idStatutOffreSearchField?.multicriteriaSelect.searchFunction"
            :filters="idStatutOffreSearchField?.multicriteriaSelect.filters"
            :default-value="idStatutOffreDefaultValue"
            :violation="violations ? violations['idStatutOffre'] : undefined"
            @option-selected="(selectedValue) => (formModel.idStatutOffre = String(selectedValue))"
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
import { HistoOffre, HistoOffreFormDTO } from '@/models/HistoOffreModel.ts'
import GenesisButton from '@/components/button/GenesisButton.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'


const props = defineProps<{
  histoOffre?: HistoOffre
  violations?: Record<string, string> | null
  submitLabel?: string
}>()

const emit = defineEmits<{
  (e: 'submit', payload: Partial<HistoOffreFormDTO>): void
  (e: 'cancel', payload: Partial<HistoOffreFormDTO>): void
}>()


const formModel = ref<Partial<HistoOffreFormDTO>>({ ...HistoOffreFormDTO.parse(props.histoOffre) })

const idOffreSearchField = HistoOffre.getSearchFieldByKey('idOffre')
const idOffreDefaultValue = props.histoOffre
? (props.histoOffre?.idOffre?.getKeyValue?.() ?? undefined)
: undefined
const idStatutOffreSearchField = HistoOffre.getSearchFieldByKey('idStatutOffre')
const idStatutOffreDefaultValue = props.histoOffre
? (props.histoOffre?.idStatutOffre?.getKeyValue?.() ?? undefined)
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
