import { router } from '@kit.ArkUI'
import { promptAction } from '@kit.ArkUI'

@Entry
@ComponentV2
export struct Profile {
  @Local username: string = AppStorage.get<string>('username') ?? '未登录'

  aboutToAppear(): void {
    this.username = AppStorage.get<string>('username') ?? '未登录'
  }

  handleLogout(): void {
    promptAction.showDialog({
      title: '退出登录',
      message: '确定要退出登录吗？',
      buttons: [
        { text: '取消', color: '#888888' },
        { text: '确定', color: '#E85A88' }
      ]
    }).then((data) => {
      if (data.index === 1) {
        AppStorage.set<string>('accessToken', '')
        AppStorage.set<string>('username', '')
        router.replaceUrl({ url: 'pages/Login' })
      }
    })
  }

  build() {
    Column() {
      // 头像区域
      Image($r('app.media.ic_boy'))
        .width(80)
        .height(80)
        .borderRadius(40)
        .objectFit(ImageFit.Cover)
        .margin({ top: 60, bottom: 16 })

      // 用户名
      Text(this.username)
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .margin({ bottom: 40 })

      // 功能列表
      Column() {
        this.menuItem($r('app.media.ic_collect'), '我的收藏')
        Divider().color('#2A2A2A').width('90%')
        this.menuItem($r('app.media.ic_download'), '下载管理')
        Divider().color('#2A2A2A').width('90%')
        this.menuItem($r('app.media.ic_comment_o'), '我的评论')
      }
      .width('90%')
      .backgroundColor('#1A1A1A')
      .borderRadius(12)
      .padding({ top: 8, bottom: 8 })
      .margin({ bottom: 32 })

      // 退出登录按钮
      Button('退出登录')
        .width('60%')
        .height(44)
        .fontSize(16)
        .fontColor('#FFFFFF')
        .backgroundColor('#E85A88')
        .borderRadius(22)
        .onClick(() => {
          this.handleLogout()
        })
    }
    .width('100%')
    .height('100%')
    .backgroundColor(Color.Black)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }

  @Builder
  menuItem(icon: Resource, text: string) {
    Row({ space: 12 }) {
      Image(icon)
        .width(22)
        .height(22)
        .fillColor('#63AAAA')
      Text(text)
        .fontSize(16)
        .fontColor('#CCCCCC')
      Blank()
      Image($r('app.media.ic_next'))
        .width(16)
        .height(16)
        .fillColor('#666666')
    }
    .width('90%')
    .height(52)
    .padding({ left: 16, right: 16 })
    .borderRadius(8)
    .onClick(() => {
      promptAction.showToast({ message: `${text}功能开发中` })
    })
  }
}
