<template>
  <div class="card bg-base-100">
    <div class="card-body">
      <div v-if="sujetsMembre">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
          <div>
            <label for="sujetsMembreId" class="block text-sm font-medium mb-1">Id</label>
            <div id="sujetsMembreId" class="input min-h-16 w-full bg-base-100 cursor-default">
              
              <span>{{ sujetsMembre.id ? $n(sujetsMembre.id, 'decimal') : '--' }}</span>
              
            </div>
          </div>
          <div>
            <label for="sujetsMembreIdmembreMembres" class="block text-sm font-medium mb-1">Membre</label>
            <div id="sujetsMembreIdmembreMembres" class="input min-h-16 w-full bg-base-100 cursor-default">
              
              <span>{{ sujetsMembre.idmembreMembres?.getKeyValue() ?? '' }}</span>
              
            </div>
          </div>
          <div>
            <label for="sujetsMembreIdsujetSujets" class="block text-sm font-medium mb-1">Sujet</label>
            <div id="sujetsMembreIdsujetSujets" class="input min-h-16 w-full bg-base-100 cursor-default">
              
              <span>{{ sujetsMembre.idsujetSujets?.getKeyValue() ?? '' }}</span>
              
            </div>
          </div>
          <div>
            <label for="sujetsMembreNom" class="block text-sm font-medium mb-1">Nom</label>
            <div id="sujetsMembreNom" class="input min-h-16 w-full bg-base-100 cursor-default">
              <span>{{ sujetsMembre.nom ?? '' }}</span>
            </div>
          </div>
          <div>
            <label for="sujetsMembrePrenom" class="block text-sm font-medium mb-1">Prenom</label>
            <div id="sujetsMembrePrenom" class="input min-h-16 w-full bg-base-100 cursor-default">
              <span>{{ sujetsMembre.prenom ?? '' }}</span>
            </div>
          </div>
          <div>
            <label for="sujetsMembreTelephone" class="block text-sm font-medium mb-1">Telephone</label>
            <div id="sujetsMembreTelephone" class="input min-h-16 w-full bg-base-100 cursor-default">
              <span>{{ sujetsMembre.telephone ?? '' }}</span>
            </div>
          </div>
          <div>
            <label for="sujetsMembreEmail" class="block text-sm font-medium mb-1">Email</label>
            <div id="sujetsMembreEmail" class="input min-h-16 w-full bg-base-100 cursor-default">
              <span>{{ sujetsMembre.email ?? '' }}</span>
            </div>
          </div>
          <div>
            <label for="sujetsMembreWhatsapp" class="block text-sm font-medium mb-1">Whatsapp</label>
            <div id="sujetsMembreWhatsapp" class="input min-h-16 w-full bg-base-100 cursor-default">
              <span>{{ sujetsMembre.whatsapp ?? '' }}</span>
            </div>
          </div>
          <div>
            <label for="sujetsMembreAdresse" class="block text-sm font-medium mb-1">Adresse</label>
            <div id="sujetsMembreAdresse" class="input min-h-16 w-full bg-base-100 cursor-default">
              <span>{{ sujetsMembre.adresse ?? '' }}</span>
            </div>
          </div>
        </div>
        <div class="flex justify-end gap-3 mt-6">
          <GenesisButton @click="goToUpdateFormView(sujetsMembre)" class="btn btn-outline btn-neutral">
            <EditIcon class="mr-2" />
            <span>{{ $t('button.update') }}</span>
          </GenesisButton>
          <GenesisButton 
            @click="openDeletePopup(sujetsMembre)" 
            class="btn-outline btn-error hover:text-white"
          >
            <TrashIcon class="mr-2" />
            <span>{{ $t('button.delete') }}</span>
          </GenesisButton>
        </div>
      </div>
    </div>
  </div>
  <DeleteConfirmationPopup
    :visible="deletePopup"
    :message="`Êtes-vous sûr de vouloir supprimer SujetsMembre sujetsMembre?.id ?`"
    subMessage="Cette action est irréversible."
    @confirm="confirmDelete"
    @cancel="closePopup"
  />
  
</template>

<script setup lang="ts">
import type { PropType } from 'vue'

import type { SujetsMembre } from '@/models/SujetsMembreModel'
import GenesisButton from '@/components/button/GenesisButton.vue'
import { usePopup } from '@/composables/usePopup'
import { useSujetsMembres } from '@/composables/useSujetsMembres'
import DeleteConfirmationPopup from '@/components/popup/DeleteConfirmationPopup.vue'
import TrashIcon from '@/components/icons/TrashIcon.vue'
import EditIcon from '@/components/icons/EditIcon.vue'
import { useDateFormat } from '@/composables/useDateFormat'




const props = defineProps({
  sujetsMembre: {
    type: Object as PropType<SujetsMembre>,
    required: true,
  },
})
// Stores
const { closePopup, openPopup, visible: deletePopup } = usePopup(false)
const { deleteSujetsMembre, goToListView, goToUpdateFormView } = useSujetsMembres()

// Methods
const openDeletePopup = (entity: SujetsMembre) => {
  if (!entity) return
  openPopup()
}

const confirmDelete = async () => {
  const { success, error } = await deleteSujetsMembre(props.sujetsMembre)
  if (!success) console.error(error)
  closePopup()
  goToListView()
}

const { formatDate } = useDateFormat();



</script>
<style scoped></style>
