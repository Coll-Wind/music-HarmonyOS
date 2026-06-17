import { http } from '@kit.NetworkKit'
import { SongItemType } from '../pages/Find'
import { httpClient } from '../utils/HttpClient'
import { ApiConfig } from './ApiConfig'

export async function getAllSongs(): Promise<SongItemType[]> {
  return httpClient.request<SongItemType[]>({
    method: http.RequestMethod.GET,
    path: ApiConfig.SONGS_PATH
  })
}
