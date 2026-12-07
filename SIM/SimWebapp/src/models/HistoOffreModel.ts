import { BaseModel } from './BaseModel'
import { type EntitySearchField } from './EntityModel'
import { createSelectSearchFunction, createMulticriteriatSearchFunction } from './SelectOption'
import { Offre } from './OffreModel'
import * as offreService from '@/services/OffreService'
import { StatutOffre } from './StatutOffreModel'
import * as statutOffreService from '@/services/StatutOffreService'

export interface IHistoOffre {
  id?: number
  idOffre?: Offre
  idStatutOffre?: StatutOffre
  date?: Date
  remarque?: string
}

export class HistoOffre extends BaseModel implements IHistoOffre {
  id?: number
  idOffre?: Offre
  idStatutOffre?: StatutOffre
  date?: Date
  remarque?: string

  constructor(data?: Partial<IHistoOffre>) {
    super()
    this.id = data?.id
    this.idOffre = data?.idOffre
      ? new Offre(data?.idOffre)
      : undefined
    this.idStatutOffre = data?.idStatutOffre
      ? new StatutOffre(data?.idStatutOffre)
      : undefined
    this.date = data?.date
    this.remarque = data?.remarque
  }

  static override getKey(): string {
    return 'id'
  }

  public override getKeyValue(): string {
    return String(this.id)
  }

  static override getReferenceKey(): string {
    return 'date'
  }

  public override getReferenceValue(): string {
    return String(this.date)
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
      key: 'idStatutOffre',
      label: 'Statut offre',
      type: 'select',
      searchKey: StatutOffre.getKey(),
      sortable: false,
      selectSearch: createSelectSearchFunction(StatutOffre, statutOffreService),
      multicriteriaSelect: {
        filters: StatutOffre.getAllSearchFieldsMetadata(),
        searchFunction: createMulticriteriatSearchFunction(statutOffreService),
      },
      showInTable: true,
      showInFilter: true,
    },
    
    { 
      key: 'date',
      label: 'Date',
      type: 'datetime-local',
      sortable: true,
      showInTable: true,
      showInFilter: true 
    },
    { 
      key: 'remarque',
      label: 'Remarque',
      type: 'text',
      sortable: true,
      showInTable: true,
      showInFilter: true 
    },
  ]
}


export class HistoOffreFormDTO {
  id?: number
  idOffre?: string
  
  idStatutOffre?: string
  
  date?: Date
  remarque?: string

  constructor(data?: Partial<HistoOffreFormDTO>) {
    this.id = data?.id
    this.idOffre = data?.idOffre ?? ""
    
    this.idStatutOffre = data?.idStatutOffre ?? ""
    
    this.date = data?.date
    this.remarque = data?.remarque
  }

  static parse(data?: Partial<IHistoOffre> | IHistoOffre | null) {
    const instance = new HistoOffreFormDTO()
    instance.id = data?.id
    instance.idOffre = data?.idOffre?.getKeyValue()?.toString()
    
    instance.idStatutOffre = data?.idStatutOffre?.getKeyValue()?.toString()
    
    instance.date = data?.date
    instance.remarque = data?.remarque
    return instance
  }

  static parseList(data?: HistoOffre[] | null): HistoOffreFormDTO[] {
    if (!data || data.length === 0) return []
    return data.map((item) => HistoOffreFormDTO.parse(item))
  }

  async toEntity(): Promise<Partial<HistoOffre>> {
    const entity: Partial<HistoOffre> = new HistoOffre({
      id: this.id,
      
      date: this.date,
      
      remarque: this.remarque,
      
    })

    if (this.idOffre && this.idOffre.length > 0) {
      const related = await offreService.getById(Number(this.idOffre));
      entity.idOffre = related.data as Offre;
    }
    if (this.idStatutOffre && this.idStatutOffre.length > 0) {
      const related = await statutOffreService.getById(Number(this.idStatutOffre));
      entity.idStatutOffre = related.data as StatutOffre;
    }
    return entity
  }

  static async toEntities(data?: HistoOffreFormDTO[] | null){
      const entities: Promise<Partial<HistoOffre>>[] = []
      data?.forEach(async (item) => {
        entities.push(item.toEntity())
      })
      return Promise.all(entities)
    }
}

