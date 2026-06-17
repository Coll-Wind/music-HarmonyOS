import { http } from '@kit.NetworkKit'
import { router } from '@kit.ArkUI'
import { ApiConfig } from '../api/ApiConfig'

export interface RequestOptions {
  method: http.RequestMethod
  path: string
  data?: Object
  header?: Record<string, string>
}

class HttpClient {
  private httpRequest: http.HttpRequest | null = null

  private createRequest(): http.HttpRequest {
    if (this.httpRequest) {
      this.httpRequest.destroy()
    }
    this.httpRequest = http.createHttp()
    return this.httpRequest
  }

  async request<T>(options: RequestOptions): Promise<T> {
    const req = this.createRequest()

    // 构建请求头，自动携带 token
    const headers: Record<string, string> = {
      'Content-Type': 'application/json'
    }
    if (options.header) {
      const keys = Object.keys(options.header)
      for (let i = 0; i < keys.length; i++) {
        headers[keys[i]] = options.header[keys[i]]
      }
    }

    const token: string = AppStorage.get<string>('accessToken') ?? ''
    if (token.length > 0) {
      headers['Authorization'] = `Bearer ${token}`
    }

    try {
      const response = await req.request(
        `${ApiConfig.BASE_URL}${options.path}`,
        {
          method: options.method,
          header: headers,
          expectDataType: http.HttpDataType.STRING,
          connectTimeout: 10000,
          readTimeout: 10000,
          extraData: options.data ? JSON.stringify(options.data) : undefined
        }
      )

      // 处理 401 未授权
      if (response.responseCode === 401) {
        this.handleUnauthorized()
        throw new Error('登录已过期，请重新登录')
      }

      if (response.responseCode === 200 || response.responseCode === 201) {
        return JSON.parse(response.result as string) as T
      }

      throw new Error(`请求失败: ${response.responseCode}`)
    } finally {
      req.destroy()
    }
  }

  private handleUnauthorized(): void {
    AppStorage.set<string>('accessToken', '')
    AppStorage.set<string>('username', '')
    router.replaceUrl({ url: 'pages/Login' })
  }
}

export const httpClient = new HttpClient()
