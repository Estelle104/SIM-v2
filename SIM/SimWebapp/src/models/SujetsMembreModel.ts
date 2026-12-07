import { BaseModel } from './BaseModel'
import { type EntitySearchField } from './EntityModel'
import { createSelectSearchFunction, createMulticriteriatSearchFunction } from './SelectOption'
import { Membre } from './MembreModel'
import * as membreService from '@/services/MembreService'
import { Sujet } from './SujetModel'
import * as sujetService from '@/services/SujetService'

export interface ISujetsMembre {
  id?: number
  idMembre?: Membre
  idSujet?: Sujet
  nom?: string
  prenom?: string
  telephone?: string
  email?: string
  whatsapp?: string
  adresse?: string
}

export class SujetsMembre extends BaseModel implements ISujetsMembre {
  id?: number
  idMembre?: Membre
  idSujet?: Sujet
  nom?: string
  prenom?: string
  telephone?: string
  email?: string
  whatsapp?: string
  adresse?: string

  constructor(data?: Partial<ISujetsMembre>) {
    super()
    this.id = data?.id
    this.idMembre = data?.idMembre
      ? new Membre(data?.idMembre)
      : undefined
    this.idSujet = data?.idSujet
      ? new Sujet(data?.idSujet)
      : undefined
    this.nom = data?.nom
    this.prenom = data?.prenom
    this.telephone = data?.telephone
    this.email = data?.email
    this.whatsapp = data?.whatsapp
    this.adresse = data?.adresse
  }

  static override getKey(): string {
    return 'id'
  }

  public override getKeyValue(): string {
    return String(this.id)
  }

  static override getReferenceKey(): string {
  }

  public override getReferenceValue(): string {
  }

  protected static override searchDaoMetadata: EntitySearchField[] = [
    {
      key: 'id',
      label: 'Id',
      type: 'string',
      sortable: true,
      showInTable: true,
      showInFilter: true,
      identifier: true 
    },
    
    {
      key: 'idMembre',
      label: 'Membre',
      type: 'select',
      searchKey: Membre.getKey(),
      sortable: false,
      selectSearch: createSelectSearchFunction(Membre, membreService),
      multicriteriaSelect: {
        filters: Membre.getAllSearchFieldsMetadata(),
        searchFunction: createMulticriteriatSearchFunction(membreService),
      },
      showInTable: true,
      showInFilter: true,
    },
    
    {
      key: 'idSujet',
      label: 'Sujet',
      type: 'select',
      searchKey: Sujet.getKey(),
      sortable: false,
      selectSearch: createSelectSearchFunction(Sujet, sujetService),
      multicriteriaSelect: {
        filters: Sujet.getAllSearchFieldsMetadata(),
        searchFunction: createMulticriteriatSearchFunction(sujetService),
      },
      showInTable: true,
      showInFilter: true,
    },
    { key: 'nom', label: 'Nom', type: 'text', sortable: true, showInTable: true, showInFilter: true },
    { key: 'prenom', label: 'Prenom', type: 'text', sortable: true, showInTable: true, showInFilter: true },
    { key: 'telephone', label: 'Telephone', type: 'text', sortable: true, showInTable: true, showInFilter: true },
    { key: 'email', label: 'Email', type: 'text', sortable: true, showInTable: true, showInFilter: true },
    { key: 'whatsapp', label: 'Whatsapp', type: 'text', sortable: true, showInTable: true, showInFilter: true },
    { key: 'adresse', label: 'Adresse', type: 'text', sortable: true, showInTable: true, showInFilter: true },
  ]
}


export class SujetsMembreFormDTO {
  id?: number
  idMembre?: string
  idSujet?: string
  nom?: string
  prenom?: string
  telephone?: string
  email?: string
  whatsapp?: string
  adresse?: string

  constructor(data?: Partial<SujetsMembreFormDTO>) {
    this.id = data?.id
    this.idMembre = data?.idMembre ?? ""
    this.idSujet = data?.idSujet ?? ""
    this.nom = data?.nom
    this.prenom = data?.prenom
    this.telephone = data?.telephone
    this.email = data?.email
    this.whatsapp = data?.whatsapp
    this.adresse = data?.adresse
  }

  static parse(data?: Partial<ISujetsMembre> | ISujetsMembre | null) {
    const instance = new SujetsMembreFormDTO()
    instance.id = data?.id
    instance.idMembre = data?.idMembre?.getKeyValue()?.toString()
    instance.idSujet = data?.idSujet?.getKeyValue()?.toString()
    instance.nom = data?.nom
    instance.prenom = data?.prenom
    instance.telephone = data?.telephone
    instance.email = data?.email
    instance.whatsapp = data?.whatsapp
    instance.adresse = data?.adresse
    return instance
  }

  static parseList(data?: SujetsMembre[] | null): SujetsMembreFormDTO[] {
    if (!data || data.length === 0) return []
    return data.map((item) => SujetsMembreFormDTO.parse(item))
  }

  async toEntity(): Promise<Partial<SujetsMembre>> {
    const entity: Partial<SujetsMembre> = new SujetsMembre({
      id: this.id,
      nom: this.nom,
      prenom: this.prenom,
      telephone: this.telephone,
      email: this.email,
      whatsapp: this.whatsapp,
      adresse: this.adresse,
    })

    if (this.idMembre && this.idMembre.length > 0) {
      const related = await membreService.getById(Number(this.idMembre));
      entity.idMembre = related.data as Membre;
    }
    if (this.idSujet && this.idSujet.length > 0) {
      const related = await sujetService.getById(Number(this.idSujet));
      entity.idSujet = related.data as Sujet;
    }
    return entity
  }

  static async toEntities(data?: SujetsMembreFormDTO[] | null){
      const entities: Promise<Partial<SujetsMembre>>[] = []
      data?.forEach(async (item) => {
        entities.push(item.toEntity())
      })
      return Promise.all(entities)
    }
}

