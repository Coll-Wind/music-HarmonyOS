export class ApiConfig {
  // Spring Boot 后端地址（HarmonyOS 真机/模拟器不能用 localhost，需填电脑局域网 IP）
  static readonly BASE_URL: string = 'http://10.103.15.125:8080'
  static readonly SONGS_PATH: string = '/api/songs'
  static readonly AUTH_LOGIN_PATH: string = '/auth/login'
  static readonly AUTH_REGISTER_PATH: string = '/auth/register'
}
