/**
 * Material 3 Ripple 组件
 * 实现符合 Material Design 3 规范的水波纹点击效果
 */

/**
 * Ripple 状态
 */
interface RippleState {
  x: number;
  y: number;
  radius: number;
  opacity: number;
  active: boolean;
}

/**
 * M3Ripple 组件属性
 */
export interface M3RippleProps {
  /** 子组件 */
  content: () => void;
  /** 波纹颜色 */
  rippleColor?: string;
  /** 是否禁用 */
  disabled?: boolean;
  /** 点击事件 */
  onClick?: () => void;
}

/**
 * Material 3 Ripple 水波纹组件
 * @Component
 */
export struct M3Ripple {
  @Prop rippleColor: string = 'rgba(255, 255, 255, 0.3)';
  @Prop disabled: boolean = false;

  @State ripples: RippleState[] = [];

  private content?: () => void = undefined;
  private onClick?: () => void = undefined;

  /**
   * 处理点击事件
   */
  private handleClick(event: ClickEvent) {
    if (this.disabled) return;

    // 添加新的波纹
    const newRipple: RippleState = {
      x: event.x,
      y: event.y,
      radius: 0,
      opacity: 1,
      active: true
    };

    this.ripples.push(newRipple);

    // 启动波纹动画
    this.animateRipple(this.ripples.length - 1);

    // 触发点击回调
    if (this.onClick) {
      this.onClick();
    }
  }

  /**
   * 波纹动画
   */
  private animateRipple(index: number) {
    const ripple = this.ripples[index];
    if (!ripple) return;

    // 计算最大半径（对角线）
    const maxRadius = 300;

    animateTo({
      duration: 400,
      curve: Curve.EaseOut,
      onFinish: () => {
        // 移除波纹
        this.ripples.splice(index, 1);
      }
    }, () => {
      ripple.radius = maxRadius;
      ripple.opacity = 0;
    });
  }

  build() {
    Stack() {
      // 内容
      if (this.content) {
        this.content();
      }

      // 波纹层
      ForEach(this.ripples, (ripple: RippleState, index: number) => {
        Circle()
          .width(ripple.radius * 2)
          .height(ripple.radius * 2)
          .fill(this.rippleColor)
          .position({
            x: ripple.x - ripple.radius,
            y: ripple.y - ripple.radius
          })
          .opacity(ripple.opacity)
      })
    }
    .clip(true)
    .enabled(!this.disabled)
    .onClick((event: ClickEvent) => {
      this.handleClick(event);
    })
  }
}

/**
 * 带波纹效果的按钮装饰器
 */
export function withRipple<T extends new (...args: any[]) => any>(
  ComponentClass: T,
  rippleColor?: string
): T {
  return class extends ComponentClass {
    render() {
      return (
        M3Ripple({
          rippleColor: rippleColor || 'rgba(255, 255, 255, 0.3)',
          content: () => super.render()
        })
      );
    }
  } as T;
}

/**
 * Ripple 颜色预设
 */
export const RippleColors = {
  /** 主色调波纹 */
  primary: 'rgba(103, 80, 164, 0.3)',
  /** 次要色波纹 */
  secondary: 'rgba(98, 91, 113, 0.3)',
  /** 表面色波纹 */
  surface: 'rgba(255, 251, 254, 0.3)',
  /** 深色波纹 */
  dark: 'rgba(0, 0, 0, 0.2)',
  /** 亮色波纹 */
  light: 'rgba(255, 255, 255, 0.3)'
};
