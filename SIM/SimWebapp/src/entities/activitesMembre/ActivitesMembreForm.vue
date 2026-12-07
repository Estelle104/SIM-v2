<template>
  <div class="card bg-base-100">
    <div class="card-body">
      <form @submit.prevent="handleSubmit" class="grid grid-cols-1 w-7/12 gap-4 mx-auto">
      <!-- <form @submit.prevent="handleSubmit" class=""> -->
        <div class="grid grid-cols-1 gap-4">
          <!-- Idmembre membres FK -->
          <GenesisSelectSearchCriteria
            v-if="idMembreSearchField?.multicriteriaSelect"
            label="Idmembre membres"
            key="activitesMembreIdMembre"
            :search-function="idMembreSearchField?.multicriteriaSelect.searchFunction"
            :filters="idMembreSearchField?.multicriteriaSelect.filters"
            :default-value="idMembreDefaultValue"
            :violation="violations ? violations['idMembre'] : undefined"
            @option-selected="(selectedValue) => (formModel.idMembre = String(selectedValue))"
          />
          
          <!-- Idactivite activites FK -->
          <GenesisSelectSearchCriteria
            v-if="idActiviteSearchField?.multicriteriaSelect"
            label="Idactivite activites"
            key="activitesMembreIdActivite"
            :search-function="idActiviteSearchField?.multicriteriaSelect.searchFunction"
            :filters="idActiviteSearchField?.multicriteriaSelect.filters"
            :default-value="idActiviteDefaultValue"
            :violation="violations ? violations['idActivite'] : undefined"
            @option-selected="(selectedValue) => (formModel.idActivite = String(selectedValue))"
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
import { ActivitesMembre, ActivitesMembreFormDTO } from '@/models/ActivitesMembreModel.ts'
import GenesisButton from '@/components/button/GenesisButton.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'


const props = defineProps<{
  activitesMembre?: ActivitesMembre
  violations?: Record<string, string> | null
  submitLabel?: string
}>()

const emit = defineEmits<{
  (e: 'submit', payload: Partial<ActivitesMembreFormDTO>): void
  (e: 'cancel', payload: Partial<ActivitesMembreFormDTO>): void
}>()


const formModel = ref<Partial<ActivitesMembreFormDTO>>({ ...ActivitesMembreFormDTO.parse(props.activitesMembre) })

const idMembreSearchField = ActivitesMembre.getSearchFieldByKey('idMembre')
const idMembreDefaultValue = props.activitesMembre
? (props.activitesMembre?.idMembre?.getKeyValue?.() ?? undefined)
: undefined
const idActiviteSearchField = ActivitesMembre.getSearchFieldByKey('idActivite')
const idActiviteDefaultValue = props.activitesMembre
? (props.activitesMembre?.idActivite?.getKeyValue?.() ?? undefined)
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
