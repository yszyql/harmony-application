import { MyTab } from '../common/components/MyTab'
import { PageA } from '../common/home/PageA'
import { PageB } from '../common/home/PageB'
import { PageC } from '../common/home/PageC'
import { PageD } from '../common/home/PageD'
@Entry
@Component
struct PageTab{
  @State index:number=0
  pageShow:Boolean=true

  build(){
    Flex({direction:FlexDirection.Column}){
      Swiper(){
        PageA()
        PageB()
        PageC()
        PageD()
      }
      .index(this.index)
      .indicator(false)
      .loop(false)
      .duration(50)
      .onChange((index:number)=>{
      this.index=index
      })
    .flexGrow(1)
    MyTab({index:$index});
    }
  }
  onPageShow():void{
  this.pageShow=false;
  }
  onPageHide():void{
  this.pageShow=false;
  }
}