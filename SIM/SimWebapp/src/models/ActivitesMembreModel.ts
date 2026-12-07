import { BaseModel } from './BaseModel'
import { type EntitySearchField } from './EntityModel'
import { createSelectSearchFunction, createMulticriteriatSearchFunction } from './SelectOption'
import { Membre } from './MembreModel'
import * as membreService from '@/services/MembreService'
import { Activite } from './ActiviteModel'
import * as activiteService from '@/services/ActiviteService'

export interface IActivitesMembre {
  id?: number
  idMembre?: Membre
  idActivite?: Activite
}

export class ActivitesMembre extends BaseModel implements IActivitesMembre {
  id?: number
  idMembre?: Membre
  idActivite?: Activite

  constructor(data?: Partial<IActivitesMembre>) {
    super()
    this.id = data?.id
    this.idMembre = data?.idMembre
      ? new Membre(data?.idMembre)
      : undefined
    this.idActivite = data?.idActivite
      ? new Activite(data?.idActivite)
      : undefined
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
      key: 'idActivite',
      label: 'Activite',
      type: 'select',
      searchKey: Activite.getKey(),
      sortable: false,
      selectSearch: createSelectSearchFunction(Activite, activiteService),
      multicriteriaSelect: {
        filters: Activite.getAllSearchFieldsMetadata(),
        searchFunction: createMulticriteriatSearchFunction(activiteService),
      },
      showInTable: true,
      showInFilter: true,
    },
    
  ]
}


export class ActivitesMembreFormDTO {
  id?: number
  idMembre?: string
  
  idActivite?: string
  

  constructor(data?: Partial<ActivitesMembreFormDTO>) {
    this.id = data?.id
    this.idMembre = data?.idMembre ?? ""
    
    this.idActivite = data?.idActivite ?? ""
    
  }

  static parse(data?: Partial<IActivitesMembre> | IActivitesMembre | null) {
    const instance = new ActivitesMembreFormDTO()
    instance.id = data?.id
    instance.idMembre = data?.idMembre?.getKeyValue()?.toString()
    
    instance.idActivite = data?.idActivite?.getKeyValue()?.toString()
    
    return instance
  }

  static parseList(data?: ActivitesMembre[] | null): ActivitesMembreFormDTO[] {
    if (!data || data.length === 0) return []
    return data.map((item) => ActivitesMembreFormDTO.parse(item))
  }

  async toEntity(): Promise<Partial<ActivitesMembre>> {
    const entity: Partial<ActivitesMembre> = new ActivitesMembre({
      id: this.id,
      
    })

    if (this.idMembre && this.idMembre.length > 0) {
      const related = await membreService.getById(Number(this.idMembre));
      entity.idMembre = related.data as Membre;
    }
    if (this.idActivite && this.idActivite.length > 0) {
      const related = await activiteService.getById(Number(this.idActivite));
      entity.idActivite = related.data as Activite;
    }
    return entity
  }

  static async toEntities(data?: ActivitesMembreFormDTO[] | null){
      const entities: Promise<Partial<ActivitesMembre>>[] = []
      data?.forEach(async (item) => {
        entities.push(item.toEntity())
      })
      return Promise.all(entities)
    }
}

