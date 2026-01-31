import { DiaryType } from '../model/DiaryType';

/**
 * Material 3 颜色令牌系统
 * 定义完整的色彩系统，包括亮色/暗色模式和日记类型专属配色
 */

/**
 * 透明色常量
 * ArkTS 不支持 Color.Transparent，使用这个替代
 */
export const Transparent = '#00000000';

/**
 * 颜色角色定义
 * Material 3 核心调色板
 */
export interface M3ColorScheme {
  // Primary - 主要色调
  primary: string;                    // 主要组件、按钮、活跃状态
  onPrimary: string;                  // Primary 上的文字/图标
  primaryContainer: string;           // 卡片、重要区域背景
  onPrimaryContainer: string;         // Primary Container 上的文字

  // Secondary - 次要色调
  secondary: string;                  // 次要按钮、标签
  onSecondary: string;                // Secondary 上的文字/图标
  secondaryContainer: string;         // 次要容器背景
  onSecondaryContainer: string;       // Secondary Container 上的文字

  // Tertiary - 第三色调
  tertiary: string;                   // 强调元素、区分组件
  onTertiary: string;                 // Tertiary 上的文字/图标
  tertiaryContainer: string;          // 第三容器背景
  onTertiaryContainer: string;        // Tertiary Container 上的文字

  // Error - 错误色调
  error: string;                      // 错误状态
  onError: string;                    // Error 上的文字
  errorContainer: string;             // 错误容器背景
  onErrorContainer: string;           // Error Container 上的文字

  // Surface - 表面色
  surface: string;                    // 卡片、对话框背景
  onSurface: string;                  // Surface 上的文字
  surfaceVariant: string;             // 变体表面色
  onSurfaceVariant: string;           // Surface Variant 上的文字

  // Background - 背景色
  background: string;                 // 页面背景色
  onBackground: string;               // 背景上的文字

  // Outline - 轮廓线
  outline: string;                    // 边框、分割线
  outlineVariant: string;             // 变体轮廓线

  // Surface Container - 表面容器
  surfaceContainerLow: string;        // 低强调表面容器
  surfaceContainer: string;           // 中强调表面容器
  surfaceContainerHigh: string;       // 高强调表面容器

  // Inverse - 反转色
  inverseSurface: string;             // 反转表面色
  inverseOnSurface: string;           // Inverse Surface 上的文字
  inversePrimary: string;             // 反转主色调
}

/**
 * 亮色模式配色方案
 */
export const LightColorScheme: M3ColorScheme = {
  primary: '#6750A4',
  onPrimary: '#FFFFFF',
  primaryContainer: '#EADDFF',
  onPrimaryContainer: '#21005D',

  secondary: '#625B71',
  onSecondary: '#FFFFFF',
  secondaryContainer: '#E8DEF8',
  onSecondaryContainer: '#1D192B',

  tertiary: '#7D5260',
  onTertiary: '#FFFFFF',
  tertiaryContainer: '#FFD8E4',
  onTertiaryContainer: '#31111D',

  error: '#B3261E',
  onError: '#FFFFFF',
  errorContainer: '#F9DEDC',
  onErrorContainer: '#410E0B',

  surface: '#FFFBFE',
  onSurface: '#1C1B1F',
  surfaceVariant: '#E7E0EC',
  onSurfaceVariant: '#49454F',

  background: '#FFFBFE',
  onBackground: '#1C1B1F',

  outline: '#79747E',
  outlineVariant: '#CAC4D0',

  surfaceContainerLow: '#F7F2FA',
  surfaceContainer: '#F3EDF7',
  surfaceContainerHigh: '#ECE6F0',

  inverseSurface: '#313033',
  inverseOnSurface: '#F4EFF4',
  inversePrimary: '#D0BCFF'
};

/**
 * 暗色模式配色方案
 */
export const DarkColorScheme: M3ColorScheme = {
  primary: '#D0BCFF',
  onPrimary: '#381E72',
  primaryContainer: '#4F378B',
  onPrimaryContainer: '#EADDFF',

  secondary: '#CCC2DC',
  onSecondary: '#332D41',
  secondaryContainer: '#4A4458',
  onSecondaryContainer: '#E8DEF8',

  tertiary: '#EFB8C8',
  onTertiary: '#492532',
  tertiaryContainer: '#633B48',
  onTertiaryContainer: '#FFD8E4',

  error: '#F2B8B5',
  onError: '#601410',
  errorContainer: '#8C1D18',
  onErrorContainer: '#F9DEDC',

  surface: '#1C1B1F',
  onSurface: '#E6E1E5',
  surfaceVariant: '#49454F',
  onSurfaceVariant: '#CAC4D0',

  background: '#1C1B1F',
  onBackground: '#E6E1E5',

  outline: '#938F99',
  outlineVariant: '#49454F',

  surfaceContainerLow: '#1C1B1F',
  surfaceContainer: '#1C1B1F',
  surfaceContainerHigh: '#35343C',

  inverseSurface: '#E6E1E5',
  inverseOnSurface: '#313033',
  inversePrimary: '#6750A4'
};

/**
 * 日记类型专属配色接口
 */
export interface DiaryTypeColorScheme {
  primary: string;           // 主要色
  container: string;         // 容器背景色
  description: string;       // 氛围描述
}

/**
 * 日记类型专属配色映射
 */
export const DiaryTypeColors: Map<DiaryType, DiaryTypeColorScheme> = new Map([
  [DiaryType.LOVE, {
    primary: '#D0BCFF',
    container: '#F2E6FF',
    description: '柔和浪漫'
  }],
  [DiaryType.GROWTH, {
    primary: '#8FCCFF',
    container: '#C4E9FF',
    description: '力量向上'
  }],
  [DiaryType.SCHOOL, {
    primary: '#BCE6FF',
    container: '#D1F4FF',
    description: '清新专注'
  }],
  [DiaryType.WORK, {
    primary: '#A8C8FF',
    container: '#D6E7FF',
    description: '专业稳重'
  }],
  [DiaryType.LIFE, {
    primary: '#CCF0E8',
    container: '#E0F8F2',
    description: '舒适自然'
  }],
  [DiaryType.TRAVEL, {
    primary: '#FFD8E4',
    container: '#FFF0F5',
    description: '活力探索'
  }],
  [DiaryType.CUSTOM, {
    primary: '#E8DEF8',
    container: '#F3EDFF',
    description: '自由无限'
  }]
]);

/**
 * 颜色透明度工具类
 */
export class ColorAlpha {
  /**
   * 为十六进制颜色添加透明度
   * @param hex - 十六进制颜色值 (如 #6750A4)
   * @param alpha - 透明度 (0-1)
   * @returns RGBA 颜色字符串
   */
  static withAlpha(hex: string, alpha: number): string {
    const r = parseInt(hex.substring(1, 3), 16);
    const g = parseInt(hex.substring(3, 5), 16);
    const b = parseInt(hex.substring(5, 7), 16);
    return `rgba(${r}, ${g}, ${b}, ${alpha})`;
  }

  /**
   * 创建颜色层级
   * @param baseColor - 基础颜色
   * @param levels - 层级数量
   * @returns 颜色数组，从浅到深
   */
  static createColorLevels(baseColor: string, levels: number = 5): string[] {
    const colors: string[] = [];
    for (let i = 0; i < levels; i++) {
      const alpha = 0.1 + (i * 0.2);
      colors.push(ColorAlpha.withAlpha(baseColor, alpha));
    }
    return colors;
  }
}

/**
 * 常用透明度预设
 */
export const AlphaValues = {
  /** 极淡透明 - 用于背景叠加 */
  VerySubtle: 0.04,
  /** 淡透明 - 用于分割线 */
  Subtle: 0.08,
  /** 中等透明 - 用于禁用状态 */
  Medium: 0.12,
  /** 明显透明 - 用于悬停状态 */
  Visible: 0.16,
  /** 强透明 - 用于按下状态 */
  Strong: 0.24,
  /** 极强透明 - 用于强调 */
  VeryStrong: 0.32
};

/**
 * 颜色工具函数
 */
export const ColorUtils = {
  /**
   * 获取当前颜色方案（根据系统主题）
   */
  getCurrentScheme(): M3ColorScheme {
    // TODO: 从系统配置获取当前主题模式
    // 目前默认返回亮色模式
    return LightColorScheme;
  },

  /**
   * 获取日记类型配色
   */
  getDiaryTypeColor(type: DiaryType): DiaryTypeColorScheme {
    return DiaryTypeColors.get(type) || DiaryTypeColors.get(DiaryType.CUSTOM)!;
  },

  /**
   * 混合两种颜色
   */
  blendColors(color1: string, color2: string, ratio: number): string {
    const r1 = parseInt(color1.substring(1, 3), 16);
    const g1 = parseInt(color1.substring(3, 5), 16);
    const b1 = parseInt(color1.substring(5, 7), 16);

    const r2 = parseInt(color2.substring(1, 3), 16);
    const g2 = parseInt(color2.substring(3, 5), 16);
    const b2 = parseInt(color2.substring(5, 7), 16);

    const r = Math.round(r1 + (r2 - r1) * ratio);
    const g = Math.round(g1 + (g2 - g1) * ratio);
    const b = Math.round(b1 + (b2 - b1) * ratio);

    return `#${r.toString(16).padStart(2, '0')}${g.toString(16).padStart(2, '0')}${b.toString(16).padStart(2, '0')}`;
  }
};
