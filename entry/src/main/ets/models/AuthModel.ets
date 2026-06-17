@ObservedV2
export class AuthModel {
  @Trace token: string = ''
  @Trace username: string = ''
  @Trace isLoggedIn: boolean = false

  setAuth(token: string, username: string): void {
    this.token = token
    this.username = username
    this.isLoggedIn = true
  }

  clearAuth(): void {
    this.token = ''
    this.username = ''
    this.isLoggedIn = false
  }
}
