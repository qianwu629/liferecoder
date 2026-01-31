/**
 * Material 3 创建页重构
 * 使用 Material 3 组件的日记创建页面
 * 符合 Material Design 3 规范
 */

import { Diary } from '../model/Diary';
import { DiaryType } from '../model/DiaryType';
import { createDiary } from '../model/Diary';
import { MediaItem, MediaType } from '../model/MediaItem';
import { Template } from '../model/TemplateTypes';
import { diaryService } from '../services/DiaryService';
import { mediaService } from '../services/MediaService';
import { templateService } from '../services/TemplateService';
import router from '@ohos.router';
import promptAction from '@ohos.promptAction';

// Material 3 组件
import { M3TopAppBar, M3TopAppBarVariant } from '../components/m3/M3TopAppBar';
import { M3TextField, M3TextFieldVariant } from '../components/m3/M3TextField';
import { M3TextArea, M3TextAreaVariant } from '../components/m3/M3TextArea';
import { M3Button, M3ButtonVariant } from '../components/m3/M3Button';
import { M3Chip, M3ChipType, M3ChipVariant, M3InputChip } from '../components/m3/M3Chip';
import { LightColorScheme } from '../theme/ColorTokens';
import { M3Duration, M3Easing } from '../utils/AnimationUtils';
import { Haptic } from '../utils/HapticUtils';

/**
 * 创建日记页面
 * Material 3 重构版本
 */
@Entry
@Component
struct CreatePage {
  @State diaryType: DiaryType = DiaryType.CUSTOM;
  @State title: string = '';
  @State content: string = '';
  @State tags: string[] = [];
  @State tagInput: string = '';
  @State mediaItems: MediaItem[] = [];
  @State isSaving: boolean = false;
  @State showMediaPicker: boolean = false;

  aboutToAppear(): void {
    // 获取传入的日记类型
    const params = router.getParams() as Record<string, Object>;
    if (params && params['diaryType']) {
      this.diaryType = params['diaryType'] as DiaryType;
    }
  }

  /**
   * 获取当前模板
   */
  private getTemplate(): Template {
    return templateService.getTemplate(this.diaryType);
  }

  /**
   * 保存日记
   */
  private async saveDiary(): Promise<void> {
    // 验证标题
    if (!this.title.trim()) {
      Haptic.warning();
      promptAction.showToast({ message: '请输入标题' });
      return;
    }

    // 验证内容
    if (!this.content.trim()) {
      Haptic.warning();
      promptAction.showToast({ message: '请输入日记内容' });
      return;
    }

    try {
      this.isSaving = true;

      // 创建日记对象
      const diary = createDiary(
        this.title.trim(),
        this.content.trim(),
        this.diaryType,
        [...this.tags],
        [...this.mediaItems]
      );

      // 保存到数据库
      await diaryService.saveDiary(diary);

      Haptic.success();
      promptAction.showToast({ message: '保存成功' });

      // 返回主页
      router.back();
    } catch (error) {
      console.error('[CreatePage] 保存失败:', error);
      Haptic.error();
      promptAction.showToast({ message: '保存失败，请重试' });
    } finally {
      this.isSaving = false;
    }
  }

  /**
   * 取消创建
   */
  private cancelCreate(): void {
    Haptic.cancel();
    router.back();
  }

  /**
   * 添加标签
   */
  private addTag(): void {
    const tag = this.tagInput.trim().replace(/^#/, ''); // 移除开头的#

    if (!tag) {
      return;
    }

    if (this.tags.includes(tag)) {
      Haptic.warning();
      promptAction.showToast({ message: '标签已存在' });
      return;
    }

    if (this.tags.length >= 10) {
      Haptic.warning();
      promptAction.showToast({ message: '最多添加10个标签' });
      return;
    }

    this.tags.push(tag);
    this.tagInput = '';
    Haptic.selection();
  }

  /**
   * 删除标签
   */
  private removeTag(index: number): void {
    Haptic.click();
    this.tags.splice(index, 1);
  }

  /**
   * 选择图片
   */
  private async selectImage(): Promise<void> {
    Haptic.click();
    // TODO: 实现图片选择
    promptAction.showToast({ message: '图片选择功能开发中' });
  }

  /**
   * 选择视频
   */
  private async selectVideo(): Promise<void> {
    Haptic.click();
    // TODO: 实现视频选择
    promptAction.showToast({ message: '视频选择功能开发中' });
  }

  /**
   * 选择音频
   */
  private async selectAudio(): Promise<void> {
    Haptic.click();
    // TODO: 实现音频选择/录制
    promptAction.showToast({ message: '音频选择功能开发中' });
  }

  /**
   * 删除媒体项
   */
  private removeMedia(index: number): void {
    Haptic.click();
    this.mediaItems.splice(index, 1);
  }

  /**
   * 获取媒体类型名称
   */
  private getMediaTypeName(type: MediaType): string {
    if (type === MediaType.IMAGE) return '图片';
    if (type === MediaType.VIDEO) return '视频';
    if (type === MediaType.AUDIO) return '音频';
    return '未知';
  }

  /**
   * 格式化文件大小
   */
  private formatFileSize(bytes: number): string {
    if (bytes < 1024) return `${bytes} B`;
    if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
    return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
  }

  build() {
    Column() {
      // Material 3 居中对齐应用栏
      this.TopAppBar();

      // 内容区域
      Scroll() {
        Column() {
          // 标题输入
          this.TitleInputSection();

          // 内容输入
          this.ContentInputSection();

          // 媒体选择栏
          this.MediaActionBar();

          // 媒体预览
          if (this.mediaItems.length > 0) {
            this.MediaPreviewSection();
          }

          // 标签输入
          this.TagInputSection();

          // 已选标签
          if (this.tags.length > 0) {
            this.TagsDisplaySection();
          }
        }
        .padding(16)
      }
      .layoutWeight(1)
      .scrollBar(BarState.Off)
    }
    .width('100%')
    .height('100%')
    .backgroundColor(this.getTemplate().backgroundColor)
  }

  /**
   * 顶部应用栏
   */
  @Builder TopAppBar() {
    Row() {
      // 取消按钮
      M3Button({
        label: '取消',
        variant: M3ButtonVariant.Text,
        onClick: () => {
          this.cancelCreate();
        }
      })

      Blank()

      // 模板名称
      Text(this.getTemplate().name)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(this.getTemplate().textColor)

      Blank()

      // 完成按钮
      if (this.isSaving) {
        LoadingProgress()
          .width(24)
          .height(24)
          .color(this.getTemplate().primaryColor)
      } else {
        M3Button({
          label: '完成',
          variant: M3ButtonVariant.Text,
          onClick: () => {
            this.saveDiary();
          }
        })
      }
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16, top: 12, bottom: 12 })
    .backgroundColor(Color.White)
  }

  /**
   * 标题输入区域
   */
  @Builder TitleInputSection() {
    M3TextField({
      placeholder: '请输入标题...',
      variant: M3TextFieldVariant.Outlined,
      label: '标题',
      maxLength: 50,
      showCounter: true,
      onValueChange: (value: string) => {
        this.title = value;
      }
    })
    .margin({ bottom: 16 })
  }

  /**
   * 内容输入区域
   */
  @Builder ContentInputSection() {
    M3TextArea({
      placeholder: '记录下今天的...',
      variant: M3TextAreaVariant.Outlined,
      label: '内容',
      minLines: 5,
      maxLines: 10,
      maxLength: 5000,
      showCounter: true,
      onValueChange: (value: string) => {
        this.content = value;
      }
    })
    .margin({ bottom: 16 })
  }

  /**
   * 媒体操作栏
   */
  @Builder MediaActionBar() {
    Row() {
      // 图片按钮
      Column() {
        Text('📷')
          .fontSize(24)
        Text('图片')
          .fontSize(12)
          .fontColor(LightColorScheme.onSurfaceVariant)
          .margin({ top: 4 })
      }
      .padding(12)
      .borderRadius(12)
      .backgroundColor(LightColorScheme.surfaceContainerHigh)
      .onClick(() => {
        this.selectImage();
      })

      Blank()

      // 视频按钮
      Column() {
        Text('🎥')
          .fontSize(24)
        Text('视频')
          .fontSize(12)
          .fontColor(LightColorScheme.onSurfaceVariant)
          .margin({ top: 4 })
      }
      .padding(12)
      .borderRadius(12)
      .backgroundColor(LightColorScheme.surfaceContainerHigh)
      .onClick(() => {
        this.selectVideo();
      })

      Blank()

      // 音频按钮
      Column() {
        Text('🎤')
          .fontSize(24)
        Text('音频')
          .fontSize(12)
          .fontColor(LightColorScheme.onSurfaceVariant)
          .margin({ top: 4 })
      }
      .padding(12)
      .borderRadius(12)
      .backgroundColor(LightColorScheme.surfaceContainerHigh)
      .onClick(() => {
        this.selectAudio();
      })
    }
    .width('100%')
    .justifyContent(FlexAlign.SpaceEvenly)
    .padding(12)
    .borderRadius(12)
    .backgroundColor(LightColorScheme.surface)
    .margin({ bottom: 16 })
    .shadow({
      radius: 4,
      color: 'rgba(0, 0, 0, 0.08)',
      offsetY: 1
    })
  }

  /**
   * 媒体预览区域
   */
  @Builder MediaPreviewSection() {
    Column() {
      ForEach(this.mediaItems, (media: MediaItem, index: number) => {
        Row() {
          // 媒体缩略图
          if (media.type === MediaType.IMAGE && media.thumbnailUri) {
            Image(media.thumbnailUri)
              .width(60)
              .height(60)
              .borderRadius(8)
              .objectFit(ImageFit.Cover)
          } else if (media.type === MediaType.VIDEO) {
            Text('🎥')
              .fontSize(24)
          } else if (media.type === MediaType.AUDIO) {
            Text('🎵')
              .fontSize(24)
          }

          // 媒体信息
          Column() {
            Text(this.getMediaTypeName(media.type))
              .fontSize(14)
              .fontColor(LightColorScheme.onSurface)
              .fontWeight(500)
              .margin({ bottom: 4 })

            if (media.size) {
              Text(this.formatFileSize(media.size))
                .fontSize(12)
                .fontColor(LightColorScheme.onSurfaceVariant)
            }
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
          .margin({ left: 12 })

          // 删除按钮
          M3Button({
            label: '×',
            variant: M3ButtonVariant.Text,
            onClick: () => {
              this.removeMedia(index);
            }
          })
        }
        .width('100%')
        .padding(12)
        .borderRadius(12)
        .backgroundColor(LightColorScheme.surface)
        .margin({ bottom: 8 })
        .shadow({
          radius: 2,
          color: 'rgba(0, 0, 0, 0.05)',
          offsetY: 1
        })
      })
    }
    .width('100%')
    .margin({ bottom: 16 })
  }

  /**
   * 标签输入区域
   */
  @Builder TagInputSection() {
    Row() {
      Text('#')
        .fontSize(20)
        .fontColor(this.getTemplate().primaryColor)

      M3TextField({
        placeholder: '添加标签',
        variant: M3TextFieldVariant.Outlined,
        onValueChange: (value: string) => {
          this.tagInput = value;
        }
      })
      .layoutWeight(1)
      .margin({ left: 8, right: 8 })

      M3Button({
        label: '添加',
        variant: M3ButtonVariant.Filled,
        onClick: () => {
          this.addTag();
        }
      })
    }
    .width('100%')
    .padding(12)
    .borderRadius(8)
    .backgroundColor(LightColorScheme.surface)
    .margin({ bottom: 16 })
    .shadow({
      radius: 2,
      color: 'rgba(0, 0, 0, 0.05)',
      offsetY: 1
    })
  }

  /**
   * 标签显示区域
   */
  @Builder TagsDisplaySection() {
    Flex({ wrap: FlexWrap.Wrap }) {
      ForEach(this.tags, (tag: string, index: number) => {
        M3Chip({
          label: `#${tag}`,
          type: M3ChipType.Input,
          variant: M3ChipVariant.Outlined,
          closable: true,
          onClose: () => {
            this.removeTag(index);
          }
        })
        .margin({ right: 8, bottom: 8 })
      })
    }
    .width('100%')
    .margin({ bottom: 16 })
  }
}
