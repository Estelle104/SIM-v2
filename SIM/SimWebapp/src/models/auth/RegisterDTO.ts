export class RegisterDTO{
  username?: string
  email?:string
  password?:string
  idRoleEntity: {
    id?:string
  }

  constructor(name?:string, email?:string, password?:string, roleId?:string) {
    this.username = name
    this.email = email
    this.password = password
    this.idRoleEntity = {
      id: roleId
    }
  }
}
