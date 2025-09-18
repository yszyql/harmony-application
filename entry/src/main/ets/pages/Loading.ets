import router from '@ohos.router'
@Entry
@Component
struct Loading {

  build() {
    Column(){
      Text('LoadingProgress')
        .fontSize(20)
        .fontColor(0x808080)
        .width('90%')
        .fontWeight(700)
        .textAlign(TextAlign.Center)
      LoadingProgress()
        .color(0xDCDCDC)
    }
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Center)
    .width('100%')
    .margin({top:5})
  }
  LoadingTime(){
    setTimeout(()=>{
      router.pushUrl({url:'pages/PageTab'})
    },5000)
  }
  onPageShow(){
    this.LoadingTime()
  }
}