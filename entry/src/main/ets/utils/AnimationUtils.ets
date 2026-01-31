/**
 * Material 3 动画工具类
 * 提供符合 Material Design 3 规范的标准动画配置
 */

/**
 * 动画时长定义 (Material 3 Motion Duration)
 */
export const M3Duration = {
  /** 极短 - 50ms */
  ExtraShort: 50,
  /** 短 - 100ms */
  Short: 100,
  /** 中短 - 150ms */
  MediumShort: 150,
  /** 中等 - 200ms */
  Medium: 200,
  /** 中长 - 250ms */
  MediumLong: 250,
  /** 长 - 300ms */
  Long: 300,
  /** 超长 - 400ms */
  ExtraLong: 400,
  /** 极长 - 500ms */
  VeryLong: 500
};

/**
 * 动画曲线定义 (Material 3 Motion Easing)
 */
export const M3Easing = {
  /** 标准 - 用于常规动画 */
  Standard: Curve.EaseInOut,
  /** 强调 - 用于强调性动画 */
  Emphasized: Curve.FastOutSlowIn,
  /** 减速 - 用于进入动画 */
  Decelerated: Curve.EaseOut,
  /** 加速 - 用于退出动画 */
  Accelerated: Curve.EaseIn,
  /** 线性 - 用于持续性动画 */
  Linear: Curve.Linear
};

/**
 * 页面过渡动画配置
 */
export const PageTransitions = {
  /** 淡入 */
  fadeIn: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Standard,
    opacity: { from: 0, to: 1 }
  },
  /** 淡出 */
  fadeOut: {
    duration: M3Duration.Long,
    curve: M3Easing.Standard,
    opacity: { from: 1, to: 0 }
  },
  /** 进入 - 从下方滑入 */
  enterFromBottom: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Emphasized,
    opacity: { from: 0, to: 1 },
    translate: { from: { y: 50 }, to: { y: 0 } }
  },
  /** 退出 - 向下方滑出 */
  exitToBottom: {
    duration: M3Duration.Long,
    curve: M3Easing.Standard,
    opacity: { from: 1, to: 0 },
    translate: { from: { y: 0 }, to: { y: 50 } }
  },
  /** 进入 - 从右侧滑入 */
  enterFromRight: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Emphasized,
    opacity: { from: 0, to: 1 },
    translate: { from: { x: 100 }, to: { x: 0 } }
  },
  /** 退出 - 向左侧滑出 */
  exitToLeft: {
    duration: M3Duration.Long,
    curve: M3Easing.Standard,
    opacity: { from: 1, to: 0 },
    translate: { from: { x: 0 }, to: { x: -100 } }
  },
  /** 共享轴 - 纵向 */
  sharedAxisZ: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Emphasized,
    scale: { from: 0.9, to: 1 },
    opacity: { from: 0, to: 1 }
  },
  /** 共享轴 - 横向 */
  sharedAxisX: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Emphasized,
    translate: { from: { x: 50 }, to: { x: 0 } },
    opacity: { from: 0, to: 1 }
  }
};

/**
 * 列表项动画配置
 */
export const ListItemAnimations = {
  /** 进入动画 */
  enter: {
    duration: M3Duration.Medium,
    curve: M3Easing.Decelerated,
    scale: { from: 0.9, to: 1 },
    opacity: { from: 0, to: 1 },
    translate: { from: { y: 30 }, to: { y: 0 } }
  },
  /** 点击反馈 */
  press: {
    duration: M3Duration.ExtraShort,
    curve: M3Easing.Standard,
    scale: { to: 0.97 }
  },
  /** 释放反馈 */
  release: {
    duration: M3Duration.Short,
    curve: M3Easing.Standard,
    scale: { to: 1 }
  },
  /** 长按反馈 */
  longPress: {
    duration: M3Duration.Short,
    curve: M3Easing.Standard,
    scale: { to: 0.95 }
  }
};

/**
 * 级联延迟配置
 * 用于列表项的依次出现动画
 */
export const StaggerDelays = {
  /** 极快 - 每项延迟 30ms */
  ExtraFast: 30,
  /** 快速 - 每项延迟 50ms */
  Fast: 50,
  /** 中等 - 每项延迟 75ms */
  Medium: 75,
  /** 慢速 - 每项延迟 100ms */
  Slow: 100
};

/**
 * FAB 动画配置
 */
export const FABAnimations = {
  /** 展开 */
  expand: {
    duration: M3Duration.Long,
    curve: M3Easing.Emphasized,
    scale: { from: 0, to: 1 },
    opacity: { from: 0, to: 1 },
    rotate: { from: 180, to: 0 }
  },
  /** 收起 */
  collapse: {
    duration: M3Duration.Medium,
    curve: M3Easing.Standard,
    scale: { to: 0 },
    opacity: { to: 0 }
  },
  /** 悬停 */
  hover: {
    duration: M3Duration.Short,
    curve: M3Easing.Standard,
    scale: { to: 1.05 }
  }
};

/**
 * 对话框动画配置
 */
export const DialogAnimations = {
  /** 进入 */
  enter: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Emphasized,
    scale: { from: 0.9, to: 1 },
    opacity: { from: 0, to: 1 }
  },
  /** 退出 */
  exit: {
    duration: M3Duration.Medium,
    curve: M3Easing.Standard,
    scale: { to: 0.95 },
    opacity: { to: 0 }
  }
};

/**
 * Ripple 动画配置
 */
export const RippleAnimations = {
  /** 波纹扩散 */
  spread: {
    duration: M3Duration.ExtraLong,
    curve: M3Easing.Decelerated,
    radius: { to: 300 },
    opacity: { from: 0.3, to: 0 }
  }
};

/**
 * 动画工具类
 */
export class AnimationUtils {
  /**
   * 创建淡入动画配置
   */
  static createFadeIn(duration: number = M3Duration.Medium): AnimateParam {
    return {
      duration: duration,
      curve: M3Easing.Standard
    };
  }

  /**
   * 创建淡出动画配置
   */
  static createFadeOut(duration: number = M3Duration.Medium): AnimateParam {
    return {
      duration: duration,
      curve: M3Easing.Standard
    };
  }

  /**
   * 创建滑入动画配置
   */
  static createSlideIn(
    fromY: number = 50,
    duration: number = M3Duration.ExtraLong
  ): AnimateParam {
    return {
      duration: duration,
      curve: M3Easing.Decelerated
    };
  }

  /**
   * 创建缩放动画配置
   */
  static createScale(
    fromScale: number = 0.9,
    toScale: number = 1,
    duration: number = M3Duration.Medium
  ): AnimateParam {
    return {
      duration: duration,
      curve: M3Easing.Standard
    };
  }

  /**
   * 创建级联动画延迟
   */
  static createStaggerDelay(
    index: number,
    delay: number = StaggerDelays.Fast
  ): AnimateParam {
    return {
      duration: M3Duration.Medium,
      curve: M3Easing.Decelerated,
      delay: index * delay
    };
  }

  /**
   * 创建弹簧动画配置
   */
  static createSpring(
    stiffness: number = 200,
    damping: number = 20
  ): AnimateParam {
    return {
      duration: M3Duration.Long,
      curve: M3Easing.Emphasized
    };
  }

  /**
   * 执行动画
   */
  static animate(
    callback: () => void,
    duration: number = M3Duration.Medium,
    curve: Curve = M3Easing.Standard,
    onFinish?: () => void
  ): void {
    animateTo(
      {
        duration: duration,
        curve: curve,
        onFinish: onFinish
      },
      callback
    );
  }

  /**
   * 执行并行动画
   */
  static animateParallel(
    animations: Array<() => void>,
    duration: number = M3Duration.Medium
  ): void {
    animations.forEach(anim => {
      AnimationUtils.animate(anim, duration);
    });
  }

  /**
   * 执行序列动画
   */
  static async animateSequence(
    animations: Array<() => void>,
    duration: number = M3Duration.Medium
  ): Promise<void> {
    for (const anim of animations) {
      await new Promise<void>(resolve => {
        animateTo(
          {
            duration: duration,
            curve: M3Easing.Standard,
            onFinish: () => resolve()
          },
          anim
        );
      });
    }
  }
}

/**
 * 组件动画装饰器
 * 简化常用动画的应用
 */
export class ComponentAnimator {
  /**
   * 为列表项添加进入动画
   */
  static listItemEnter(
    index: number,
    delay: number = StaggerDelays.Fast
  ): AnimateParam {
    return {
      duration: M3Duration.Medium,
      curve: M3Easing.Decelerated,
      delay: index * delay,
      onFinish: () => {
        // 动画完成回调
      }
    };
  }

  /**
   * 为卡片添加点击动画
   */
  static cardPress(): AnimateParam {
    return {
      duration: M3Duration.ExtraShort,
      curve: M3Easing.Standard
    };
  }

  /**
   * 为 FAB 添加展开动画
   */
  static fabExpand(): AnimateParam {
    return {
      duration: M3Duration.Long,
      curve: M3Easing.Emphasized
    };
  }
}

/**
 * 布局过渡动画
 */
export const LayoutTransitions = {
  /** 尺寸变化 */
  sizeChange: {
    duration: M3Duration.Medium,
    curve: M3Easing.Standard
  },
  /** 位置变化 */
  positionChange: {
    duration: M3Duration.Medium,
    curve: M3Easing.Standard
  }
};

/**
 * 数值动画工具
 */
export class ValueAnimator {
  /**
   * 从 0 到目标值的动画
   */
  static animateToValue(
    targetValue: number,
    duration: number = M3Duration.Medium,
    onUpdate?: (value: number) => void
  ): void {
    let currentValue = 0;
    const steps = 60; // 60fps
    const stepDuration = duration / steps;
    const stepValue = targetValue / steps;

    const interval = setInterval(() => {
      currentValue += stepValue;
      if (currentValue >= targetValue) {
        currentValue = targetValue;
        clearInterval(interval);
      }
      if (onUpdate) {
        onUpdate(currentValue);
      }
    }, stepDuration);
  }

  /**
   * 颜色过渡动画
   */
  static animateColor(
    fromColor: string,
    toColor: string,
    duration: number = M3Duration.Medium,
    onUpdate?: (color: string) => void
  ): void {
    // 简化的颜色过渡实现
    const steps = 60;
    let currentStep = 0;

    const interval = setInterval(() => {
      currentStep++;
      const ratio = currentStep / steps;
      // TODO: 实现颜色混合
      if (currentStep >= steps) {
        clearInterval(interval);
        if (onUpdate) {
          onUpdate(toColor);
        }
      }
    }, duration / steps);
  }
}
