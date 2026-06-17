import { http } from '@kit.NetworkKit'
import { httpClient } from '../utils/HttpClient'
import { ApiConfig } from './ApiConfig'

interface AuthResponse {
  token: string
  username: string
}

interface AuthRequestData {
  username: string
  password: string
}

export async function login(username: string, password: string): Promise<AuthResponse> {
  const reqData: AuthRequestData = { username, password }
  return httpClient.request<AuthResponse>({
    method: http.RequestMethod.POST,
    path: ApiConfig.AUTH_LOGIN_PATH,
    data: reqData
  })
}

export async function register(username: string, password: string): Promise<AuthResponse> {
  const reqData: AuthRequestData = { username, password }
  return httpClient.request<AuthResponse>({
    method: http.RequestMethod.POST,
    path: ApiConfig.AUTH_REGISTER_PATH,
    data: reqData
  })
}
