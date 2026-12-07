<script setup lang="ts">
import GenesisSelectSearchCriteria from '@/components/form/GenesisSelectSearchCriteria.vue'
import GenesisInput from '@/components/form/GenesisInput.vue'
import { ref, onMounted } from 'vue'
import { HistoOffre, HistoOffreFormDTO } from '@/models/HistoOffreModel'
import TrashIcon from '@/components/icons/TrashIcon.vue'


const props = defineProps<{
  internalId: number
  histoOffre: HistoOffre
  violations?: Record<string, string> | null
}>()

const emit = defineEmits<{
  (e: 'request:remove'): void
  (e: 'udpate:model-value', value: HistoOffreFormDTO): void
}>()

const formModel = ref<HistoOffreFormDTO>(HistoOffreFormDTO.parse(props.histoOffre))

const idStatutOffreSearchField = HistoOffre.getSearchFieldByKey('idStatutOffre')
const idStatutOffreDefaultValue = props.histoOffre
? (props.histoOffre?.idStatutOffre?.getReferenceValue?.() ?? undefined)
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
        v-if="idStatutOffreSearchField?.multicriteriaSelect"
        :violation="violations ? violations['idStatutOffre'] : undefined"
        placeholder="Select Idstatutoffre statut offres"
        key="HistoOffreIdStatutOffre"
        :search-function="idStatutOffreSearchField?.multicriteriaSelect.searchFunction"
        :filters="idStatutOffreSearchField?.multicriteriaSelect.filters"
        :default-value="idStatutOffreDefaultValue"
        @option-selected="
          (selectedValue) => {
            formModel.idStatutOffre = String(selectedValue)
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
