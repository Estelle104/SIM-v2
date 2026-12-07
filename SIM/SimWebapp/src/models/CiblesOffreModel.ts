import { BaseModel } from './BaseModel'
import { type EntitySearchField } from './EntityModel'
import { createSelectSearchFunction, createMulticriteriatSearchFunction } from './SelectOption'
import { Offre } from './OffreModel'
import * as offreService from '@/services/OffreService'
import { Membre } from './MembreModel'
import * as membreService from '@/services/MembreService'

export interface ICiblesOffre {
  id?: number
  idOffre?: Offre
  idMembre?: Membre
  dateEnvoi?: Date
}

export class CiblesOffre extends BaseModel implements ICiblesOffre {
  id?: number
  idOffre?: Offre
  idMembre?: Membre
  dateEnvoi?: Date

  constructor(data?: Partial<ICiblesOffre>) {
    super()
    this.id = data?.id
    this.idOffre = data?.idOffre
      ? new Offre(data?.idOffre)
      : undefined
    this.idMembre = data?.idMembre
      ? new Membre(data?.idMembre)
      : undefined
    this.dateEnvoi = data?.dateEnvoi
  }

  static override getKey(): string {
    return 'id'
  }

  public override getKeyValue(): string {
    return String(this.id)
  }

  static override getReferenceKey(): string {
    return 'dateEnvoi'
  }

  public override getReferenceValue(): string {
    return String(this.dateEnvoi)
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
      key: 'idOffre',
      label: 'Offre',
      type: 'select',
      searchKey: Offre.getKey(),
      sortable: false,
      selectSearch: createSelectSearchFunction(Offre, offreService),
      multicriteriaSelect: {
        filters: Offre.getAllSearchFieldsMetadata(),
        searchFunction: createMulticriteriatSearchFunction(offreService),
      },
      showInTable: true,
      showInFilter: true,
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
      key: 'dateEnvoi',
      label: 'Date envoi',
      type: 'datetime-local',
      sortable: true,
      showInTable: true,
      showInFilter: true 
    },
  ]
}


export class CiblesOffreFormDTO {
  id?: number
  idOffre?: string
  
  idMembre?: string
  
  dateEnvoi?: Date

  constructor(data?: Partial<CiblesOffreFormDTO>) {
    this.id = data?.id
    this.idOffre = data?.idOffre ?? ""
    
    this.idMembre = data?.idMembre ?? ""
    
    this.dateEnvoi = data?.dateEnvoi
  }

  static parse(data?: Partial<ICiblesOffre> | ICiblesOffre | null) {
    const instance = new CiblesOffreFormDTO()
    instance.id = data?.id
    instance.idOffre = data?.idOffre?.getKeyValue()?.toString()
    
    instance.idMembre = data?.idMembre?.getKeyValue()?.toString()
    
    instance.dateEnvoi = data?.dateEnvoi
    return instance
  }

  static parseList(data?: CiblesOffre[] | null): CiblesOffreFormDTO[] {
    if (!data || data.length === 0) return []
    return data.map((item) => CiblesOffreFormDTO.parse(item))
  }

  async toEntity(): Promise<Partial<CiblesOffre>> {
    const entity: Partial<CiblesOffre> = new CiblesOffre({
      id: this.id,
      
      dateEnvoi: this.dateEnvoi,
      
    })

    if (this.idOffre && this.idOffre.length > 0) {
      const related = await offreService.getById(Number(this.idOffre));
      entity.idOffre = related.data as Offre;
    }
    if (this.idMembre && this.idMembre.length > 0) {
      const related = await membreService.getById(Number(this.idMembre));
      entity.idMembre = related.data as Membre;
    }
    return entity
  }

  static async toEntities(data?: CiblesOffreFormDTO[] | null){
      const entities: Promise<Partial<CiblesOffre>>[] = []
      data?.forEach(async (item) => {
        entities.push(item.toEntity())
      })
      return Promise.all(entities)
    }
}

