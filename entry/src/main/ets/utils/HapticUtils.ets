/**
 * 触觉反馈工具类
 * 提供符合 Material Design 3 规范的触觉反馈效果
 */

import vibrator from '@ohos.vibrator';

/**
 * 触觉反馈强度定义
 */
export enum HapticIntensity {
  /** 轻触 - 用于轻量级反馈 */
  Light = 'light',
  /** 中等 - 用于常规反馈 */
  Medium = 'medium',
  /** 重触 - 用于强调反馈 */
  Heavy = 'heavy',
  /** 微触 - 用于细微反馈 */
  Micro = 'micro'
}

/**
 * 触觉反馈类型定义
 */
export enum HapticType {
  /** 点击反馈 */
  Click = 'click',
  /** 长按反馈 */
  LongPress = 'longPress',
  /** 成功反馈 */
  Success = 'success',
  /** 警告反馈 */
  Warning = 'warning',
  /** 错误反馈 */
  Error = 'error',
  /** 选择反馈 */
  Selection = 'selection',
  /** 滑动反馈 */
  Scroll = 'scroll',
  /** 拖拽反馈 */
  Drag = 'drag',
  /** 确认反馈 */
  Confirm = 'confirm',
  /** 取消反馈 */
  Cancel = 'cancel'
}

/**
 * 震动时长配置 (单位: ms)
 */
export const VibrationDuration = {
  /** 微触 - 5ms */
  Micro: 5,
  /** 轻触 - 10ms */
  Light: 10,
  /** 短触 - 20ms */
  Short: 20,
  /** 中等 - 30ms */
  Medium: 30,
  /** 长 - 50ms */
  Long: 50,
  /** 超长 - 100ms */
  ExtraLong: 100
};

/**
 * 震动模式配置
 */
export const VibrationPatterns = {
  /** 单次短触 */
  singleTap: [VibrationDuration.Short],
  /** 双击 */
  doubleTap: [VibrationDuration.Short, 50, VibrationDuration.Short],
  /** 成功 - 三次短震动 */
  success: [VibrationDuration.Short, 50, VibrationDuration.Short, 50, VibrationDuration.Short],
  /** 错误 - 长震动 */
  error: [VibrationDuration.ExtraLong],
  /** 警告 - 中等震动 */
  warning: [VibrationDuration.Medium, 50, VibrationDuration.Medium],
  /** 确认 - 短+中 */
  confirm: [VibrationDuration.Short, 30, VibrationDuration.Medium],
  /** 取消 - 长震动 */
  cancel: [VibrationDuration.Long],
  /** 选择 - 短震动 */
  selection: [VibrationDuration.Light],
  /** 滚动边界 - 轻震动 */
  scrollEdge: [VibrationDuration.Micro],
  /** 长按 - 渐强震动 */
  longPress: [VibrationDuration.Medium, VibrationDuration.Medium]
};

/**
 * 触觉反馈管理器
 * 单例模式，管理全局触觉反馈
 */
class HapticManager {
  private static instance: HapticManager;
  private enabled: boolean = true;
  private intensity: HapticIntensity = HapticIntensity.Medium;

  private constructor() {}

  static getInstance(): HapticManager {
    if (!HapticManager.instance) {
      HapticManager.instance = new HapticManager();
    }
    return HapticManager.instance;
  }

  /**
   * 设置是否启用触觉反馈
   */
  setEnabled(enabled: boolean): void {
    this.enabled = enabled;
  }

  /**
   * 获取是否启用
   */
  isEnabled(): boolean {
    return this.enabled;
  }

  /**
   * 设置反馈强度
   */
  setIntensity(intensity: HapticIntensity): void {
    this.intensity = intensity;
  }

  /**
   * 获取反馈强度
   */
  getIntensity(): HapticIntensity {
    return this.intensity;
  }

  /**
   * 执行震动
   */
  private vibrate(duration: number): void {
    if (!this.enabled) {
      return;
    }

    try {
      // 根据强度调整震动时长
      const adjustedDuration = this.adjustDurationByIntensity(duration);
      vibrator.startVibration({
        type: 'time',
        duration: adjustedDuration
      }, {
        usage: 'touch'
      });
    } catch (error) {
      console.warn('[HapticManager] Vibration failed:', error);
    }
  }

  /**
   * 执行震动模式
   */
  private vibratePattern(pattern: number[]): void {
    if (!this.enabled) {
      return;
    }

    try {
      // 根据强度调整震动模式
      const adjustedPattern = this.adjustPatternByIntensity(pattern);
      vibrator.startVibration({
        type: 'preset',
        effectId: 'haptic.clock.tick',
        count: 1
      }, {
        usage: 'touch'
      });
    } catch (error) {
      console.warn('[HapticManager] Pattern vibration failed:', error);
      // 降级为简单震动
      if (pattern.length > 0) {
        this.vibrate(pattern[0]);
      }
    }
  }

  /**
   * 根据强度调整震动时长
   */
  private adjustDurationByIntensity(duration: number): number {
    switch (this.intensity) {
      case HapticIntensity.Light:
        return Math.floor(duration * 0.7);
      case HapticIntensity.Heavy:
        return Math.floor(duration * 1.3);
      case HapticIntensity.Micro:
        return Math.floor(duration * 0.5);
      case HapticIntensity.Medium:
      default:
        return duration;
    }
  }

  /**
   * 根据强度调整震动模式
   */
  private adjustPatternByIntensity(pattern: number[]): number[] {
    const intensityMultiplier = {
      [HapticIntensity.Light]: 0.7,
      [HapticIntensity.Medium]: 1.0,
      [HapticIntensity.Heavy]: 1.3,
      [HapticIntensity.Micro]: 0.5
    };

    const multiplier = intensityMultiplier[this.intensity] || 1.0;
    return pattern.map(duration => Math.floor(duration * multiplier));
  }
}

// 导出单例
export const hapticManager = HapticManager.getInstance();

/**
 * 触觉反馈工具类
 * 提供便捷的触觉反馈方法
 */
export class HapticUtils {
  /**
   * 点击反馈
   */
  static click(): void {
    hapticManager['vibrate'](VibrationDuration.Short);
  }

  /**
   * 长按反馈
   */
  static longPress(): void {
    hapticManager['vibratePattern'](VibrationPatterns.longPress);
  }

  /**
   * 成功反馈
   */
  static success(): void {
    hapticManager['vibratePattern'](VibrationPatterns.success);
  }

  /**
   * 错误反馈
   */
  static error(): void {
    hapticManager['vibratePattern'](VibrationPatterns.error);
  }

  /**
   * 警告反馈
   */
  static warning(): void {
    hapticManager['vibratePattern'](VibrationPatterns.warning);
  }

  /**
   * 选择反馈
   */
  static selection(): void {
    hapticManager['vibratePattern'](VibrationPatterns.selection);
  }

  /**
   * 滚动反馈
   */
  static scroll(): void {
    hapticManager['vibrate'](VibrationDuration.Micro);
  }

  /**
   * 滚动边界反馈
   */
  static scrollEdge(): void {
    hapticManager['vibratePattern'](VibrationPatterns.scrollEdge);
  }

  /**
   * 拖拽反馈
   */
  static drag(): void {
    hapticManager['vibrate'](VibrationDuration.Light);
  }

  /**
   * 确认反馈
   */
  static confirm(): void {
    hapticManager['vibratePattern'](VibrationPatterns.confirm);
  }

  /**
   * 取消反馈
   */
  static cancel(): void {
    hapticManager['vibratePattern'](VibrationPatterns.cancel);
  }

  /**
   * 自定义震动
   */
  static custom(duration: number): void {
    hapticManager['vibrate'](duration);
  }

  /**
   * 自定义震动模式
   */
  static customPattern(pattern: number[]): void {
    hapticManager['vibratePattern'](pattern);
  }

  /**
   * 根据类型触发反馈
   */
  static trigger(type: HapticType): void {
    switch (type) {
      case HapticType.Click:
        HapticUtils.click();
        break;
      case HapticType.LongPress:
        HapticUtils.longPress();
        break;
      case HapticType.Success:
        HapticUtils.success();
        break;
      case HapticType.Error:
        HapticUtils.error();
        break;
      case HapticType.Warning:
        HapticUtils.warning();
        break;
      case HapticType.Selection:
        HapticUtils.selection();
        break;
      case HapticType.Scroll:
        HapticUtils.scroll();
        break;
      case HapticType.Drag:
        HapticUtils.drag();
        break;
      case HapticType.Confirm:
        HapticUtils.confirm();
        break;
      case HapticType.Cancel:
        HapticUtils.cancel();
        break;
      default:
        HapticUtils.click();
    }
  }
}

/**
 * 便捷的全局方法
 */
export const Haptic = {
  /** 点击 */
  click: () => HapticUtils.click(),
  /** 长按 */
  longPress: () => HapticUtils.longPress(),
  /** 成功 */
  success: () => HapticUtils.success(),
  /** 错误 */
  error: () => HapticUtils.error(),
  /** 警告 */
  warning: () => HapticUtils.warning(),
  /** 选择 */
  selection: () => HapticUtils.selection(),
  /** 滚动 */
  scroll: () => HapticUtils.scroll(),
  /** 滚动边界 */
  scrollEdge: () => HapticUtils.scrollEdge(),
  /** 拖拽 */
  drag: () => HapticUtils.drag(),
  /** 确认 */
  confirm: () => HapticUtils.confirm(),
  /** 取消 */
  cancel: () => HapticUtils.cancel(),
  /** 触发 */
  trigger: (type: HapticType) => HapticUtils.trigger(type)
};

/**
 * 组件触觉反馈装饰器
 * 用于为组件添加触觉反馈
 */
export function withHapticFeedback<T extends new (...args: any[]) => any>(
  ComponentClass: T,
  feedbackType: HapticType = HapticType.Click
): T {
  return class extends ComponentClass {
    handleClick(...args: any[]) {
      Haptic.trigger(feedbackType);
      if (super.handleClick) {
        super.handleClick(...args);
      }
    }
  } as T;
}

/**
 * 触觉反馈配置
 */
export interface HapticConfig {
  /** 是否启用 */
  enabled?: boolean;
  /** 反馈强度 */
  intensity?: HapticIntensity;
  /** 反馈类型 */
  type?: HapticType;
  /** 自定义震动时长 */
  duration?: number;
  /** 自定义震动模式 */
  pattern?: number[];
}

/**
 * 应用触觉反馈配置
 */
export function applyHapticConfig(config: HapticConfig): void {
  if (config.enabled !== undefined) {
    hapticManager.setEnabled(config.enabled);
  }
  if (config.intensity !== undefined) {
    hapticManager.setIntensity(config.intensity);
  }
}
