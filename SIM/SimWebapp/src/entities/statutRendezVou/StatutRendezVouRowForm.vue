<script setup lang="ts">
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import { ref, onMounted } from 'vue'
import { StatutRendezVou, StatutRendezVouFormDTO } from '@/models/StatutRendezVouModel'
import TrashIcon from '@/components/icons/TrashIcon.vue'


const props = defineProps<{
  internalId: number
  statutRendezVou: StatutRendezVou
  violations?: Record<string, string> | null
}>()

const emit = defineEmits<{
  (e: 'request:remove'): void
  (e: 'udpate:model-value', value: StatutRendezVouFormDTO): void
}>()

const formModel = ref<StatutRendezVouFormDTO>(StatutRendezVouFormDTO.parse(props.statutRendezVou))

const idRendezVousSearchField = StatutRendezVou.getSearchFieldByKey('idRendezVous')
const idRendezVousDefaultValue = props.statutRendezVou
? (props.statutRendezVou?.idRendezVous?.getReferenceValue?.() ?? undefined)
: undefined      


function removeRow() {
  emit('request:remove')
}

function updateModel() {
  emit('udpate:model-value', formModel.value)
}



onMounted(() => {
  updateModel()
})
</script>

<template>
  <tr>
    <td>
      {{ internalId }}
    </td>
    <td>
      <GenesisSelectSearchCriteria
        v-if="idRendezVousSearchField?.multicriteriaSelect"
        :violation="violations ? violations['idRendezVous'] : undefined"
        placeholder="Select Idrendezvous rendez vous"
        key="StatutRendezVouIdRendezVous"
        :search-function="idRendezVousSearchField?.multicriteriaSelect.searchFunction"
        :filters="idRendezVousSearchField?.multicriteriaSelect.filters"
        :default-value="idRendezVousDefaultValue"
        @option-selected="
          (selectedValue) => {
            formModel.idRendezVous = String(selectedValue)
            updateModel()
          }
        "
      />
    </td>
    
    <td>
      <GenesisInput
        :violation="violations ? violations['date'] : undefined"
        placeholder="Enter Date"
        type="datetime-local"
        v-model="formModel.date"
        :value="formModel.date"
        @update:model-value="(newVal) => updateModel()"
      />
    </td>
    
    <td>
      <GenesisInput
        :violation="violations ? violations['remarque'] : undefined"
        placeholder="Enter Remarque"
        type="text"
        v-model="formModel.remarque"
        :value="formModel.remarque"
        @update:model-value="(newVal) => updateModel()"
      />
    </td>
    
    
    <td class="text-center">
      <button type="button" title="delete row" @click="removeRow" class="btn btn-error btn-outline">
        <TrashIcon />
      </button>
    </td>
  </tr>
  
</template>

<style scoped></style>
