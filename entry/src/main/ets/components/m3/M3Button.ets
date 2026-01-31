/**
 * Material 3 Button 组件
 * 符合 Material Design 3 规范的按钮组件
 */

import { M3CornerRadius, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';
import { M3Ripple } from './M3Ripple';
import { M3TextStyleKey, M3TextStyles } from '../../theme/TypeTokens';

/**
 * 按钮变体
 */
export enum M3ButtonVariant {
  /** 填充按钮 - 主要操作 */
  Filled = 'filled',
  /** 边框按钮 - 次要操作 */
  Outlined = 'outlined',
  /** 文本按钮 - 低强调操作 */
  Text = 'text',
  /** 升级按钮 - 重要强调 */
  Elevated = 'elevated',
  /** 色调按钮 - 中等强调 */
  Tonal = 'tonal'
}

/**
 * 按钮尺寸
 */
export enum M3ButtonSize {
  /** 小按钮 */
  Small = 'small',
  /** 中等按钮 */
  Medium = 'medium',
  /** 大按钮 */
  Large = 'large'
}

/**
 * M3Button 组件属性
 */
export interface M3ButtonProps {
  /** 按钮文字 */
  label: string;
  /** 按钮变体 */
  variant?: M3ButtonVariant;
  /** 按钮尺寸 */
  size?: M3ButtonSize;
  /** 是否禁用 */
  disabled?: boolean;
  /** 是否全宽 */
  fullWidth?: boolean;
  /** 图标 */
  icon?: string | Resource;
  /** 图标位置 */
  iconPosition?: 'leading' | 'trailing';
  /** 点击事件 */
  onClick?: () => void;
  /** 自定义文字颜色 */
  labelColor?: string;
  /** 自定义背景色 */
  backgroundColor?: string;
  /** 自定义边框色 */
  borderColor?: string;
}

/**
 * Material 3 Button 组件
 */
@Component
export struct M3Button {
  @Prop label: string = '';
  @Prop variant: M3ButtonVariant = M3ButtonVariant.Filled;
  @Prop size: M3ButtonSize = M3ButtonSize.Medium;
  @Prop disabled: boolean = false;
  @Prop fullWidth: boolean = false;
  @Prop icon: string | Resource = '';
  @Prop iconPosition: 'leading' | 'trailing' = 'leading';
  @Prop labelColor: string = '';
  @Prop backgroundColor: string = '';
  @Prop borderColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;

  /**
   * 获取按钮尺寸配置
   */
  private getSizeConfig() {
    switch (this.size) {
      case M3ButtonSize.Small:
        return {
          height: 32,
          padding: { left: 16, right: 16, top: 8, bottom: 8 },
          fontSize: 14,
          iconSize: 16
        };
      case M3ButtonSize.Large:
        return {
          height: 48,
          padding: { left: 24, right: 24, top: 12, bottom: 12 },
          fontSize: 16,
          iconSize: 24
        };
      case M3ButtonSize.Medium:
      default:
        return {
          height: 40,
          padding: { left: 24, right: 24, top: 10, bottom: 10 },
          fontSize: 14,
          iconSize: 20
        };
    }
  }

  /**
   * 获取文字颜色
   */
  private getLabelColor(): string {
    if (this.labelColor) {
      return this.labelColor;
    }
    if (this.disabled) {
      return LightColorScheme.onSurface;
    }
    switch (this.variant) {
      case M3ButtonVariant.Filled:
        return LightColorScheme.onPrimary;
      case M3ButtonVariant.Outlined:
      case M3ButtonVariant.Text:
      case M3ButtonVariant.Elevated:
        return LightColorScheme.primary;
      case M3ButtonVariant.Tonal:
        return LightColorScheme.onSecondaryContainer;
      default:
        return LightColorScheme.onPrimary;
    }
  }

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    if (this.disabled) {
      return 'rgba(255, 255, 255, 0.12)';
    }
    if (this.backgroundColor) {
      return this.backgroundColor;
    }
    switch (this.variant) {
      case M3ButtonVariant.Filled:
        return LightColorScheme.primary;
      case M3ButtonVariant.Tonal:
        return LightColorScheme.secondaryContainer;
      case M3ButtonVariant.Outlined:
      case M3ButtonVariant.Text:
        return '#00000000'; // 透明色
      case M3ButtonVariant.Elevated:
        return LightColorScheme.surfaceContainerLow;
      default:
        return LightColorScheme.primary;
    }
  }

  /**
   * 获取边框配置
   */
  private getBorder() {
    if (this.variant === M3ButtonVariant.Outlined) {
      return {
        width: 1,
        color: this.borderColor || LightColorScheme.outline
      };
    }
    return {
      width: 0,
      color: '#00000000' // 透明色
    };
  }

  /**
   * 获取圆角
   */
  private getCornerRadius(): number {
    return ShapeUtils.getCornerShape('full').cornerRadius;
  }

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        Row() {
          // 图标（前置）
          if (this.icon && this.iconPosition === 'leading') {
            this.IconContent();
          }

          // 文字
          Text(this.label)
            .fontSize(this.getSizeConfig().fontSize)
            .fontColor(this.getLabelColor())
            .fontWeight(500)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .layoutWeight(1)
            .textAlign(TextAlign.Center)

          // 图标（后置）
          if (this.icon && this.iconPosition === 'trailing') {
            this.IconContent();
          }
        }
        .width('100%')
        .height(this.getSizeConfig().height)
        .padding(this.getSizeConfig().padding)
        .justifyContent(FlexAlign.Center)
        .alignItems(VerticalAlign.Center)
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width(this.fullWidth ? '100%' : 'auto')
    .backgroundColor(this.getBackgroundColor())
    .borderRadius(this.getCornerRadius())
    .border({
      width: this.getBorder().width,
      color: this.getBorder().color
    })
    .shadow(this.variant === M3ButtonVariant.Elevated ? {
      radius: 8,
      color: 'rgba(0, 0, 0, 0.24)',
      offsetY: 2
    } : {})
    .scale({
      x: this.isPressed ? 0.97 : 1,
      y: this.isPressed ? 0.97 : 1
    })
    .opacity(this.disabled ? 0.38 : 1)
    .animation({
      duration: 100,
      curve: Curve.EaseInOut
    })
  }

  /**
   * 图标内容
   */
  @Builder IconContent() {
    Image(this.icon)
      .width(this.getSizeConfig().iconSize)
      .height(this.getSizeConfig().iconSize)
      .fillColor(this.getLabelColor())
      .margin({
        left: this.iconPosition === 'trailing' ? 8 : 0,
        right: this.iconPosition === 'leading' ? 8 : 0
      })
  }
}

/**
 * FAB (Floating Action Button) 浮动操作按钮
 */
@Component
export struct M3FAB {
  @Prop icon: string | Resource = '';
  @Prop label: string = '';
  @Prop size: 'medium' | 'large' | 'small' = 'medium';
  @Prop extended: boolean = false;
  @Prop disabled: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop iconColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;

  /**
   * 获取尺寸配置
   */
  private getSizeConfig() {
    switch (this.size) {
      case 'small':
        return {
          size: 40,
          iconSize: 20,
          cornerRadius: 12
        };
      case 'large':
        return {
          size: 96,
          iconSize: 36,
          cornerRadius: 28
        };
      case 'medium':
      default:
        return {
          size: 56,
          iconSize: 24,
          cornerRadius: 16
        };
    }
  }

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        if (this.extended) {
          Row() {
            Image(this.icon)
              .width(this.getSizeConfig().iconSize)
              .height(this.getSizeConfig().iconSize)
              .fillColor(this.iconColor || LightColorScheme.onPrimaryContainer)
              .margin({ right: 12 })

            Text(this.label)
              .fontSize(16)
              .fontColor(this.iconColor || LightColorScheme.onPrimaryContainer)
              .fontWeight(500)
          }
          .height(56)
          .padding({ left: 20, right: 20 })
          .justifyContent(FlexAlign.Center)
        } else {
          Image(this.icon)
            .width(this.getSizeConfig().iconSize)
            .height(this.getSizeConfig().iconSize)
            .fillColor(this.iconColor || LightColorScheme.onPrimaryContainer)
        }
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width(this.extended ? 'auto' : this.getSizeConfig().size)
    .height(this.getSizeConfig().size)
    .backgroundColor(this.backgroundColor || LightColorScheme.primaryContainer)
    .borderRadius(this.getSizeConfig().cornerRadius)
    .shadow({
      radius: 12,
      color: 'rgba(0, 0, 0, 0.3)',
      offsetY: 4
    })
    .scale({
      x: this.isPressed ? 0.95 : 1,
      y: this.isPressed ? 0.95 : 1
    })
    .opacity(this.disabled ? 0.38 : 1)
    .animation({
      duration: 150,
      curve: Curve.EaseInOut
    })
  }
}

/**
 * Icon Button 图标按钮
 */
@Component
export struct M3IconButton {
  @Prop icon: string | Resource = '';
  @Prop size: 'small' | 'medium' | 'large' = 'medium';
  @Prop disabled: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop iconColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;

  /**
   * 获取尺寸配置
   */
  private getSizeConfig() {
    switch (this.size) {
      case 'small':
        return {
          size: 32,
          iconSize: 18
        };
      case 'large':
        return {
          size: 56,
          iconSize: 28
        };
      case 'medium':
      default:
        return {
          size: 40,
          iconSize: 24
        };
    }
  }

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        Image(this.icon)
          .width(this.getSizeConfig().iconSize)
          .height(this.getSizeConfig().iconSize)
          .fillColor(this.iconColor || LightColorScheme.onSurfaceVariant)
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width(this.getSizeConfig().size)
    .height(this.getSizeConfig().size)
    .backgroundColor(this.backgroundColor || '#00000000') // 透明色
    .borderRadius(this.getSizeConfig().size / 2)
    .scale({
      x: this.isPressed ? 0.92 : 1,
      y: this.isPressed ? 0.92 : 1
    })
    .opacity(this.disabled ? 0.38 : 1)
    .animation({
      duration: 100,
      curve: Curve.EaseInOut
    })
  }
}
