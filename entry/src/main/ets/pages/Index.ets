import web_webview from '@ohos.web.webview';

@Entry
@Component
struct Index {
  private webviewController: web_webview.WebviewController = new web_webview.WebviewController();

  build() {
    Column() {
      Web({
        src: 'https://m.douban.com/movie/trailer/319696',
        controller: this.webviewController
      })
        .onFullScreenEnter((event) => {
          console.log("onFullScreenEnter videoWidth: " + event.videoWidth +
            ", videoHeight: " + event.videoHeight);
          // 应用可以通过 this.handler.exitFullScreen() 主动退出全屏。
        })
    }
    .height('100%')
    .width('100%')
  }
}