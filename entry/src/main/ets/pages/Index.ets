import router from '@ohos.router'
import { MyInput } from '../common/components/MyInput'
@Entry
@Component
struct Index{
  @State default_name_info:string = "请输入用户名"
  @State default_pass_info:string = "请输入密码"
  @State username:string = ""
  @State password:string = ""
  @State background_img_src:Resource = $r('app.media.index' )
  @State select:boolean = false
  private username_reg = /^1[3|4|5|6|7|8|9][0-9]{9}/

  build(){
    Flex({
      justifyContent:FlexAlign.Center,
      alignItems:ItemAlign.Center,
      direction:FlexDirection.Column
    }){
      Text('MengJi Rested')
        .fontSize(35)
        .fontWeight(700)
        .fontColor("#F0F8FF")
        .fontStyle(FontStyle.Italic)
      if(!this.username_reg.test(this.username) && this.username != ""){
        Text("请使用11位手机号进行登录")
          .fontSize(12)
          .fontWeight(700)
          .fontColor("#ff0000")
          .width("80%")
      }
      MyInput({
        placeholder:this.default_name_info,
        inputValue:$username,
        inputType:InputType.Normal
      })
      MyInput({
        placeholder:this.default_pass_info,
        inputValue:$password,
        inputType:InputType.Password
      })
      Button("Login",{type:ButtonType.Capsule})
        .margin(20)
        .width("80%")
        .borderRadius(4)
        .backgroundColor("#1fa5ef")
        .fontSize(20)
        .height(40)
        .fontStyle(FontStyle.Italic)
        .onClick(()=>{
          if(this.select == false){
            AlertDialog.show({
              title:'温馨提示',
              message:'请先勾选隐私协议',
              //取消按钮
              primaryButton:{
                value:'取消',
                action:()=>{
                  console.info('点击了取消按钮')
                }
              },
              //确认按钮
              secondaryButton:{
                value:'确认',
                action:()=>{
                  console.info('点击了确认按钮')
                }
              },
              // 点击遮罩层关闭时触发
              cancel:()=>{
                console.info('点击遮罩层关闭时触发')
              }
            })
          }else{
            router.pushUrl({url:'pages/Loading'})
          }
        })
      Flex({justifyContent:FlexAlign.Start}){
        Checkbox({name:'checkbox2',group:'checkboxGroup'})
          .select(this.select)
          .selectedColor(0x1fa5ef)
          .width(20)
          .height(20)
          .position({x:'42',y:'15%'})
          .onChange(()=>{
            this.select=true
          })
        Text('登录前请勾选隐私协议')
          .fontSize(16)
          .fontColor("#F0F8FF")
          .fontWeight(700)
          .position({x:'35%',y:'52%'})
      }.height(40)
      .margin({top:10,left:90})
    }
    .width("100%")
    .height("100%")
    .padding(20)
    .backgroundImage(this.background_img_src,ImageRepeat.NoRepeat)
    .backgroundImageSize(ImageSize.Cover)
  }
}