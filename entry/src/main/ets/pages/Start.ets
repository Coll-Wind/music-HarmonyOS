import router from '@ohos.router';

@Entry
@Component
struct Start {
  aboutToAppear(): void {
    setTimeout(() => {
      // 检查是否已登录：如果有 token 则进入主页，否则跳转登录
      const token: string = AppStorage.get<string>('accessToken') ?? ''
      if (token.length > 0) {
        router.replaceUrl({ url: 'pages/Layout' })
      } else {
        router.replaceUrl({ url: 'pages/Login' })
      }
    }, 3000)
  }

  build() {
    Stack({ alignContent: Alignment.TopEnd }) {
      Image($r("app.media.ad"))
        .width("100%")
        .height("100%")
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
      Button("跳过")
        .backgroundColor(Color.Grey)
        .margin(15)
        .onClick(() => {
          // 同样需要检查登录状态
          const token: string = AppStorage.get<string>('accessToken') ?? ''
          if (token.length > 0) {
            router.replaceUrl({ url: 'pages/Layout' })
          } else {
            router.replaceUrl({ url: 'pages/Login' })
          }
        })
    }
  }
}
