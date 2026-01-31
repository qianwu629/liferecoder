/**
 * M3 组件逐步测试页面
 * 用于定位有问题的 M3 组件
 *
 * 使用方法：
 * 1. 注释掉所有 M3 组件的导入
 * 2. 逐个取消注释，每次保存后查看是否能预览
 * 3. 当某个组件导致无法预览时，该组件就是问题所在
 */

// ==================== 第1步：测试主题导入 ====================
// 取消下面的注释，保存并预览
// import { LightColorScheme } from '../theme/ColorTokens';
// import { M3CornerRadius } from '../theme/ShapeTokens';

// ==================== 第2步：测试 M3Card ====================
// import { M3Card } from '../components/m3/M3Card';

// ==================== 第3步：测试 M3Button ====================
// import { M3Button, M3FAB, M3IconButton } from '../components/m3/M3Button';

// ==================== 第4步：测试 M3FAB ====================
// import { M3FAB, M3FABSize } from '../components/m3/M3FAB';

// ==================== 第5步：测试 M3TextField ====================
// import { M3TextField, M3SearchBar } from '../components/m3/M3TextField';

// ==================== 第6步：测试 M3TextArea ====================
// import { M3TextArea } from '../components/m3/M3TextArea';

// ==================== 第7步：测试 M3Chip ====================
// import { M3Chip, M3InputChip } from '../components/m3/M3Chip';

// ==================== 第8步：测试 M3TopAppBar ====================
// import { M3TopAppBar, M3TopAppBarVariant, M3TopAppBarScrollBehavior } from '../components/m3/M3TopAppBar';

// ==================== 第9步：测试 M3NavigationBar ====================
// import { M3NavigationBar, DiaryTypeNavigationBar } from '../components/m3/M3NavigationBar';

// ==================== 第10步：测试工具类 ====================
// import { M3Duration, M3Easing } from '../utils/AnimationUtils';
// import { Haptic } from '../utils/HapticUtils';

@Entry
@Component
struct ComponentTestPage {
  @State currentStep: number = 1;
  @State testStatus: string = '等待开始测试...';

  build() {
    Column() {
      // 顶部标题区
      Column() {
        Text('🔧 M3 组件测试工具')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .margin({ top: 20, bottom: 10 })

        Text('当前测试步骤：第 ' + this.currentStep + ' 步')
          .fontSize(16)
          .fontColor('#666666')
          .margin({ bottom: 8 })

        Text(this.testStatus)
          .fontSize(14)
          .fontColor(this.testStatus.includes('❌') ? '#FF4444' : (this.testStatus.includes('✅') ? '#00AA00' : '#999999'))
          .margin({ bottom: 20 })
      }
      .width('100%')
      .padding(20)
      .backgroundColor('#F5F5F5')
      .borderRadius(12)

      // 测试步骤说明
      Scroll() {
        Column() {
          this.StepCard(1, '测试主题导入', '测试 ColorTokens、ShapeTokens、TypeTokens、ElevationTokens', false);
          this.StepCard(2, '测试 M3Card', '测试卡片容器组件', false);
          this.StepCard(3, '测试 M3Button', '测试按钮组件（包括 FAB 和 IconButton）', false);
          this.StepCard(4, '测试 M3FAB', '测试浮动操作按钮', false);
          this.StepCard(5, '测试 M3TextField', '测试文本输入框和搜索栏', false);
          this.StepCard(6, '测试 M3TextArea', '测试多行文本输入', false);
          this.StepCard(7, '测试 M3Chip', '测试芯片/标签组件', false);
          this.StepCard(8, '测试 M3TopAppBar', '测试顶部应用栏', false);
          this.StepCard(9, '测试 M3NavigationBar', '测试导航栏', false);
          this.StepCard(10, '测试工具类', '测试动画和触觉反馈工具', false);
        }
        .padding({ left: 20, right: 20 })
        .width('100%')
      }
      .layoutWeight(1)
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#FFFFFF')
  }

  @Builder StepCard(step: number, title: string, description: string, isActive: boolean) {
    Column() {
      Row() {
        Text('第' + step + '步')
          .fontSize(14)
          .fontColor(isActive ? '#FFFFFF' : '#666666')
          .fontWeight(FontWeight.Medium)
          .width(40)
          .height(40)
          .textAlign(TextAlign.Center)
          .borderRadius(20)
          .backgroundColor(isActive ? '#6750A4' : '#E0E0E0')
          .margin({ right: 12 })

        Column() {
          Text(title)
            .fontSize(16)
            .fontWeight(FontWeight.Medium)
            .fontColor('#333333')

          Text(description)
            .fontSize(14)
            .fontColor('#666666')
            .margin({ top: 4 })
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
      }
      .width('100%')
      .padding(16)
      .backgroundColor(isActive ? '#F3EDF7' : '#FAFAFA')
      .borderRadius(8)
      .margin({ bottom: 12 })
      .border({
        width: isActive ? 2 : 1,
        color: isActive ? '#6750A4' : '#E0E0E0'
      })
    }
    .width('100%')
  }
}
