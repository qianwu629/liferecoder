/**
 * Material 3 字体令牌系统
 * 定义完整的排版系统，符合 Material Design 3 规范
 */

/**
 * 字体尺寸定义
 * Material 3 Typography Scale
 */
export enum M3FontSize {
  /** Display Large - 大标题 (57sp) */
  DisplayLarge = 57,
  /** Display Medium - 中标题 (45sp) */
  DisplayMedium = 45,
  /** Display Small - 小标题 (36sp) */
  DisplaySmall = 36,

  /** Headline Large - 大头条 (32sp) */
  HeadlineLarge = 32,
  /** Headline Medium - 中头条 (28sp) */
  HeadlineMedium = 28,
  /** Headline Small - 小头条 (24sp) */
  HeadlineSmall = 24,

  /** Title Large - 大标题 (22sp) */
  TitleLarge = 22,
  /** Title Medium - 中标题 (16sp) */
  TitleMedium = 16,
  /** Title Small - 小标题 (14sp) */
  TitleSmall = 14,

  /** Body Large - 大正文 (16sp) */
  BodyLarge = 16,
  /** Body Medium - 中正文 (14sp) */
  BodyMedium = 14,
  /** Body Small - 小正文 (12sp) */
  BodySmall = 12,

  /** Label Large - 大标签 (14sp) */
  LabelLarge = 14,
  /** Label Medium - 中标签 (12sp) */
  LabelMedium = 12,
  /** Label Small - 小标签 (11sp) */
  LabelSmall = 11
}

/**
 * 字重定义
 * Material 3 Font Weight
 */
export enum M3FontWeight {
  /** Thin - 极细 (100) */
  Thin = 100,
  /** Extra Light - 特细 (200) */
  ExtraLight = 200,
  /** Light - 细 (300) */
  Light = 300,
  /** Regular - 常规 (400) */
  Regular = 400,
  /** Medium - 中等 (500) */
  Medium = 500,
  /** Semi Bold - 半粗 (600) */
  SemiBold = 600,
  /** Bold - 粗体 (700) */
  Bold = 700,
  /** Extra Bold - 特粗 (800) */
  ExtraBold = 800,
  /** Black - 极粗 (900) */
  Black = 900
}

/**
 * 字体行高
 * Material 3 Line Height Scale
 */
export enum M3LineHeight {
  /** Display 行高 (64sp) */
  Display = 64,
  /** Headline 行高 (40sp) */
  Headline = 40,
  /** Title 行高 (28sp) */
  Title = 28,
  /** Body 行高 (24sp) */
  Body = 24,
  /** Label 行高 (20sp) */
  Label = 20
}

/**
 * 字母间距
 * Material 3 Letter Spacing (单位: em)
 */
export enum M3LetterSpacing {
  /** Display 紧凑 (-0.25) */
  DisplayTight = -0.25,
  /** Display 常规 (0) */
  DisplayNormal = 0,

  /** Headline 紧凑 (0) */
  HeadlineTight = 0,
  /** Headline 常规 (0) */
  HeadlineNormal = 0,

  /** Title 紧凑 (0) */
  TitleTight = 0,
  /** Title 常规 (0.15) */
  TitleNormal = 0.15,

  /** Body 紧凑 (0.1) */
  BodyTight = 0.1,
  /** Body 常规 (0.5) */
  BodyNormal = 0.5,
  /** Body 宽松 (0.25) */
  BodyWide = 0.25,

  /** Label 紧凑 (0.1) */
  LabelTight = 0.1,
  /** Label 常规 (0.5) */
  LabelNormal = 0.5,
  /** Label 宽松 (0.1) */
  LabelWide = 0.1
}

/**
 * 完整的字体样式配置
 */
export interface M3TextStyle {
  fontSize: number;
  fontWeight: number;
  lineHeight: number;
  letterSpacing: number;
}

/**
 * Material 3 标准字体样式
 */
export const M3TextStyles = {
  // Display 样式 - 用于强调性、表达性的文字
  displayLarge: {
    fontSize: M3FontSize.DisplayLarge,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Display,
    letterSpacing: M3LetterSpacing.DisplayTight
  },
  displayMedium: {
    fontSize: M3FontSize.DisplayMedium,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Display,
    letterSpacing: M3LetterSpacing.DisplayNormal
  },
  displaySmall: {
    fontSize: M3FontSize.DisplaySmall,
    fontWeight: M3FontWeight.Regular,
    lineHeight: 44,
    letterSpacing: M3LetterSpacing.DisplayNormal
  },

  // Headline 样式 - 用于高强调、短文本
  headlineLarge: {
    fontSize: M3FontSize.HeadlineLarge,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Headline,
    letterSpacing: M3LetterSpacing.HeadlineTight
  },
  headlineMedium: {
    fontSize: M3FontSize.HeadlineMedium,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Headline,
    letterSpacing: M3LetterSpacing.HeadlineNormal
  },
  headlineSmall: {
    fontSize: M3FontSize.HeadlineSmall,
    fontWeight: M3FontWeight.Regular,
    lineHeight: 32,
    letterSpacing: M3LetterSpacing.HeadlineNormal
  },

  // Title 样式 - 用于 shorter, medium-emphasis text
  titleLarge: {
    fontSize: M3FontSize.TitleLarge,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Title,
    letterSpacing: M3LetterSpacing.TitleTight
  },
  titleMedium: {
    fontSize: M3FontSize.TitleMedium,
    fontWeight: M3FontWeight.Medium,
    lineHeight: M3LineHeight.Title,
    letterSpacing: M3LetterSpacing.TitleNormal
  },
  titleSmall: {
    fontSize: M3FontSize.TitleSmall,
    fontWeight: M3FontWeight.Medium,
    lineHeight: 20,
    letterSpacing: M3LetterSpacing.TitleNormal
  },

  // Body 样式 - 用于较长文本
  bodyLarge: {
    fontSize: M3FontSize.BodyLarge,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Body,
    letterSpacing: M3LetterSpacing.BodyTight
  },
  bodyMedium: {
    fontSize: M3FontSize.BodyMedium,
    fontWeight: M3FontWeight.Regular,
    lineHeight: M3LineHeight.Body,
    letterSpacing: M3LetterSpacing.BodyNormal
  },
  bodySmall: {
    fontSize: M3FontSize.BodySmall,
    fontWeight: M3FontWeight.Regular,
    lineHeight: 16,
    letterSpacing: M3LetterSpacing.BodyWide
  },

  // Label 样式 - 用于较小文本
  labelLarge: {
    fontSize: M3FontSize.LabelLarge,
    fontWeight: M3FontWeight.Medium,
    lineHeight: M3LineHeight.Label,
    letterSpacing: M3LetterSpacing.LabelTight
  },
  labelMedium: {
    fontSize: M3FontSize.LabelMedium,
    fontWeight: M3FontWeight.Medium,
    lineHeight: M3LineHeight.Label,
    letterSpacing: M3LetterSpacing.LabelNormal
  },
  labelSmall: {
    fontSize: M3FontSize.LabelSmall,
    fontWeight: M3FontWeight.Medium,
    lineHeight: 16,
    letterSpacing: M3LetterSpacing.LabelWide
  }
};

/**
 * 类型安全的样式键
 */
export type M3TextStyleKey = keyof typeof M3TextStyles;

/**
 * 字体工具类
 */
export class TypefaceUtils {
  /**
   * 获取字体样式配置
   */
  static getTextStyle(key: M3TextStyleKey): M3TextStyle {
    return M3TextStyles[key];
  }

  /**
   * 创建自定义字体样式
   */
  static createCustomStyle(
    fontSize: number,
    fontWeight: M3FontWeight = M3FontWeight.Regular,
    lineHeight: number = fontSize * 1.5,
    letterSpacing: number = 0
  ): M3TextStyle {
    return {
      fontSize,
      fontWeight,
      lineHeight,
      letterSpacing
    };
  }

  /**
   * 计算响应式字体大小
   * 根据屏幕宽度调整字体大小
   */
  static getResponsiveFontSize(
    baseSize: number,
    screenWidth: number,
    designWidth: number = 375
  ): number {
    const scale = Math.min(screenWidth / designWidth, 1.2);
    return Math.round(baseSize * scale);
  }

  /**
   * 将 FontWeight 枚举转换为 ArkTS 支持的值
   */
  static toFontWeight(weight: M3FontWeight): number {
    return weight;
  }
}

/**
 * HarmonyOS ArkTS 常用字重映射
 */
export const ArkTSFontWeight = {
  [M3FontWeight.Thin]: FontWeight.Thin,
  [M3FontWeight.ExtraLight]: FontWeight.ExtraLight,
  [M3FontWeight.Light]: FontWeight.Light,
  [M3FontWeight.Regular]: FontWeight.Regular,
  [M3FontWeight.Medium]: FontWeight.Medium,
  [M3FontWeight.SemiBold]: FontWeight.Medium,
  [M3FontWeight.Bold]: FontWeight.Bold,
  [M3FontWeight.ExtraBold]: FontWeight.Bold,
  [M3FontWeight.Black]: FontWeight.Black
};
