import { Find } from './Find'
import { Recommend } from './Recommend'
import { Profile } from './Profile'

interface TabClass {
  text: string
  icon: ResourceStr
}

@Entry
@ComponentV2
struct Layout {
  @Local currentIndex: number = 0
  tabData: TabClass[] = [
    { text: '推荐', icon: $r('app.media.ic_recommend') },
    { text: '发现', icon: $r('app.media.ic_find') },
    { text: '我的', icon: $r('app.media.ic_mine') }
  ]

  @Builder
  tabBuilder(item: TabClass, index: number) {
    Column({ space: 5 }) {
      Image(item.icon)
        .width(24)
        .fillColor(this.currentIndex === index ? '#E85A88' : '#63AAAA')
      Text(item.text)
        .fontSize(14)
        .fontColor(this.currentIndex === index ? '#E85A88' : '#63AAAA')
    }

  }

  build() {
    Tabs({ barPosition: BarPosition.End }) {
      ForEach(this.tabData, (item: TabClass, index: number) => {
        TabContent() {
          if(this.currentIndex === 0){
            Recommend()
          }
          else if(this.currentIndex === 1){
            Find()
          }
          else if(this.currentIndex === 2){
            Profile()
          }
        }
        .tabBar(this.tabBuilder(item, index))
        .backgroundColor('#131215')
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
      })
    }
    .backgroundColor('#383F42')
    .onChange((index: number) => {
      this.currentIndex = index
    })
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
