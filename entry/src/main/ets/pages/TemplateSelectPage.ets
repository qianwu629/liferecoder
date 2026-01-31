import { DiaryType } from '../model/DiaryType';
import { templateService } from '../services/TemplateService';
import { Template } from '../model/TemplateTypes';
import router from '@ohos.router';

/**
 * 模板选择页面
 * 用户选择日记模板类型
 */
@Entry
@Component
struct TemplateSelectPage {
  @State templates: Template[] = [];
  @State selectedTemplate: Template | null = null;

  aboutToAppear(): void {
    this.templates = templateService.getAllTemplates();
  }

  /**
   * 选择模板并跳转到创建页面
   */
  private selectTemplate(template: Template): void {
    this.selectedTemplate = template;
    router.pushUrl({
      url: 'pages/CreatePage',
      params: {
        diaryType: template.type
      }
    });
  }

  /**
   * 返回上一页
   */
  private goBack(): void {
    router.back();
  }

  build() {
    Column() {
      // 顶部栏
      this.TopBar();

      // 提示文字
      this.Header();

      // 模板网格
      this.TemplateGrid();
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  /**
   * 顶部栏
   */
  @Builder TopBar() {
    Row() {
      // 返回按钮
      Button() {
        Text('←')
          .fontSize(24)
          .fontColor('#333333')
      }
      .type(ButtonType.Circle)
      .backgroundColor(Color.Transparent)
      .width(40)
      .height(40)
      .onClick(() => {
        this.goBack();
      })

      // 标题
      Text('选择日记模板')
        .fontSize(20)
        .fontWeight(FontWeight.Bold)
        .fontColor('#333333')
        .layoutWeight(1)
        .textAlign(TextAlign.Center)

      // 占位，保持标题居中
      Row()
        .width(40)
        .height(40)
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor(Color.White)
  }

  /**
   * 提示文字
   */
  @Builder Header() {
    Column() {
      Text('📝')
        .fontSize(48)
        .margin({ bottom: 12 })

      Text('选择一种日记模板开始记录')
        .fontSize(16)
        .fontColor('#666666')
        .margin({ bottom: 8 })

      Text('每种模板都有独特的视觉风格')
        .fontSize(14)
        .fontColor('#999999')
    }
    .width('100%')
    .padding({ top: 32, bottom: 24 })
    .alignItems(HorizontalAlign.Center)
  }

  /**
   * 模板网格
   */
  @Builder TemplateGrid() {
    GridRow({
      columns: 2,
      gutter: { x: 12, y: 12 }
    }) {
      ForEach(this.templates, (template: Template, index: number) => {
        GridCol() {
          this.TemplateCard(template, index);
        }
      })
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ left: 16, right: 16, bottom: 16 })
  }

  /**
   * 模板卡片
   */
  @Builder TemplateCard(template: Template, index: number) {
    Column() {
      // 图标
      Text(this.getTemplateIcon(template.type))
        .fontSize(48)
        .margin({ bottom: 12 })

      // 模板名称
      Text(template.name)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(template.textColor)
        .margin({ bottom: 8 })

      // 描述
      Text(this.getTemplateDescription(template.type))
        .fontSize(12)
        .fontColor(template.textColor)
        .opacity(0.7)
        .textAlign(TextAlign.Center)
    }
    .width('100%')
    .aspectRatio(1)
    .padding(20)
    .borderRadius(16)
    .linearGradient({
      direction: GradientDirection.Right,
      colors: [
        [template.cardStyle.backgroundGradientStart, 0.0],
        [template.cardStyle.backgroundGradientEnd, 1.0]
      ]
    })
    .border({
      width: 2,
      color: template.cardStyle.borderColor
    })
    .shadow({
      radius: template.cardStyle.shadowRadius,
      color: template.cardStyle.shadowColor,
      offsetY: 4
    })
    .scale({ x: 0.8, y: 0.8 })
    .opacity(0)
    .animation({
      duration: 400,
      delay: index * 50,
      curve: Curve.EaseOut
    })
    .onClick(() => {
      this.selectTemplate(template);
    })
  }

  /**
   * 获取模板图标
   */
  private getTemplateIcon(type: DiaryType): string {
    const icons: Record<DiaryType, string> = {
      [DiaryType.LOVE]: '❤️',
      [DiaryType.GROWTH]: '⚡',
      [DiaryType.SCHOOL]: '📚',
      [DiaryType.WORK]: '💼',
      [DiaryType.LIFE]: '☕',
      [DiaryType.TRAVEL]: '✈️',
      [DiaryType.CUSTOM]: '📝'
    };
    return icons[type] || '📝';
  }

  /**
   * 获取模板描述
   */
  private getTemplateDescription(type: DiaryType): string {
    const descriptions: Record<DiaryType, string> = {
      [DiaryType.LOVE]: '记录浪漫时光',
      [DiaryType.GROWTH]: '见证成长之路',
      [DiaryType.SCHOOL]: '珍藏学习回忆',
      [DiaryType.WORK]: '职场点滴记录',
      [DiaryType.LIFE]: '发现生活美好',
      [DiaryType.TRAVEL]: '探索世界的足迹',
      [DiaryType.CUSTOM]: '自定义你的风格'
    };
    return descriptions[type] || '';
  }
}
