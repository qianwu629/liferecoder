import { Diary, formatCreatedTime } from '../model/Diary';
import { DiaryType } from '../model/DiaryType';
import { MediaItem } from '../model/MediaItem';
import { MediaType } from '../model/MediaType';
import { templateService } from '../services/TemplateService';
import { Template } from '../model/TemplateTypes';

/**
 * 日记卡片组件属性
 */
export interface DiaryCardProps {
  diary: Diary;
  onItemClick?: (diary: Diary) => void;
  onItemLongPress?: (diary: Diary) => void;
  showFullContent?: boolean;
  index?: number;
}

/**
 * 日记卡片组件
 * 根据日记类型显示不同的视觉风格
 */
@Component
export struct DiaryCard {
  @Prop diary: Diary = {} as Diary;
  @Prop showFullContent: boolean = false;
  @Prop index: number = 0;
  @State isPressed: boolean = false;

  onItemClick?: (diary: Diary) => void;
  onItemLongPress?: (diary: Diary) => void;

  build() {
    Column() {
      this.CardHeader();
      this.CardContent();
      this.CardMedia();
      this.CardTags();
      this.CardFooter();
    }
    .width('100%')
    .borderRadius(this.template.cardStyle.borderRadius)
    .padding(16)
    .margin({ bottom: 12 })
    .linearGradient({
      direction: GradientDirection.Bottom,
      colors: [
        [this.template.cardStyle.backgroundGradientStart, 0.0],
        [this.template.cardStyle.backgroundGradientEnd, 1.0]
      ]
    })
    .border({
      width: this.template.cardStyle.borderWidth,
      color: this.template.cardStyle.borderColor
    })
    .shadow({
      radius: this.template.cardStyle.shadowRadius,
      color: this.template.cardStyle.shadowColor,
      offsetX: 0,
      offsetY: 2
    })
    .scale({ x: this.isPressed ? 0.98 : 1, y: this.isPressed ? 0.98 : 1 })
    .animation({
      duration: 150,
      curve: Curve.EaseInOut
    })
    .onClick(() => {
      if (this.onItemClick) {
        this.onItemClick(this.diary);
      }
    })
    .gesture(
      LongPressGesture({ repeat: false })
        .onAction(() => {
          if (this.onItemLongPress) {
            this.onItemLongPress(this.diary);
          }
        })
    )
  }

  /**
   * 获取模板配置
   */
  private get template(): Template {
    return templateService.getTemplate(this.diary.type);
  }

  /**
   * 卡片头部
   */
  @Builder CardHeader() {
    Row() {
      // 类型图标
      Text(this.getTypeIcon())
        .fontSize(20)
        .margin({ right: 8 })

      // 类型名称
      Text(this.template.name)
        .fontSize(12)
        .fontColor(this.template.secondaryColor)
        .fontWeight(600)
        .margin({ right: 12 })

      Blank()

      // 置顶标记
      if (this.diary.isPinned) {
        Text('📌')
          .fontSize(14)
      }
    }
    .width('100%')
    .margin({ bottom: 8 })
  }

  /**
   * 卡片内容
   */
  @Builder CardContent() {
    Column() {
      // 标题
      Text(this.diary.title)
        .fontSize(this.template.titleFontSize)
        .fontColor(this.template.textColor)
        .fontWeight(this.template.fontWeight as number)
        .maxLines(2)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .margin({ bottom: 8 })

      // 内容
      Text(this.diary.content)
        .fontSize(this.template.contentFontSize)
        .fontColor(this.template.textColor)
        .opacity(0.8)
        .maxLines(this.showFullContent ? undefined : 3)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .lineHeight(24)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .margin({ bottom: 12 })
  }

  /**
   * 媒体内容
   */
  @Builder CardMedia() {
    if (this.diary.mediaItems.length > 0) {
      Column() {
        if (this.diary.mediaItems.length === 1) {
          this.SingleMedia();
        } else {
          this.MediaGrid();
        }
      }
      .width('100%')
      .margin({ bottom: 12 })
    }
  }

  /**
   * 单个媒体
   */
  @Builder SingleMedia() {
    if (this.diary.mediaItems[0].type === MediaType.IMAGE) {
      Image(this.diary.mediaItems[0].uri)
        .width('100%')
        .height(200)
        .borderRadius(8)
        .objectFit(ImageFit.Cover)
    } else if (this.diary.mediaItems[0].type === MediaType.VIDEO) {
      Stack() {
        if (this.diary.mediaItems[0].thumbnailUri) {
          Image(this.diary.mediaItems[0].thumbnailUri)
            .width('100%')
            .height(200)
            .borderRadius(8)
            .objectFit(ImageFit.Cover)
        }

        // 播放按钮
        Column() {
          Text('▶')
            .fontSize(24)
            .fontColor(Color.White)
        }
        .width(50)
        .height(50)
        .borderRadius(25)
        .backgroundColor('rgba(0, 0, 0, 0.5)')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)

        // 时长
        if (this.diary.mediaItems[0].duration) {
          Text(this.formatDuration(this.diary.mediaItems[0].duration))
            .fontSize(12)
            .fontColor(Color.White)
            .padding({ left: 8, right: 8, top: 4, bottom: 4 })
            .borderRadius(4)
            .backgroundColor('rgba(0, 0, 0, 0.6)')
            .position({ x: '85%', y: '85%' })
        }
      }
      .width('100%')
      .height(200)
      .borderRadius(8)
      .clip(true)
    } else if (this.diary.mediaItems[0].type === MediaType.AUDIO) {
      Row() {
        Text('🎵')
          .fontSize(24)
          .margin({ right: 12 })

        Column() {
          Text('音频记录')
            .fontSize(14)
            .fontColor(this.template.textColor)

          if (this.diary.mediaItems[0].duration) {
            Text(this.formatDuration(this.diary.mediaItems[0].duration))
              .fontSize(12)
              .fontColor(this.template.textColor)
              .opacity(0.6)
          }
        }
        .alignItems(HorizontalAlign.Start)

        Blank()
      }
      .width('100%')
      .padding(12)
      .borderRadius(8)
      .backgroundColor('rgba(255, 255, 255, 0.3)')
    }
  }

  /**
   * 媒体网格
   */
  @Builder MediaGrid() {
    GridRow({
      columns: this.diary.mediaItems.length === 2 ? 2 : 3,
      gutter: 8
    }) {
      ForEach(this.diary.mediaItems.slice(0, 9), (media: MediaItem) => {
        GridCol() {
          if (media.type === MediaType.IMAGE) {
            Image(media.thumbnailUri || media.uri)
              .width('100%')
              .aspectRatio(1)
              .borderRadius(6)
              .objectFit(ImageFit.Cover)
          } else {
            Stack() {
              if (media.thumbnailUri) {
                Image(media.thumbnailUri)
                  .width('100%')
                  .aspectRatio(1)
                  .borderRadius(6)
                  .objectFit(ImageFit.Cover)
              }

              if (media.type === MediaType.VIDEO) {
                Text('▶')
                  .fontSize(16)
                  .fontColor(Color.White)
              } else if (media.type === MediaType.AUDIO) {
                Text('🎵')
                  .fontSize(16)
              }
            }
            .width('100%')
            .aspectRatio(1)
            .borderRadius(6)
            .backgroundColor('rgba(0, 0, 0, 0.1)')
          }
        }
      })
    }
    .width('100%')
  }

  /**
   * 标签
   */
  @Builder CardTags() {
    if (this.diary.tags.length > 0) {
      Flex({ wrap: FlexWrap.Wrap }) {
        ForEach(this.diary.tags.slice(0, 5), (tag: string) => {
          Text(`#${tag}`)
            .fontSize(12)
            .fontColor(this.template.primaryColor)
            .padding({ left: 8, right: 8, top: 4, bottom: 4 })
            .borderRadius(12)
            .backgroundColor('rgba(255, 255, 255, 0.5)')
            .margin({ right: 6, bottom: 6 })
        })
      }
      .width('100%')
      .margin({ bottom: 12 })
    }
  }

  /**
   * 卡片底部
   */
  @Builder CardFooter() {
    Row() {
      // 时间
      Text(formatCreatedTime(this.diary.createdAt))
        .fontSize(12)
        .fontColor(this.template.textColor)
        .opacity(0.5)

      Blank()

      // 媒体数量
      if (this.diary.mediaItems.length > 0) {
        Row() {
          if (this.getImageCount() > 0) {
            Text(`📷 ${this.getImageCount()}`)
              .fontSize(12)
              .fontColor(this.template.textColor)
              .opacity(0.6)
          }

          if (this.getVideoCount() > 0) {
            Text(` 🎥 ${this.getVideoCount()}`)
              .fontSize(12)
              .fontColor(this.template.textColor)
              .opacity(0.6)
          }

          if (this.getAudioCount() > 0) {
            Text(` 🎤 ${this.getAudioCount()}`)
              .fontSize(12)
              .fontColor(this.template.textColor)
              .opacity(0.6)
          }
        }
      }
    }
    .width('100%')
  }

  /**
   * 获取类型图标
   */
  private getTypeIcon(): string {
    let icons = new Map<DiaryType, string>();
    icons.set(DiaryType.LOVE, '❤️');
    icons.set(DiaryType.GROWTH, '⚡');
    icons.set(DiaryType.SCHOOL, '📚');
    icons.set(DiaryType.WORK, '💼');
    icons.set(DiaryType.LIFE, '☕');
    icons.set(DiaryType.TRAVEL, '✈️');
    icons.set(DiaryType.CUSTOM, '📝');
    return icons.get(this.diary.type) || '📝';
  }

  /**
   * 获取图片数量
   */
  private getImageCount(): number {
    return this.diary.mediaItems.filter(m => m.type === MediaType.IMAGE).length;
  }

  /**
   * 获取视频数量
   */
  private getVideoCount(): number {
    return this.diary.mediaItems.filter(m => m.type === MediaType.VIDEO).length;
  }

  /**
   * 获取音频数量
   */
  private getAudioCount(): number {
    return this.diary.mediaItems.filter(m => m.type === MediaType.AUDIO).length;
  }

  /**
   * 格式化时长
   */
  private formatDuration(seconds: number): string {
    let mins = Math.floor(seconds / 60);
    let secs = Math.floor(seconds % 60);
    return `${mins}:${secs.toString().padStart(2, '0')}`;
  }
}
