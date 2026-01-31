/**
 * Material 3 Snackbar 组件
 * 符合 Material Design 3 规范的消息提示组件
 */

import { M3CornerRadius, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';

/**
 * Snackbar 类型
 */
export enum M3SnackbarType {
  /** 默认提示 */
  Default = 'default',
  /** 成功提示 */
  Success = 'success',
  /** 错误提示 */
  Error = 'error',
  /** 警告提示 */
  Warning = 'warning',
  /** 信息提示 */
  Info = 'info'
}

/**
 * Snackbar 位置
 */
export enum M3SnackbarPosition {
  /** 顶部 */
  Top = 'top',
  /** 底部 */
  Bottom = 'bottom',
  /** 居中 */
  Center = 'center'
}

/**
 * Snackbar 配置
 */
export interface M3SnackbarConfig {
  /** 消息文字 */
  message: string;
  /** 类型 */
  type?: M3SnackbarType;
  /** 位置 */
  position?: M3SnackbarPosition;
  /** 显示时长 (ms) */
  duration?: number;
  /** 操作按钮文字 */
  actionText?: string;
  /** 操作按钮点击 */
  onAction?: () => void;
  /** 是否可关闭 */
  dismissible?: boolean;
  /** 图标 */
  icon?: string | Resource;
}

/**
 * Snackbar 管理器
 * 单例模式，管理全局 Snackbar
 */
class SnackbarManager {
  private static instance: SnackbarManager;
  private currentSnackbar: M3SnackbarConfig | null = null;
  private isShowing: boolean = false;

  private constructor() {}

  static getInstance(): SnackbarManager {
    if (!SnackbarManager.instance) {
      SnackbarManager.instance = new SnackbarManager();
    }
    return SnackbarManager.instance;
  }

  /**
   * 显示 Snackbar
   */
  show(config: M3SnackbarConfig): void {
    this.currentSnackbar = config;
    this.isShowing = true;
  }

  /**
   * 隐藏 Snackbar
   */
  hide(): void {
    this.isShowing = false;
  }

  /**
   * 获取当前 Snackbar
   */
  getCurrentSnackbar(): M3SnackbarConfig | null {
    return this.currentSnackbar;
  }

  /**
   * 是否正在显示
   */
  getIsShowing(): boolean {
    return this.isShowing;
  }

  /**
   * 显示成功消息
   */
  success(message: string, duration: number = 3000): void {
    this.show({
      message,
      type: M3SnackbarType.Success,
      duration
    });
  }

  /**
   * 显示错误消息
   */
  error(message: string, duration: number = 4000): void {
    this.show({
      message,
      type: M3SnackbarType.Error,
      duration
    });
  }

  /**
   * 显示警告消息
   */
  warning(message: string, duration: number = 3000): void {
    this.show({
      message,
      type: M3SnackbarType.Warning,
      duration
    });
  }

  /**
   * 显示信息消息
   */
  info(message: string, duration: number = 3000): void {
    this.show({
      message,
      type: M3SnackbarType.Info,
      duration
    });
  }
}

// 导出单例
export const snackbarManager = SnackbarManager.getInstance();

/**
 * Material 3 Snackbar 组件
 */
@Component
export struct M3Snackbar {
  @Prop config: M3SnackbarConfig = {
    message: '',
    type: M3SnackbarType.Default,
    position: M3SnackbarPosition.Bottom,
    duration: 3000
  };

  @State visible: boolean = false;
  @State offset: number = 100;

  private timer: number = -1;

  aboutToDisappear(): void {
    if (this.timer !== -1) {
      clearTimeout(this.timer);
    }
  }

  /**
   * 显示 Snackbar
   */
  show(config: M3SnackbarConfig): void {
    this.config = config;
    this.visible = true;
    this.offset = 0;

    // 自动隐藏
    if (this.timer !== -1) {
      clearTimeout(this.timer);
    }
    this.timer = setTimeout(() => {
      this.hide();
    }, this.config.duration || 3000);
  }

  /**
   * 隐藏 Snackbar
   */
  hide(): void {
    this.visible = false;
    this.offset = 100;

    if (this.timer !== -1) {
      clearTimeout(this.timer);
      this.timer = -1;
    }
  }

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    switch (this.config.type) {
      case M3SnackbarType.Success:
        return LightColorScheme.primaryContainer;
      case M3SnackbarType.Error:
        return LightColorScheme.errorContainer;
      case M3SnackbarType.Warning:
        return '#FFF3E0';
      case M3SnackbarType.Info:
        return LightColorScheme.surfaceContainerHigh;
      case M3SnackbarType.Default:
      default:
        return LightColorScheme.inverseSurface;
    }
  }

  /**
   * 获取文字颜色
   */
  private getTextColor(): string {
    switch (this.config.type) {
      case M3SnackbarType.Success:
        return LightColorScheme.onPrimaryContainer;
      case M3SnackbarType.Error:
        return LightColorScheme.onErrorContainer;
      case M3SnackbarType.Warning:
        return '#E65100';
      case M3SnackbarType.Info:
        return LightColorScheme.onSurface;
      case M3SnackbarType.Default:
      default:
        return LightColorScheme.inverseOnSurface;
    }
  }

  /**
   * 获取图标
   */
  private getIcon(): string | Resource | undefined {
    if (this.config.icon) {
      return this.config.icon;
    }
    switch (this.config.type) {
      case M3SnackbarType.Success:
        return 'common/check_icon.svg';
      case M3SnackbarType.Error:
        return 'common/error_icon.svg';
      case M3SnackbarType.Warning:
        return 'common/warning_icon.svg';
      case M3SnackbarType.Info:
        return 'common/info_icon.svg';
      default:
        return undefined;
    }
  }

  /**
   * 获取位置偏移
   */
  private getPositionOffset(): { x: number; y: number } {
    switch (this.config.position) {
      case M3SnackbarPosition.Top:
        return { x: 0, y: 0 };
      case M3SnackbarPosition.Center:
        return { x: 0, y: 0 };
      case M3SnackbarPosition.Bottom:
      default:
        return { x: 0, y: -16 };
    }
  }

  build() {
    if (this.visible) {
      Row() {
        // 图标
        if (this.getIcon()) {
          Image(this.getIcon()!)
            .width(24)
            .height(24)
            .fillColor(this.getTextColor())
            .margin({ right: 12 })
        }

        // 消息文字
        Text(this.config.message)
          .fontSize(14)
          .fontColor(this.getTextColor())
          .fontWeight(400)
          .layoutWeight(1)
          .maxLines(2)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        // 操作按钮
        if (this.config.actionText) {
          Button(this.config.actionText)
            .fontSize(14)
            .fontColor(this.getTextColor())
            .backgroundColor('#00000000')
            .height(32)
            .padding({ left: 12, right: 12 })
            .onClick(() => {
              this.hide();
              if (this.config.onAction) {
                this.config.onAction!();
              }
            })
            .margin({ left: 8 })
        }

        // 关闭按钮
        if (this.config.dismissible) {
          Image($r('app.media.ic_close'))
            .width(20)
            .height(20)
            .fillColor(this.getTextColor())
            .margin({ left: 8 })
            .onClick(() => {
              this.hide();
            })
        }
      }
      .width('90%')
      .maxWidth(560)
      .padding({ left: 16, right: 16, top: 14, bottom: 14 })
      .backgroundColor(this.getBackgroundColor())
      .borderRadius(ShapeUtils.getCornerShape('medium').cornerRadius)
      .shadow({
        radius: 8,
        color: 'rgba(0, 0, 0, 0.2)',
        offsetY: 3
      })
      .position({
        x: '5%',
        y: this.config.position === M3SnackbarPosition.Top ? 16 : 'auto'
      })
      .markAnchor({
        x: 0,
        y: this.config.position === M3SnackbarPosition.Bottom ? 1 : 0
      })
      .translate({
        x: 0,
        y: this.offset
      })
      .animation({
        duration: 300,
        curve: Curve.EaseOut
      })
    }
  }
}

/**
 * Toast 轻量提示组件
 */
@Component
export struct M3Toast {
  @Prop message: string = '';
  @Prop duration: number = 2000;

  @State visible: boolean = false;
  @State opacity: number = 0;

  private timer: number = -1;

  aboutToDisappear(): void {
    if (this.timer !== -1) {
      clearTimeout(this.timer);
    }
  }

  /**
   * 显示 Toast
   */
  show(message: string, duration: number = 2000): void {
    this.message = message;
    this.duration = duration;
    this.visible = true;
    this.opacity = 1;

    if (this.timer !== -1) {
      clearTimeout(this.timer);
    }
    this.timer = setTimeout(() => {
      this.hide();
    }, duration);
  }

  /**
   * 隐藏 Toast
   */
  hide(): void {
    this.opacity = 0;
    setTimeout(() => {
      this.visible = false;
    }, 300);
  }

  build() {
    if (this.visible) {
      Text(this.message)
        .fontSize(14)
        .fontColor(LightColorScheme.inverseOnSurface)
        .padding({ left: 16, right: 16, top: 10, bottom: 10 })
        .backgroundColor(LightColorScheme.inverseSurface)
        .borderRadius(ShapeUtils.getCornerShape('small').cornerRadius)
        .opacity(this.opacity)
        .animation({
          duration: 300,
          curve: Curve.EaseInOut
        })
    }
  }
}

/**
 * 便捷的全局方法
 */
export const Snackbar = {
  /**
   * 显示消息
   */
  show: (message: string, config?: Partial<M3SnackbarConfig>) => {
    snackbarManager.show({
      message,
      ...config
    });
  },

  /**
   * 显示成功消息
   */
  success: (message: string, duration?: number) => {
    snackbarManager.success(message, duration);
  },

  /**
   * 显示错误消息
   */
  error: (message: string, duration?: number) => {
    snackbarManager.error(message, duration);
  },

  /**
   * 显示警告消息
   */
  warning: (message: string, duration?: number) => {
    snackbarManager.warning(message, duration);
  },

  /**
   * 显示信息消息
   */
  info: (message: string, duration?: number) => {
    snackbarManager.info(message, duration);
  },

  /**
   * 隐藏消息
   */
  hide: () => {
    snackbarManager.hide();
  }
};
