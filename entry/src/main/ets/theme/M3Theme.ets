/**
 * Material 3 主题系统
 * 统一的主题管理入口，提供完整的设计令牌访问
 */

import { DiaryType } from '../model/DiaryType';
import {
  M3ColorScheme,
  LightColorScheme,
  DarkColorScheme,
  DiaryTypeColorScheme,
  DiaryTypeColors,
  ColorUtils,
  AlphaValues
} from './ColorTokens';
import {
  M3TextStyles,
  M3TextStyleKey,
  M3FontWeight,
  TypefaceUtils
} from './TypeTokens';
import {
  M3CornerShape,
  M3CornerRadius,
  M3CornerShapeKey,
  ShapeUtils,
  ComponentCornerRadii
} from './ShapeTokens';
import {
  M3Elevation,
  M3ElevationLevel,
  ElevationUtils
} from './ElevationTokens';

/**
 * 主题模式
 */
export enum ThemeMode {
  /** 亮色模式 */
  Light = 'light',
  /** 暗色模式 */
  Dark = 'dark'
}

/**
 * Material 3 完整主题配置
 */
export interface M3Theme {
  /** 主题模式 */
  mode: ThemeMode;
  /** 颜色方案 */
  colors: M3ColorScheme;
}

/**
 * 主题管理器
 * 单例模式，管理全局主题状态
 */
class ThemeManager {
  private currentMode: ThemeMode = ThemeMode.Light;
  private listeners: Array<(mode: ThemeMode) => void> = [];

  /**
   * 获取当前主题模式
   */
  getCurrentMode(): ThemeMode {
    return this.currentMode;
  }

  /**
   * 设置主题模式
   */
  setThemeMode(mode: ThemeMode): void {
    if (this.currentMode !== mode) {
      this.currentMode = mode;
      this.notifyListeners();
    }
  }

  /**
   * 切换主题模式
   */
  toggleThemeMode(): void {
    this.currentMode = this.currentMode === ThemeMode.Light
      ? ThemeMode.Dark
      : ThemeMode.Light;
    this.notifyListeners();
  }

  /**
   * 监听主题变化
   */
  subscribe(listener: (mode: ThemeMode) => void): () => void {
    this.listeners.push(listener);
    // 返回取消订阅函数
    return () => {
      const index = this.listeners.indexOf(listener);
      if (index !== -1) {
        this.listeners.splice(index, 1);
      }
    };
  }

  /**
   * 通知所有监听器
   */
  private notifyListeners(): void {
    this.listeners.forEach(listener => {
      try {
        listener(this.currentMode);
      } catch (error) {
        console.error('[ThemeManager] Listener error:', error);
      }
    });
  }
}

// 导出主题管理器单例
export const themeManager = new ThemeManager();

/**
 * Material 3 主题工具类
 * 提供便捷的主题令牌访问
 */
export class M3Theme {
  /**
   * 获取当前颜色方案
   */
  static getColorScheme(mode: ThemeMode = ThemeMode.Light): M3ColorScheme {
    return mode === ThemeMode.Dark ? DarkColorScheme : LightColorScheme;
  }

  /**
   * 获取当前全局颜色方案
   */
  static getCurrentColors(): M3ColorScheme {
    return M3Theme.getColorScheme(themeManager.getCurrentMode());
  }

  /**
   * 获取日记类型专属配色
   */
  static getDiaryTypeColors(type: DiaryType): DiaryTypeColorScheme {
    return DiaryTypeColors.get(type) || DiaryTypeColors.get(DiaryType.CUSTOM)!;
  }

  /**
   * 获取字体样式
   */
  static getTextStyle(key: M3TextStyleKey) {
    return M3TextStyles[key];
  }

  /**
   * 获取圆角样式
   */
  static getCornerShape(key: M3CornerShapeKey): M3CornerShape {
    return ShapeUtils.getCornerShape(key);
  }

  /**
   * 获取组件圆角
   */
  static getComponentRadius(component: keyof typeof ComponentCornerRadii): number {
    return ComponentCornerRadii[component];
  }

  /**
   * 获取 Elevation 配置
   */
  static getElevation(level: M3ElevationLevel): M3Elevation {
    return ElevationUtils.getElevation(level, themeManager.getCurrentMode() === ThemeMode.Dark);
  }

  /**
   * 创建带透明度的颜色
   */
  static withAlpha(hex: string, alpha: number): string {
    return ColorUtils.blendColors(hex, M3Theme.getCurrentColors().background, 1 - alpha);
  }

  /**
   * 获取当前主题是否为暗色模式
   */
  static isDarkMode(): boolean {
    return themeManager.getCurrentMode() === ThemeMode.Dark;
  }

  /**
   * 应用主题到组件
   * 返回常用的主题属性集合
   */
  static applyTheme() {
    const colors = M3Theme.getCurrentColors();
    return {
      backgroundColor: colors.background,
      surfaceColor: colors.surface,
      onSurfaceColor: colors.onSurface,
      primaryColor: colors.primary,
      onPrimaryColor: colors.onPrimary,
      errorColor: colors.error,
      onErrorColor: colors.onError
    };
  }

  /**
   * 应用日记类型主题
   */
  static applyDiaryTheme(type: DiaryType) {
    const colors = M3Theme.getCurrentColors();
    const typeColors = M3Theme.getDiaryTypeColors(type);
    return {
      primaryColor: typeColors.primary,
      containerColor: typeColors.container,
      backgroundColor: colors.background,
      textColor: colors.onBackground
    };
  }
}

/**
 * HarmonyOS ArkTS 主题装饰器
 * 用于简化组件中主题属性的访问
 */
export function useTheme() {
  return {
    colors: M3Theme.getCurrentColors(),
    mode: themeManager.getCurrentMode(),
    isDarkMode: M3Theme.isDarkMode(),

    // 便捷方法
    getColor: (key: keyof M3ColorScheme) => M3Theme.getCurrentColors()[key],
    getTextStyle: (key: M3TextStyleKey) => M3Theme.getTextStyle(key),
    getCorner: (key: M3CornerShapeKey) => M3Theme.getCornerShape(key),
    getElevation: (level: M3ElevationLevel) => M3Theme.getElevation(level),
    getDiaryColors: (type: DiaryType) => M3Theme.getDiaryTypeColors(type),

    // 工具方法
    withAlpha: M3Theme.withAlpha,
    toggleTheme: () => themeManager.toggleThemeMode(),
    setTheme: (mode: ThemeMode) => themeManager.setThemeMode(mode)
  };
}

/**
 * 主题感知的样式混合器
 * 根据主题模式自动选择合适的样式
 */
export class ThemeAwareStyle {
  /**
   * 创建主题感知的颜色
   */
  static color(lightColor: string, darkColor: string): string {
    return M3Theme.isDarkMode() ? darkColor : lightColor;
  }

  /**
   * 创建主题感知的阴影
   */
  static shadow(level: M3ElevationLevel) {
    return ElevationUtils.getElevation(level, M3Theme.isDarkMode());
  }

  /**
   * 创建主题感知的表面色
   */
  static surfaceColor(level: M3ElevationLevel = M3ElevationLevel.Level0): string {
    const colors = M3Theme.getCurrentColors();
    switch (level) {
      case M3ElevationLevel.Level0:
        return colors.surface;
      case M3ElevationLevel.Level1:
        return colors.surfaceContainerLow;
      case M3ElevationLevel.Level2:
        return colors.surfaceContainer;
      case M3ElevationLevel.Level3:
        return colors.surfaceContainerHigh;
      default:
        return colors.surface;
    }
  }
}

/**
 * 主题常量导出
 * 提供便捷的主题属性访问
 */
export const Theme = {
  // 颜色
  get colors() {
    return M3Theme.getCurrentColors();
  },

  // 模式
  get mode() {
    return themeManager.getCurrentMode();
  },

  get isDark() {
    return M3Theme.isDarkMode();
  },

  // 管理器
  manager: themeManager
};

/**
 * 组件样式预设
 * 常用组件的主题样式预配置
 */
export const ComponentStyles = {
  /**
   * FAB 样式
   */
  fab: {
    containerColor: Theme.colors.primaryContainer,
    contentColor: Theme.colors.onPrimaryContainer,
    cornerRadius: M3Theme.getCornerShape('extraLargeFull').cornerRadius,
    elevation: M3ElevationLevel.Level3
  },

  /**
   * 卡片样式
   */
  card: {
    containerColor: Theme.colors.surface,
    contentColor: Theme.colors.onSurface,
    cornerRadius: M3Theme.getCornerShape('large').cornerRadius,
    elevation: M3ElevationLevel.Level1
  },

  /**
   * 按钮样式
   */
  button: {
    filled: {
      containerColor: Theme.colors.primary,
      contentColor: Theme.colors.onPrimary,
      cornerRadius: M3CornerRadius.Full
    },
    outlined: {
      containerColor: ColorUtils.withAlpha(Theme.colors.primary, 0.12),
      contentColor: Theme.colors.primary,
      borderColor: Theme.colors.outline,
      cornerRadius: M3CornerRadius.Full
    },
    text: {
      containerColor: '#00000000',
      contentColor: Theme.colors.primary,
      cornerRadius: M3CornerRadius.Full
    }
  },

  /**
   * 输入框样式
   */
  input: {
    containerColor: Theme.colors.surface,
    contentColor: Theme.colors.onSurface,
    borderColor: Theme.colors.outline,
    cornerRadius: M3Theme.getCornerShape('small').cornerRadius
  },

  /**
   * 芯片样式
   */
  chip: {
    filled: {
      containerColor: Theme.colors.secondaryContainer,
      contentColor: Theme.colors.onSecondaryContainer,
      cornerRadius: M3CornerRadius.Small
    },
    outlined: {
      containerColor: '#00000000',
      contentColor: Theme.colors.onSurfaceVariant,
      borderColor: Theme.colors.outline,
      cornerRadius: M3CornerRadius.Small
    }
  }
};
