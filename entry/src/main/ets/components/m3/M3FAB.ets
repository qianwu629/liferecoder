/**
 * Material 3 FAB (Floating Action Button) 组件
 * 符合 Material Design 3 规范的浮动操作按钮组件
 */

import { LightColorScheme } from '../../theme/ColorTokens';
import { ShapeUtils } from '../../theme/ShapeTokens';
import { M3Ripple } from './M3Ripple';

/**
 * FAB 尺寸
 */
export enum M3FABSize {
  /** 小型 FAB - 40x40 */
  Small = 'small',
  /** 标准 FAB - 56x56 */
  Medium = 'medium',
  /** 大型 FAB - 96x96 */
  Large = 'large'
}

/**
 * FAB 变体
 */
export enum M3FABVariant {
  /** 标准 FAB - 圆形，仅图标 */
  Standard = 'standard',
  /** 扩展 FAB - 椭圆形，图标+文字 */
  Extended = 'extended',
  /** 小型 FAB */
  Small = 'small'
}

/**
 * M3FAB 组件属性
 */
export interface M3FABProps {
  /** 图标 */
  icon: string | Resource;
  /** 文字（扩展 FAB 使用） */
  label?: string;
  /** FAB 尺寸 */
  size?: M3FABSize;
  /** 是否禁用 */
  disabled?: boolean;
  /** 背景颜色 */
  backgroundColor?: string;
  /** 图标/文字颜色 */
  contentColor?: string;
  /** 点击事件 */
  onClick?: () => void;
  /** 阴影级别 */
  elevation?: number;
}

/**
 * Material 3 FAB 组件
 */
@Component
export struct M3FAB {
  @Prop icon: string | Resource = '';
  @Prop label: string = '';
  @Prop size: M3FABSize = M3FABSize.Medium;
  @Prop disabled: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop contentColor: string = '';
  @Prop elevation: number = 3;

  @State isPressed: boolean = false;
  @State isExtended: boolean = false;

  private onClick?: () => void = undefined;

  /**
   * 获取 FAB 尺寸配置
   */
  private getSizeConfig() {
    switch (this.size) {
      case M3FABSize.Small:
        return {
          size: 40,
          iconSize: 20,
          cornerRadius: 12,
          padding: { left: 16, right: 16 }
        };
      case M3FABSize.Large:
        return {
          size: 96,
          iconSize: 36,
          cornerRadius: 28,
          padding: { left: 28, right: 28 }
        };
      case M3FABSize.Medium:
      default:
        return {
          size: 56,
          iconSize: 24,
          cornerRadius: 16,
          padding: { left: 20, right: 20 }
        };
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
    return LightColorScheme.primaryContainer;
  }

  /**
   * 获取内容颜色
   */
  private getContentColor(): string {
    if (this.contentColor) {
      return this.contentColor;
    }
    return LightColorScheme.onPrimaryContainer;
  }

  /**
   * 是否为扩展模式
   */
  private getIsExtended(): boolean {
    return this.label.length > 0;
  }

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        if (this.getIsExtended()) {
          // 扩展 FAB
          Row() {
            Image(this.icon)
              .width(this.getSizeConfig().iconSize)
              .height(this.getSizeConfig().iconSize)
              .fillColor(this.getContentColor())

            Text(this.label)
              .fontSize(16)
              .fontColor(this.getContentColor())
              .fontWeight(500)
              .margin({ left: 12 })
          }
          .width('100%')
          .height(56)
          .padding({ left: 20, right: 20 })
          .justifyContent(FlexAlign.Center)
        } else {
          // 标准 FAB
          Image(this.icon)
            .width(this.getSizeConfig().iconSize)
            .height(this.getSizeConfig().iconSize)
            .fillColor(this.getContentColor())
        }
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width(this.getIsExtended() ? 'auto' : this.getSizeConfig().size)
    .height(this.getSizeConfig().size)
    .minWidth(this.getIsExtended() ? 80 : this.getSizeConfig().size)
    .backgroundColor(this.getBackgroundColor())
    .borderRadius(this.getSizeConfig().cornerRadius)
    .shadow({
      radius: this.elevation * 3,
      color: 'rgba(0, 0, 0, 0.3)',
      offsetY: this.elevation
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
 * 大型 FAB
 * 更醒目的浮动操作按钮
 */
@Component
export struct M3LargeFAB {
  @Prop icon: string | Resource = '';
  @Prop label: string = '';
  @Prop disabled: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop contentColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        Column() {
          Image(this.icon)
            .width(36)
            .height(36)
            .fillColor(this.contentColor || LightColorScheme.onPrimaryContainer)

          if (this.label) {
            Text(this.label)
              .fontSize(14)
              .fontColor(this.contentColor || LightColorScheme.onPrimaryContainer)
              .fontWeight(500)
              .margin({ top: 8 })
          }
        }
        .padding({ left: 24, right: 24, top: 20, bottom: 20 })
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width(96)
    .height(96)
    .minWidth(96)
    .backgroundColor(this.backgroundColor || LightColorScheme.primaryContainer)
    .borderRadius(28)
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
 * 小型 FAB
 * 更紧凑的浮动操作按钮
 */
@Component
export struct M3SmallFAB {
  @Prop icon: string | Resource = '';
  @Prop disabled: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop contentColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        Image(this.icon)
          .width(20)
          .height(20)
          .fillColor(this.contentColor || LightColorScheme.onPrimaryContainer)
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width(40)
    .height(40)
    .backgroundColor(this.backgroundColor || LightColorScheme.primaryContainer)
    .borderRadius(12)
    .shadow({
      radius: 6,
      color: 'rgba(0, 0, 0, 0.25)',
      offsetY: 2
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
 * 扩展 FAB
 * 带文字标签的浮动操作按钮
 */
@Component
export struct M3ExtendedFAB {
  @Prop icon: string | Resource = '';
  @Prop label: string = '';
  @Prop disabled: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop contentColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;

  build() {
    M3Ripple({
      rippleColor: 'rgba(255, 255, 255, 0.3)',
      disabled: this.disabled,
      content: () => {
        Row() {
          Image(this.icon)
            .width(24)
            .height(24)
            .fillColor(this.contentColor || LightColorScheme.onPrimaryContainer)

          Text(this.label)
            .fontSize(16)
            .fontColor(this.contentColor || LightColorScheme.onPrimaryContainer)
            .fontWeight(500)
            .margin({ left: 12 })
        }
        .width('100%')
        .height(56)
        .padding({ left: 20, right: 20 })
      },
      onClick: () => {
        if (this.onClick && !this.disabled) {
          this.onClick();
        }
      }
    })
    .width('auto')
    .height(56)
    .minWidth(80)
    .backgroundColor(this.backgroundColor || LightColorScheme.primaryContainer)
    .borderRadius(16)
    .shadow({
      radius: 8,
      color: 'rgba(0, 0, 0, 0.3)',
      offsetY: 3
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
