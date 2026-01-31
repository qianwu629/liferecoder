/**
 * Material 3 TextArea 组件
 * 符合 Material Design 3 规范的多行文本输入组件
 */

import { M3CornerRadius, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';

/**
 * TextArea 变体
 */
export enum M3TextAreaVariant {
  /** 填充样式 - 有背景色 */
  Filled = 'filled',
  /** 边框样式 - 有边框 */
  Outlined = 'outlined'
}

/**
 * M3TextArea 组件属性
 */
export interface M3TextAreaProps {
  /** 占位文字 */
  placeholder?: string;
  /** 输入框变体 */
  variant?: M3TextAreaVariant;
  /** 标签 */
  label?: string;
  /** 是否禁用 */
  disabled?: boolean;
  /** 是否只读 */
  readOnly?: boolean;
  /** 最小行数 */
  minLines?: number;
  /** 最大行数 */
  maxLines?: number;
  /** 最大长度 */
  maxLength?: number;
  /** 是否显示字符计数 */
  showCounter?: boolean;
  /** 辅助文字 */
  helperText?: string;
  /** 错误文字 */
  errorText?: string;
  /** 是否有错误 */
  hasError?: boolean;
  /** 值变化回调 */
  onValueChange?: (value: string) => void;
  /** 焦点变化回调 */
  onFocusChange?: (isFocused: boolean) => void;
}

/**
 * Material 3 TextArea 组件
 */
@Component
export struct M3TextArea {
  @Prop placeholder: string = '';
  @Prop variant: M3TextAreaVariant = M3TextAreaVariant.Outlined;
  @Prop label: string = '';
  @Prop disabled: boolean = false;
  @Prop readOnly: boolean = false;
  @Prop minLines: number = 1;
  @Prop maxLines: number = 5;
  @Prop maxLength: number = 0;
  @Prop showCounter: boolean = false;
  @Prop helperText: string = '';
  @Prop errorText: string = '';
  @Prop hasError: boolean = false;

  @State value: string = '';
  @State isFocused: boolean = false;
  @State lineCount: number = 1;

  private onValueChange?: (value: string) => void = undefined;
  private onFocusChange?: (isFocused: boolean) => void = undefined;

  /**
   * 获取边框颜色
   */
  private getBorderColor(): string {
    if (this.hasError || this.errorText) {
      return LightColorScheme.error;
    }
    if (this.isFocused) {
      return LightColorScheme.primary;
    }
    return LightColorScheme.outline;
  }

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    if (this.variant === M3TextAreaVariant.Filled) {
      if (this.disabled) {
        return 'rgba(255, 255, 255, 0.04)';
      }
      return LightColorScheme.surfaceContainerHigh;
    }
    return '#00000000';
  }

  /**
   * 获取文字颜色
   */
  private getTextColor(): string {
    if (this.disabled) {
      return LightColorScheme.onSurface;
    }
    return LightColorScheme.onSurface;
  }

  /**
   * 获取标签颜色
   */
  private getLabelColor(): string {
    if (this.hasError || this.errorText) {
      return LightColorScheme.error;
    }
    if (this.isFocused) {
      return LightColorScheme.primary;
    }
    return LightColorScheme.onSurfaceVariant;
  }

  /**
   * 获取圆角
   */
  private getCornerRadius(): number {
    return ShapeUtils.getCornerShape('small').cornerRadius;
  }

  /**
   * 获取计算高度
   */
  private getTextAreaHeight(): number {
    const lineHeight = 24;
    const topPadding = 24;
    const bottomPadding = 16;
    return Math.min(Math.max(this.minLines, this.lineCount), this.maxLines) * lineHeight + topPadding + bottomPadding;
  }

  /**
   * 处理值变化
   */
  private handleValueChange(newValue: string) {
    if (this.maxLength > 0 && newValue.length > this.maxLength) {
      newValue = newValue.substring(0, this.maxLength);
    }
    this.value = newValue;

    // 计算行数
    const lines = newValue.split('\n').length;
    this.lineCount = Math.max(lines, this.minLines);

    if (this.onValueChange) {
      this.onValueChange(newValue);
    }
  }

  build() {
    Column() {
      // 标签
      if (this.label) {
        Text(this.label)
          .fontSize(12)
          .fontColor(this.getLabelColor())
          .fontWeight(400)
          .margin({ bottom: 8, left: 16 })
      }

      // 输入框容器
      Stack() {
        // 文本区域
        TextArea({
          placeholder: this.placeholder,
          text: this.value
        })
          .width('100%')
          .height(this.getTextAreaHeight())
          .fontSize(16)
          .fontColor(this.getTextColor())
          .placeholderColor(LightColorScheme.onSurfaceVariant)
          .backgroundColor('#00000000')
          .enabled(!this.disabled)
          .maxLength(this.maxLength > 0 ? this.maxLength : 999999)
          .border({})
          .onChange((value: string) => {
            this.handleValueChange(value);
          })
          .onFocus(() => {
            this.isFocused = true;
            if (this.onFocusChange) {
              this.onFocusChange(true);
            }
          })
          .onBlur(() => {
            this.isFocused = false;
            if (this.onFocusChange) {
              this.onFocusChange(false);
            }
          })
          .padding({ left: 16, right: 16, top: 24, bottom: 16 })
      }
      .width('100%')
      .minHeight(this.getTextAreaHeight())
      .backgroundColor(this.getBackgroundColor())
      .borderRadius(this.getCornerRadius())
      .border({
        width: this.variant === M3TextAreaVariant.Outlined ? 1 : 0,
        color: this.getBorderColor()
      })
      .clip(true)
      .animation({
        duration: 200,
        curve: Curve.EaseInOut
      })

      // 辅助/错误文字和计数
      Row() {
        // 辅助文字或错误文字
        if (this.hasError || this.errorText) {
          Text(this.errorText)
            .fontSize(12)
            .fontColor(LightColorScheme.error)
            .layoutWeight(1)
        } else if (this.helperText) {
          Text(this.helperText)
            .fontSize(12)
            .fontColor(LightColorScheme.onSurfaceVariant)
            .layoutWeight(1)
        }

        // 字符计数
        if (this.showCounter && this.maxLength > 0) {
          Text(`${this.value.length}/${this.maxLength}`)
            .fontSize(12)
            .fontColor(
              this.value.length > this.maxLength
                ? LightColorScheme.error
                : LightColorScheme.onSurfaceVariant
            )
        }
      }
      .width('100%')
      .padding({ top: 4, left: 16, right: 16 })
    }
    .width('100%')
    .opacity(this.disabled ? 0.38 : 1)
  }
}

/**
 * 带自动调整高度的 TextArea
 * 根据内容自动调整高度
 */
@Component
export struct M3AutoTextArea {
  @Prop placeholder: string = '';
  @Prop disabled: boolean = false;
  @Prop minHeight: number = 120;
  @Prop maxHeight: number = 300;
  @Prop maxLength: number = 0;

  @State value: string = '';
  @State currentHeight: number = 0;

  private onValueChange?: (value: string) => void = undefined;

  /**
   * 计算内容高度
   */
  private calculateHeight(): number {
    // 简单估算：每行约24px + padding
    const lines = Math.max(1, this.value.split('\n').length);
    const contentHeight = lines * 24 + 40; // 上下padding
    return Math.max(this.minHeight, Math.min(this.maxHeight, contentHeight));
  }

  build() {
    Column() {
      TextArea({
        placeholder: this.placeholder,
        text: this.value
      })
        .width('100%')
        .height(this.calculateHeight())
        .fontSize(16)
        .fontColor(LightColorScheme.onSurface)
        .placeholderColor(LightColorScheme.onSurfaceVariant)
        .backgroundColor(LightColorScheme.surfaceContainerHigh)
        .borderRadius(ShapeUtils.getCornerShape('small').cornerRadius)
        .enabled(!this.disabled)
        .maxLength(this.maxLength > 0 ? this.maxLength : 999999)
        .border({})
        .onChange((newValue: string) => {
          if (this.maxLength > 0 && newValue.length > this.maxLength) {
            newValue = newValue.substring(0, this.maxLength);
          }
          this.value = newValue;
          if (this.onValueChange) {
            this.onValueChange(newValue);
          }
        })
        .padding({ left: 16, right: 16, top: 16, bottom: 16 })
        .animation({
          duration: 200,
          curve: Curve.EaseInOut
        })
    }
    .width('100%')
    .opacity(this.disabled ? 0.38 : 1)
  }
}
