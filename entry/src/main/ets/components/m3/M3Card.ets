/**
 * Material 3 Card 组件
 * 符合 Material Design 3 规范的卡片容器组件
 */

import { M3ElevationLevel, ElevationUtils, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';

/**
 * 卡片变体
 */
export enum M3CardVariant {
  /** 标准卡片 - 无边框，轻微阴影 */
  Standard = 'standard',
  /** 边框卡片 - 有边框，无阴影 */
  Outlined = 'outlined',
  /** 抬起卡片 - 明显阴影 */
  Elevated = 'elevated',
  /** 填充卡片 - 使用主题色填充 */
  Filled = 'filled'
}

/**
 * M3Card 组件属性
 */
export interface M3CardProps {
  /** 卡片变体 */
  variant?: M3CardVariant;
  /** 点击事件 */
  onClick?: () => void;
  /** 长按事件 */
  onLongPress?: () => void;
  /** 是否可点击 */
  clickable?: boolean;
  /** 自定义背景色 */
  backgroundColor?: string;
  /** 自定义内容区域 */
  content: () => void;
  /** 自定义圆角 */
  cornerRadius?: number;
  /** 自定义 Elevation */
  elevation?: M3ElevationLevel;
  /** 内边距 */
  padding?: number | { top?: number; bottom?: number; left?: number; right?: number };
}

/**
 * Material 3 Card 组件
 */
@Component
export struct M3Card {
  @Prop variant: M3CardVariant = M3CardVariant.Standard;
  @Prop clickable: boolean = false;
  @Prop backgroundColor: string = '';
  @Prop cornerRadius: number = 0;
  @Prop elevation: M3ElevationLevel = M3ElevationLevel.Level1;
  @Prop padding: number | { top?: number; bottom?: number; left?: number; right?: number } = 16;

  @State isPressed: boolean = false;
  @State isHovered: boolean = false;

  private content?: () => void = undefined;
  private onClick?: () => void = undefined;
  private onLongPress?: () => void = undefined;

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    if (this.backgroundColor) {
      return this.backgroundColor;
    }

    const colors = LightColorScheme;
    switch (this.variant) {
      case M3CardVariant.Filled:
        return colors.surfaceContainerHigh;
      case M3CardVariant.Outlined:
      case M3CardVariant.Standard:
      case M3CardVariant.Elevated:
        return '#00000000'; // 透明色
      default:
        return colors.surface;
    }
  }

  /**
   * 获取边框配置
   */
  private getBorder() {
    if (this.variant === M3CardVariant.Outlined) {
      return {
        width: 1,
        color: LightColorScheme.outline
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
    if (this.cornerRadius > 0) {
      return this.cornerRadius;
    }
    return ShapeUtils.getCornerShape('large').cornerRadius;
  }

  /**
   * 获取 Elevation
   */
  private getCurrentElevation(): M3ElevationLevel {
    if (this.variant === M3CardVariant.Outlined) {
      return M3ElevationLevel.Level0;
    }
    if (this.variant === M3CardVariant.Elevated) {
      return M3ElevationLevel.Level2;
    }
    return this.elevation;
  }

  /**
   * 获取内边距
   */
  private getPadding() {
    if (typeof this.padding === 'number') {
      return {
        top: this.padding,
        bottom: this.padding,
        left: this.padding,
        right: this.padding
      };
    }
    return {
      top: this.padding.top ?? 16,
      bottom: this.padding.bottom ?? 16,
      left: this.padding.left ?? 16,
      right: this.padding.right ?? 16
    };
  }

  /**
   * 获取阴影配置
   */
  private getShadowConfig() {
    const elevation = this.getCurrentElevation();
    const shadow = ElevationUtils.createShadow(elevation, false);
    return {
      radius: shadow.radius,
      color: shadow.color,
      offsetX: shadow.offsetX,
      offsetY: shadow.offsetY
    };
  }

  build() {
    Column() {
      if (this.content) {
        this.content();
      }
    }
    .width('100%')
    .backgroundColor(this.getBackgroundColor())
    .borderRadius(this.getCornerRadius())
    .border({
      width: this.getBorder().width,
      color: this.getBorder().color
    })
    .shadow(this.getShadowConfig())
    .padding(this.getPadding())
    .scale({
      x: this.isPressed ? 0.98 : 1,
      y: this.isPressed ? 0.98 : 1
    })
    .animation({
      duration: 150,
      curve: Curve.EaseInOut
    })
    .enabled(this.clickable)
    .onClick(() => {
      if (this.onClick) {
        this.onClick();
      }
    })
    .gesture(
      LongPressGesture({ repeat: false })
        .onAction(() => {
          if (this.onLongPress) {
            this.onLongPress();
          }
        })
    )
  }
}

/**
 * 便捷的 M3Card 构建器
 */
export class M3CardBuilder {
  private props: Partial<M3CardProps> = {
    variant: M3CardVariant.Standard,
    clickable: false,
    padding: 16
  };

  /**
   * 设置变体
   */
  setVariant(variant: M3CardVariant): M3CardBuilder {
    this.props.variant = variant;
    return this;
  }

  /**
   * 设置点击事件
   */
  onClick(callback: () => void): M3CardBuilder {
    this.props.onClick = callback;
    this.props.clickable = true;
    return this;
  }

  /**
   * 设置长按事件
   */
  onLongPress(callback: () => void): M3CardBuilder {
    this.props.onLongPress = callback;
    return this;
  }

  /**
   * 设置背景色
   */
  setBackgroundColor(color: string): M3CardBuilder {
    this.props.backgroundColor = color;
    return this;
  }

  /**
   * 设置圆角
   */
  setCornerRadius(radius: number): M3CardBuilder {
    this.props.cornerRadius = radius;
    return this;
  }

  /**
   * 设置 Elevation
   */
  setElevation(level: M3ElevationLevel): M3CardBuilder {
    this.props.elevation = level;
    return this;
  }

  /**
   * 设置内边距
   */
  setPadding(padding: number | { top?: number; bottom?: number; left?: number; right?: number }): M3CardBuilder {
    this.props.padding = padding;
    return this;
  }

  /**
   * 构建卡片
   */
  build(content: () => void): M3CardProps {
    return {
      ...this.props,
      content
    } as M3CardProps;
  }
}
