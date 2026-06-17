import { router } from '@kit.ArkUI'
import { promptAction } from '@kit.ArkUI'
import { login, register } from '../api/AuthApi'

@Entry
@ComponentV2
struct Login {
  @Local username: string = ''
  @Local password: string = ''
  @Local isLoading: boolean = false
  @Local isRegisterMode: boolean = false

  async handleSubmit(): Promise<void> {
    if (this.username.trim().length === 0 || this.password.trim().length === 0) {
      promptAction.showToast({ message: '请输入用户名和密码' })
      return
    }

    this.isLoading = true
    try {
      const result = this.isRegisterMode
        ? await register(this.username.trim(), this.password.trim())
        : await login(this.username.trim(), this.password.trim())

      // 登录/注册成功后存储 token 到 AppStorage（自动持久化）
      AppStorage.setOrCreate<string>('accessToken', result.token)
      AppStorage.setOrCreate<string>('username', result.username)

      promptAction.showToast({ message: this.isRegisterMode ? '注册成功' : '登录成功' })
      router.replaceUrl({ url: 'pages/Layout' })
    } catch (err) {
      const msg = (err as Error).message || '操作失败'
      promptAction.showToast({ message: msg })
    } finally {
      this.isLoading = false
    }
  }

  build() {
    Column() {
      // 标题
      Text(this.isRegisterMode ? '注册' : '登录')
        .fontSize(32)
        .fontWeight(FontWeight.Bold)
        .fontColor('#FFFFFF')
        .margin({ bottom: 40 })

      // 用户名输入框
      TextInput({ placeholder: '请输入用户名', text: this.username })
        .width('80%')
        .height(48)
        .backgroundColor('#2A2A2A')
        .fontColor('#FFFFFF')
        .placeholderColor('#888888')
        .borderRadius(8)
        .padding({ left: 12, right: 12 })
        .margin({ bottom: 16 })
        .onChange((value: string) => {
          this.username = value
        })

      // 密码输入框
      TextInput({ placeholder: '请输入密码', text: this.password })
        .width('80%')
        .height(48)
        .type(InputType.Password)
        .backgroundColor('#2A2A2A')
        .fontColor('#FFFFFF')
        .placeholderColor('#888888')
        .borderRadius(8)
        .padding({ left: 12, right: 12 })
        .margin({ bottom: 24 })
        .onChange((value: string) => {
          this.password = value
        })

      // 登录/注册按钮
      Button(this.isLoading ? '请稍候...' : (this.isRegisterMode ? '注册' : '登录'))
        .width('80%')
        .height(48)
        .fontSize(16)
        .fontWeight(FontWeight.Medium)
        .backgroundColor(this.isLoading ? '#666666' : '#E85A88')
        .borderRadius(24)
        .margin({ bottom: 16 })
        .enabled(!this.isLoading)
        .onClick(() => {
          this.handleSubmit()
        })

      // 切换登录/注册模式
      Button(this.isRegisterMode ? '已有账号？去登录' : '没有账号？去注册')
        .width('80%')
        .height(40)
        .fontSize(14)
        .fontColor('#63AAAA')
        .backgroundColor(Color.Transparent)
        .onClick(() => {
          this.isRegisterMode = !this.isRegisterMode
        })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .backgroundColor(Color.Black)
    .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
  }
}
