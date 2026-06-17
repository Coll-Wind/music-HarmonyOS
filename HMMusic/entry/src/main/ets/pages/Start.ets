import router from '@ohos.router';


@Entry
@Component
struct Start {
  aboutToAppear(): void {
    setTimeout(() => {
      router.replaceUrl(({
        url: 'pages/Layout'
      }))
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
          router.replaceUrl({
            url: 'pages/Layout'
          })
        })

    }
  }
}