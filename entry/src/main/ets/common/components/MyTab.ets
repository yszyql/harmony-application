 // import { BannerItem, initializeOnStartup } from '../datamodel/BannerItem'

import { initializeOnStartup, TabItem } from '../datamodel/TabItem'
@Component
export struct MyTab{
  @Link index:number
  // private tabArray:Array<TabItem>=[]
    private  tabArray:Array<TabItem>=initializeOnStartup()


  build(){
    Flex({direction:FlexDirection.Row, justifyContent:FlexAlign.Center, alignItems:ItemAlign.Center}){
      ItemBar({index:$index,position:0,item:this.tabArray[0]})
      ItemBar({index:$index,position:1,item:this.tabArray[1]})
      ItemBar({index:$index,position:2,item:this.tabArray[2]})
      ItemBar({index:$index,position:3,item:this.tabArray[3]})
    }
    .width('100%')
    .height(60)
    .backgroundColor(0xFFFFFF)
  }
}


@Component
struct ItemBar{
  @Link index:number
  position:any
  private item:TabItem
  build(){
    Flex({direction:FlexDirection.Column,justifyContent:FlexAlign.Center,alignItems:ItemAlign.Center}){
      Image(this.index==this.position?this.item.imagePressed:this.item.imageNormal)
        .width(30)
        .height(30)
        .onClick(()=>{
          this.index=this.position
        })
      Text(this.item.name)
        .fontSize(12)
        .fontColor(this.index==this.position?0x1fa5ef:0x000000)
        .onClick(()=>{
          this.index=this.position
        })
    }
    .height('100%')
    .width('100%')
    .layoutWeight(1)
  }
}