import { BaseModel } from './BaseModel'
import { type EntitySearchField } from './EntityModel'

export interface ISujet {
  id?: number
  libele?: string
  description?: string
  fonction?: string
}

export class Sujet extends BaseModel implements ISujet {
  id?: number
  libele?: string
  description?: string
  fonction?: string

  constructor(data?: Partial<ISujet>) {
    super()
    this.id = data?.id
    this.libele = data?.libele
    this.description = data?.description
    this.fonction = data?.fonction
  }

  static override getKey(): string {
    return 'id'
  }

  public override getKeyValue(): string {
    return String(this.id)
  }

  static override getReferenceKey(): string {
    return 'libele'
  }

  public override getReferenceValue(): string {
    return String(this.libele)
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
      key: 'libele',
      label: 'Libele',
      type: 'text',
      sortable: true,
      showInTable: true,
      showInFilter: true 
    },
    { 
      key: 'description',
      label: 'Description',
      type: 'text',
      sortable: true,
      showInTable: true,
      showInFilter: true 
    },
    { 
      key: 'fonction',
      label: 'Fonction',
      type: 'text',
      sortable: true,
      showInTable: true,
      showInFilter: true 
    },
  ]
}


export class SujetFormDTO {
  id?: number
  libele?: string
  description?: string
  fonction?: string

  constructor(data?: Partial<SujetFormDTO>) {
    this.id = data?.id
    this.libele = data?.libele
    this.description = data?.description
    this.fonction = data?.fonction
  }

  static parse(data?: Partial<ISujet> | ISujet | null) {
    const instance = new SujetFormDTO()
    instance.id = data?.id
    instance.libele = data?.libele
    instance.description = data?.description
    instance.fonction = data?.fonction
    return instance
  }

  static parseList(data?: Sujet[] | null): SujetFormDTO[] {
    if (!data || data.length === 0) return []
    return data.map((item) => SujetFormDTO.parse(item))
  }

  async toEntity(): Promise<Partial<Sujet>> {
    const entity: Partial<Sujet> = new Sujet({
      id: this.id,
      libele: this.libele,
      description: this.description,
      fonction: this.fonction,
    })

    return entity
  }

  static async toEntities(data?: SujetFormDTO[] | null){
      const entities: Promise<Partial<Sujet>>[] = []
      data?.forEach(async (item) => {
        entities.push(item.toEntity())
      })
      return Promise.all(entities)
    }
}

