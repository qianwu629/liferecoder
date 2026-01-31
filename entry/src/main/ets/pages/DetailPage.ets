import { Diary } from '../model/Diary';
import { DiaryType } from '../model/DiaryType';
import { formatFullTime } from '../model/Diary';
import { MediaItem, MediaType } from '../model/MediaItem';
import { Template } from '../model/TemplateTypes';
import { diaryService } from '../services/DiaryService';
import { mediaService } from '../services/MediaService';
import { templateService } from '../services/TemplateService';
import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

/**
 * 日记详情页面
 */
@Entry
@Component
struct DetailPage {
  @State diary: Diary | null = null;
  @State isEditing: boolean = false;
  @State isDeleting: boolean = false;
  @State diaryId: string = '';

  aboutToAppear(): void {
    // 获取传入的日记ID
    const params = router.getParams() as Record<string, Object>;
    if (params && params['diaryId']) {
      this.diaryId = params['diaryId'] as string;
      this.loadDiary();
    }
  }

  /**
   * 加载日记
   */
  private async loadDiary(): Promise<void> {
    try {
      this.diary = await diaryService.getDiaryById(this.diaryId);

      if (!this.diary) {
        promptAction.showToast({ message: '日记不存在' });
        router.back();
      }
    } catch (error) {
      console.error('[DetailPage] 加载日记失败:', error);
      promptAction.showToast({ message: '加载失败' });
    }
  }

  /**
   * 返回上一页
   */
  private goBack(): void {
    router.back();
  }

  /**
   * 编辑日记
   */
  private editDiary(): void {
    if (!this.diary) return;

    router.pushUrl({
      url: 'pages/CreatePage',
      params: {
        diaryId: this.diary.id,
        isEdit: true
      }
    });
  }

  /**
   * 删除日记
   */
  private async deleteDiary(): Promise<void> {
    if (!this.diary) return;

    try {
      this.isDeleting = true;

      // 删除媒体文件
      for (const media of this.diary.mediaItems) {
        await mediaService.deleteMediaItem(this.diary.id, media);
      }

      // 删除日记数据
      await diaryService.deleteDiary(this.diary.id);

      promptAction.showToast({ message: '删除成功' });

      // 返回主页
      router.replaceUrl({
        url: 'pages/HomePage'
      });
    } catch (error) {
      console.error('[DetailPage] 删除失败:', error);
      promptAction.showToast({ message: '删除失败' });
    } finally {
      this.isDeleting = false;
    }
  }

  /**
   * 显示删除确认对话框
   */
  private showDeleteDialog(): void {
    // TODO: 使用 AlertDialog 组件显示确认对话框
    // 目前先直接删除
    this.deleteDiary();
  }

  build() {
    Column() {
      if (this.diary) {
        this.Content();
      } else {
        this.LoadingView();
      }
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#F5F5F5')
  }

  /**
   * 获取当前模板
   */
  private getCurrentTemplate(): Template | null {
    return this.diary ? templateService.getTemplate(this.diary.type) : null;
  }

  /**
   * 内容区域
   */
  @Builder Content() {
    Column() {
      // 顶部栏
      this.TopBar();

      // 滚动内容
      Scroll() {
        Column() {
          // 类型标签和时间
          this.Header();

          // 标题
          this.Title();

          // 内容
          this.ContentText();

          // 媒体网格
          if (this.diary && this.diary.mediaItems.length > 0) {
            this.MediaGrid();
          }

          // 标签
          if (this.diary && this.diary.tags.length > 0) {
            this.Tags();
          }

          // 底部间距
          Row().height(80)
        }
        .padding(16)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
  }

  /**
   * 加载视图
   */
  @Builder LoadingView() {
    Column() {
      LoadingProgress()
        .width(50)
        .height(50)
        .color('#3B82F6')

      Text('加载中...')
        .fontSize(14)
        .fontColor('#999999')
        .margin({ top: 16 })
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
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
          .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.textColor : '#333333')
      }
      .type(ButtonType.Circle)
      .backgroundColor(Color.Transparent)
      .width(40)
      .height(40)
      .onClick(() => {
        this.goBack();
      })

      Blank()

      // 编辑按钮
      Button('编辑')
        .fontSize(16)
        .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.primaryColor : '#3B82F6')
        .backgroundColor(Color.Transparent)
        .onClick(() => {
          this.editDiary();
        })

      // 删除按钮
      if (this.isDeleting) {
        LoadingProgress()
          .width(24)
          .height(24)
          .color('#FF4444')
      } else {
        Button('删除')
          .fontSize(16)
          .fontColor('#FF4444')
          .backgroundColor(Color.Transparent)
          .onClick(() => {
            this.showDeleteDialog();
          })
      }
    }
    .width('100%')
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.backgroundColor : Color.White)
  }

  /**
   * 头部信息
   */
  @Builder Header() {
    Row() {
      // 类型图标
      Text(this.getTypeIcon())
        .fontSize(20)
        .margin({ right: 8 })

      // 类型名称
      Text(this.getCurrentTemplate() ? this.getCurrentTemplate()!.name : '')
        .fontSize(14)
        .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.secondaryColor : '#666666')
        .fontWeight(600)

      Blank()

      // 创建时间
      if (this.diary) {
        Text(formatFullTime(this.diary.createdAt))
          .fontSize(12)
          .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.textColor : '#999999')
          .opacity(0.6)
      }
    }
    .width('100%')
    .margin({ bottom: 16 })
  }

  /**
   * 标题
   */
  @Builder Title() {
    Text(this.diary ? this.diary.title : '')
      .fontSize(24)
      .fontWeight(FontWeight.Bold)
      .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.textColor : '#333333')
      .width('100%')
      .margin({ bottom: 16 })
  }

  /**
   * 正文内容
   */
  @Builder ContentText() {
    Text(this.diary ? this.diary.content : '')
      .fontSize(16)
      .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.textColor : '#333333')
      .lineHeight(28)
      .width('100%')
      .margin({ bottom: 20 })
  }

  /**
   * 媒体网格
   */
  @Builder MediaGrid() {
    GridRow({
      columns: (this.diary ? this.diary.mediaItems.length : 0) === 1 ? 1 : ((this.diary ? this.diary.mediaItems.length : 0) === 2 ? 2 : 3),
      gutter: 8
    }) {
      if (this.diary) {
        ForEach(this.diary.mediaItems, (media: MediaItem) => {
          GridCol() {
            this.MediaItem(media);
          }
        })
      }
    }
    .width('100%')
    .margin({ bottom: 20 })
  }

  /**
   * 媒体项
   */
  @Builder MediaItem(media: MediaItem) {
    if (media.type === MediaType.IMAGE) {
      Image(media.uri)
        .width('100%')
        .aspectRatio(1)
        .borderRadius(8)
        .objectFit(ImageFit.Cover)
    } else if (media.type === MediaType.VIDEO) {
      Stack() {
        if (media.thumbnailUri) {
          Image(media.thumbnailUri)
            .width('100%')
            .aspectRatio(1)
            .borderRadius(8)
            .objectFit(ImageFit.Cover)
        }

        Column() {
          Text('▶')
            .fontSize(24)
            .fontColor(Color.White)
        }
        .width(60)
        .height(60)
        .borderRadius(30)
        .backgroundColor('rgba(0, 0, 0, 0.5)')
        .justifyContent(FlexAlign.Center)
        .alignItems(HorizontalAlign.Center)
      }
      .width('100%')
      .aspectRatio(1)
      .borderRadius(8)
      .clip(true)
    } else if (media.type === MediaType.AUDIO) {
      Row() {
        Text('🎵')
          .fontSize(32)
          .margin({ right: 16 })

        Column() {
          Text('音频记录')
            .fontSize(16)
            .fontColor('#333333')

          if (media.duration) {
            Text(this.formatDuration(media.duration))
              .fontSize(14)
              .fontColor('#999999')
              .margin({ top: 4 })
          }
        }
        .alignItems(HorizontalAlign.Start)
      }
      .width('100%')
      .padding(16)
      .borderRadius(8)
      .backgroundColor('#F0F0F0')
    }
  }

  /**
   * 标签
   */
  @Builder Tags() {
    Flex({ wrap: FlexWrap.Wrap }) {
      if (this.diary) {
        ForEach(this.diary.tags, (tag: string) => {
          Text(`#${tag}`)
            .fontSize(14)
            .fontColor(this.getCurrentTemplate() ? this.getCurrentTemplate()!.primaryColor : '#3B82F6')
            .padding({ left: 12, right: 12, top: 6, bottom: 6 })
            .borderRadius(16)
            .backgroundColor('rgba(255, 255, 255, 0.5)')
            .margin({ right: 8, bottom: 8 })
        })
      }
    }
    .width('100%')
  }

  /**
   * 获取类型图标
   */
  private getTypeIcon(): string {
    if (!this.diary) return '📝';

    const icons: Record<DiaryType, string> = {
      [DiaryType.LOVE]: '❤️',
      [DiaryType.GROWTH]: '⚡',
      [DiaryType.SCHOOL]: '📚',
      [DiaryType.WORK]: '💼',
      [DiaryType.LIFE]: '☕',
      [DiaryType.TRAVEL]: '✈️',
      [DiaryType.CUSTOM]: '📝'
    };
    return icons[this.diary.type] || '📝';
  }

  /**
   * 格式化时长
   */
  private formatDuration(seconds: number): string {
    const mins = Math.floor(seconds / 60);
    const secs = Math.floor(seconds % 60);
    return `${mins}:${secs.toString().padStart(2, '0')}`;
  }
}
