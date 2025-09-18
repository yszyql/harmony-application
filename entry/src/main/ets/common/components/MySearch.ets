@Component
export struct MySearch{
  @State changeValue:string=''
  controller:SearchController=new SearchController()
  build(){
    Flex({ direction: FlexDirection.Row, justifyContent: FlexAlign.Center, alignItems: ItemAlign.Center }) {
      Search({value: this.changeValue, controller: this.controller})
        .searchButton('搜索')
        .width(360)
        .height(35)
        .backgroundColor(Color.White)
        .placeholderColor(Color.Grey)
        .onChange((value: string) => {
          this.changeValue = value
        })
        .margin({ top: 10, left:5, right:5 })
    }

  }
}