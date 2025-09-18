import {MySearch} from '../components/MySearch'
import {MyBanner} from '../components/MyBanner'
import {MyVideo} from '../components/MyVideo'
@Component
export struct PageA{
  build(){
    Column(){
      MySearch()
      //引入自定义轮播图组件
      MyBanner()
      //自定义视频列表组件
      MyVideo()
    }
  }
}
