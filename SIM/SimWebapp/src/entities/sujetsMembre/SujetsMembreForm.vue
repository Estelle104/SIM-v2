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
            key="sujetsMembreIdMembre"
            :search-function="idMembreSearchField?.multicriteriaSelect.searchFunction"
            :filters="idMembreSearchField?.multicriteriaSelect.filters"
            :default-value="idMembreDefaultValue"
            :violation="violations ? violations['idMembre'] : undefined"
            @option-selected="(selectedValue) => (formModel.idMembre = String(selectedValue))"
          />
          
          <!-- Idsujet sujets FK -->
          <GenesisSelectSearchCriteria
            v-if="idSujetSearchField?.multicriteriaSelect"
            label="Idsujet sujets"
            key="sujetsMembreIdSujet"
            :search-function="idSujetSearchField?.multicriteriaSelect.searchFunction"
            :filters="idSujetSearchField?.multicriteriaSelect.filters"
            :default-value="idSujetDefaultValue"
            :violation="violations ? violations['idSujet'] : undefined"
            @option-selected="(selectedValue) => (formModel.idSujet = String(selectedValue))"
          />

          <GenesisInput
            label="Nom"
            :violation="violations ? violations['nom'] : undefined"
            placeholder="Enter Nom"
            type="text"
            v-model="formModel.nom"
            :value="formModel.nom"
          />
          <GenesisInput
            label="Prenom"
            :violation="violations ? violations['prenom'] : undefined"
            placeholder="Enter Prenom"
            type="text"
            v-model="formModel.prenom"
            :value="formModel.prenom"
          />
          <GenesisInput
            label="Telephone"
            :violation="violations ? violations['telephone'] : undefined"
            placeholder="Enter Telephone"
            type="text"
            v-model="formModel.telephone"
            :value="formModel.telephone"
          />
          <GenesisInput
            label="Email"
            :violation="violations ? violations['email'] : undefined"
            placeholder="Enter Email"
            type="text"
            v-model="formModel.email"
            :value="formModel.email"
          />
          <GenesisInput
            label="Whatsapp"
            :violation="violations ? violations['whatsapp'] : undefined"
            placeholder="Enter Whatsapp"
            type="text"
            v-model="formModel.whatsapp"
            :value="formModel.whatsapp"
          />
          <GenesisInput
            label="Adresse"
            :violation="violations ? violations['adresse'] : undefined"
            placeholder="Enter Adresse"
            type="text"
            v-model="formModel.adresse"
            :value="formModel.adresse"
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
import { SujetsMembre, SujetsMembreFormDTO } from '@/models/SujetsMembreModel.ts'
import GenesisButton from '@/components/button/GenesisButton.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'


const props = defineProps<{
  sujetsMembre?: SujetsMembre
  violations?: Record<string, string> | null
  submitLabel?: string
}>()

const emit = defineEmits<{
  (e: 'submit', payload: Partial<SujetsMembreFormDTO>): void
  (e: 'cancel', payload: Partial<SujetsMembreFormDTO>): void
}>()


const formModel = ref<Partial<SujetsMembreFormDTO>>({ ...SujetsMembreFormDTO.parse(props.sujetsMembre) })

const idMembreSearchField = SujetsMembre.getSearchFieldByKey('idMembre')
const idMembreDefaultValue = props.sujetsMembre
? (props.sujetsMembre?.idMembre?.getKeyValue?.() ?? undefined)
: undefined
const idSujetSearchField = SujetsMembre.getSearchFieldByKey('idSujet')
const idSujetDefaultValue = props.sujetsMembre
? (props.sujetsMembre?.idSujet?.getKeyValue?.() ?? undefined)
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
