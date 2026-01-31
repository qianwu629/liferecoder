/**
 * Material 3 TextField 组件
 * 符合 Material Design 3 规范的文本输入框组件
 */

import { M3CornerRadius, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';
import { M3TextStyles } from '../../theme/TypeTokens';

/**
 * 输入框变体
 */
export enum M3TextFieldVariant {
  /** 填充样式 - 有背景色 */
  Filled = 'filled',
  /** 边框样式 - 有边框 */
  Outlined = 'outlined'
}

/**
 * M3TextField 组件属性
 */
export interface M3TextFieldProps {
  /** 占位文字 */
  placeholder?: string;
  /** 输入框变体 */
  variant?: M3TextFieldVariant;
  /** 标签 */
  label?: string;
  /** 是否禁用 */
  disabled?: boolean;
  /** 是否只读 */
  readOnly?: boolean;
  /** 最大长度 */
  maxLength?: number;
  /** 输入类型 */
  inputType?: InputType;
  /** 是否显示字符计数 */
  showCounter?: boolean;
  /** 前缀图标 */
  leadingIcon?: string | Resource;
  /** 后缀图标 */
  trailingIcon?: string | Resource;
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
  /** 后缀图标点击 */
  onTrailingIconClick?: () => void;
}

/**
 * Material 3 TextField 组件
 */
@Component
export struct M3TextField {
  @Prop placeholder: string = '';
  @Prop variant: M3TextFieldVariant = M3TextFieldVariant.Outlined;
  @Prop label: string = '';
  @Prop disabled: boolean = false;
  @Prop readOnly: boolean = false;
  @Prop maxLength: number = 0;
  @Prop inputType: InputType = InputType.Normal;
  @Prop showCounter: boolean = false;
  @Prop leadingIcon: string | Resource = '';
  @Prop trailingIcon: string | Resource = '';
  @Prop helperText: string = '';
  @Prop errorText: string = '';
  @Prop hasError: boolean = false;

  @State value: string = '';
  @State isFocused: boolean = false;
  @State labelFloat: boolean = false;

  private onValueChange?: (value: string) => void = undefined;
  private onFocusChange?: (isFocused: boolean) => void = undefined;
  private onTrailingIconClick?: () => void = undefined;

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
    if (this.variant === M3TextFieldVariant.Filled) {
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
   * 是否应该浮动标签
   */
  private shouldLabelFloat(): boolean {
    return this.isFocused || this.value.length > 0 || this.placeholder.length > 0;
  }

  /**
   * 处理值变化
   */
  private handleValueChange(newValue: string) {
    if (this.maxLength > 0 && newValue.length > this.maxLength) {
      newValue = newValue.substring(0, this.maxLength);
    }
    this.value = newValue;
    if (this.onValueChange) {
      this.onValueChange(newValue);
    }
  }

  build() {
    Column() {
      // 输入框容器
      Stack() {
        // 标签（浮动）
        if (this.label) {
          Text(this.label)
            .fontSize(this.shouldLabelFloat() ? 12 : 16)
            .fontColor(this.getLabelColor())
            .fontWeight(400)
            .position({
              x: this.variant === M3TextFieldVariant.Filled ? 16 : 12,
              y: this.shouldLabelFloat() ? 0 : '50%'
            })
            .translate({
              y: this.shouldLabelFloat() ? -8 : 0
            })
            .backgroundColor(this.variant === M3TextFieldVariant.Filled ? this.getBackgroundColor() : LightColorScheme.background)
            .padding({ left: 4, right: 4 })
            .zIndex(1)
        }

        // 输入框
        Row() {
          // 前缀图标
          if (this.leadingIcon) {
            Image(this.leadingIcon)
              .width(24)
              .height(24)
              .fillColor(this.getTextColor())
              .margin({ right: 12 })
          }

          // 文本输入
          TextInput({
            placeholder: !this.label ? this.placeholder : '',
            text: this.value
          })
            .layoutWeight(1)
            .height(56)
            .fontSize(16)
            .fontColor(this.getTextColor())
            .placeholderColor(LightColorScheme.onSurfaceVariant)
            .backgroundColor('#00000000')
            .type(this.inputType)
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

          // 后缀图标
          if (this.trailingIcon) {
            Image(this.trailingIcon)
              .width(24)
              .height(24)
              .fillColor(this.getTextColor())
              .margin({ left: 12 })
              .onClick(() => {
                if (this.onTrailingIconClick) {
                  this.onTrailingIconClick();
                }
              })
          }
        }
        .width('100%')
        .height(56)
        .padding({
          left: this.variant === M3TextFieldVariant.Filled ? 16 : 12,
          right: this.variant === M3TextFieldVariant.Filled ? 16 : 12
        })
      }
      .width('100%')
      .height(56)
      .backgroundColor(this.getBackgroundColor())
      .borderRadius(this.getCornerRadius())
      .border({
        width: this.variant === M3TextFieldVariant.Outlined ? 1 : 0,
        color: this.getBorderColor()
      })
      .clip(true)
      .animation({
        duration: 200,
        curve: Curve.EaseInOut
      })

      // 辅助/错误文字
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
 * SearchBar 搜索栏组件
 */
@Component
export struct M3SearchBar {
  @Prop placeholder: string = '搜索...';
  @Prop disabled: boolean = false;
  @Prop leadingIcon: string | Resource = '';
  @Prop trailingIcon: string | Resource = '';

  @State value: string = '';
  @State isFocused: boolean = false;

  private onValueChange?: (value: string) => void = undefined;
  private onTrailingIconClick?: () => void = undefined;

  build() {
    Row() {
      // 前缀图标
      Image(this.leadingIcon || 'common/search_icon.svg')
        .width(24)
        .height(24)
        .fillColor(LightColorScheme.onSurfaceVariant)
        .margin({ right: 12 })

      // 搜索输入
      TextInput({
        placeholder: this.placeholder,
        text: this.value
      })
        .layoutWeight(1)
        .height(48)
        .fontSize(16)
        .fontColor(LightColorScheme.onSurface)
        .placeholderColor(LightColorScheme.onSurfaceVariant)
        .backgroundColor('#00000000')
        .border({})
        .enabled(!this.disabled)
        .onChange((newValue: string) => {
          this.value = newValue;
          if (this.onValueChange) {
            this.onValueChange(newValue);
          }
        })
        .onFocus(() => {
          this.isFocused = true;
        })
        .onBlur(() => {
          this.isFocused = false;
        })

      // 清除按钮
      if (this.value.length > 0) {
        Image(this.trailingIcon || 'common/close_icon.svg')
          .width(20)
          .height(20)
          .fillColor(LightColorScheme.onSurfaceVariant)
          .margin({ left: 8 })
          .onClick(() => {
            this.value = '';
            if (this.onValueChange) {
              this.onValueChange('');
            }
            if (this.onTrailingIconClick) {
              this.onTrailingIconClick();
            }
          })
      }
    }
    .width('100%')
    .height(56)
    .padding({ left: 16, right: 16 })
    .backgroundColor(LightColorScheme.surfaceContainerHigh)
    .borderRadius(28)
    .shadow({
      radius: this.isFocused ? 8 : 4,
      color: 'rgba(0, 0, 0, 0.15)',
      offsetY: 2
    })
    .opacity(this.disabled ? 0.38 : 1)
    .animation({
      duration: 200,
      curve: Curve.EaseInOut
    })
  }
}
