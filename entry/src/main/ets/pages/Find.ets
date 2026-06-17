import { Router } from "@ohos.arkui.UIContext"
import { AppStorageV2, router } from "@kit.ArkUI"
import { playerManager } from "../utils/AvPlayerManager"
import { GlobalMusic } from "../models/globalMusic"
import { getAllSongs } from "../api/SongApi"

export interface SongItemType {
  img: string
  name: string
  author: string
  url: string
  id: string
}
@Entry
@ComponentV2
export struct Find {
  @Local
  playState: GlobalMusic = AppStorageV2.connect(GlobalMusic, 'SONG_KEY', () => new GlobalMusic())!
  @Local songs: SongItemType[] = []

  aboutToAppear() {
    getAllSongs()
      .then((data) => {
        this.songs = data
      })
      .catch((err: Error) => {
        console.error('获取歌曲失败:', JSON.stringify(err))
      })
  }

  build() {
    Column() {
      Text('猜你喜欢')
        .fontColor(Color.White)
        .width('100%')
        .margin({ bottom: 10 })
      List() {
        ForEach(this.songs, (item: SongItemType, index: number) => {
          ListItem() {
            Row() {
              Stack() {
                Image(item.img)
                  .height('100%')
                  .border({ radius: 10 })
                  .margin({ right: 5 })
                if (this.playState.url === item.url && this.playState.isPlay) {
                  Image($r('app.media.wave'))
                    .width(24)
                }
              }

              //中间
              Column() {
                Text(item.name)
                  .width('100%')
                  .fontColor('#FEFEFE')
                  .fontWeight(800)
                  .fontSize(18)
                  .margin({ bottom: 13 })
                Row() {
                  Text('VIP')
                    .fontColor('#9A8128')
                    .border({
                      color: '#9A8128',
                      width: 1.5,
                      radius: 12
                    })
                    .padding({
                      right: 5,
                      left: 5,
                      top: 3,
                      bottom: 3
                    })
                    .margin({ right: 10 })
                  Text(item.author)
                    .fontColor('#696969')
                }
                .width('100%')
              }
              .layoutWeight(1)

              Image($r('app.media.ic_more'))
                .width(24)
                .fillColor('#FEFEFE')

            }
            .height(80)
            .width('100%')
            .margin({
              bottom: 10
            })
            .onClick(() => {
              router.pushUrl({
                url: 'pages/Play'
              })
              playerManager.sing(item)
            })
          }

        })
      }
      .scrollBar(BarState.Off)

    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black)
    .padding(15)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}