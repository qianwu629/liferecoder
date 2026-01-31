/**
 * Material 3 形状令牌系统
 * 定义圆角规范，符合 Material Design 3 规范
 */

/**
 * 圆角尺寸定义
 * Material 3 Corner Radius (单位: vp)
 */
export enum M3CornerRadius {
  /** 无圆角 (0vp) */
  Zero = 0,
  /** Extra Small - 极小圆角 (4vp) - 用于小芯片、列表项内角 */
  ExtraSmall = 4,
  /** Small - 小圆角 (8vp) - 用于按钮、小卡片、标签 */
  Small = 8,
  /** Medium - 中等圆角 (12vp) - 用于中等卡片、对话框 */
  Medium = 12,
  /** Large - 大圆角 (16vp) - 用于大卡片、底部表单 */
  Large = 16,
  /** Extra Large - 特大圆角 (20vp) - 用于 FAB、特大卡片 */
  ExtraLarge = 20,
  /** Full - 完整圆角 (形成圆形/胶囊形) - 根据组件尺寸决定 */
  Full = 999,
  /** Extra Large Full - 完整特大圆角 (28vp) - 用于特殊强调组件 */
  ExtraLargeFull = 28
}
/**
 * 圆角样式配置
 */
export interface M3CornerShape {
  cornerRadius: number;
}

/**
 * 圆角样式映射接口
 */
export interface M3CornerShapesMap {
  [key: string]: M3CornerShape;
}

/**
 * Material 3 标准圆角样式
 */
export const M3CornerShapes: M3CornerShapesMap = {
  /** 极小圆角 - 4vp */
  extraSmall: {
    cornerRadius: M3CornerRadius.ExtraSmall
  },
  /** 小圆角 - 8vp */
  small: {
    cornerRadius: M3CornerRadius.Small
  },
  /** 中等圆角 - 12vp */
  medium: {
    cornerRadius: M3CornerRadius.Medium
  },
  /** 大圆角 - 16vp */
  large: {
    cornerRadius: M3CornerRadius.Large
  },
  /** 特大圆角 - 20vp */
  extraLarge: {
    cornerRadius: M3CornerRadius.ExtraLarge
  },
  /** 完整特大圆角 - 28vp */
  extraLargeFull: {
    cornerRadius: M3CornerRadius.ExtraLargeFull
  }
};
/**
 * 圆角样式键类型
 */
export type M3CornerShapeKey = 
  | 'extraSmall' 
  | 'small' 
  | 'medium' 
  | 'large' 
  | 'extraLarge' 
  | 'extraLargeFull';

/**
 * 组件圆角映射接口
 */
export interface ComponentCornerRadiiMap {
  [key: string]: M3CornerRadius;
}

/**
 * 组件圆角映射
 * 定义每个标准组件应使用的圆角样式
 */
export const ComponentCornerRadii: ComponentCornerRadiiMap = {
  // Button
  /** FAB (Floating Action Button) */
  fab: M3CornerRadius.ExtraLargeFull,
  /** 标准按钮 */
  button: M3CornerRadius.Full,
  /** 小按钮 */
  smallButton: M3CornerRadius.Large,

  // Card
  /** 小卡片 */
  smallCard: M3CornerRadius.Medium,
  /** 中卡片 */
  mediumCard: M3CornerRadius.Large,
  /** 大卡片 */
  largeCard: M3CornerRadius.ExtraLarge,

  // Input
  /** 文本输入框 */
  textField: M3CornerRadius.Small,
  /** 多行文本框 */
  textArea: M3CornerRadius.Medium,

  // Navigation
  /** 导航栏 */
  navigationBar: M3CornerRadius.Zero,
  /** 导航项 */
  navigationItem: M3CornerRadius.Medium,

  // Dialog & Menu
  /** 对话框 */
  dialog: M3CornerRadius.Large,
  /** 菜单 */
  menu: M3CornerRadius.Medium,
  /** 菜单项 */
  menuItem: M3CornerRadius.Small,

  // Chip
  /** 芯片/标签 */
  chip: M3CornerRadius.Small,
  /** 助手芯片 */
  assistantChip: M3CornerRadius.Small,
  /** 输入芯片 */
  inputChip: M3CornerRadius.Small,
  /** 筛选芯片 */
  filterChip: M3CornerRadius.Small,

  // Snackbar
  /** 消息提示 */
  snackbar: M3CornerRadius.Medium,

  // BottomSheet
  /** 底部表单 */
  bottomSheet: M3CornerRadius.Large,

  // Badge
  /** 徽章 */
  badge: M3CornerRadius.ExtraSmall,

  // Progress
  /** 进度条 */
  progressIndicator: M3CornerRadius.Small,

  // Slider
  /** 滑块 */
  slider: M3CornerRadius.Small,

  // Switch
  /** 开关 */
  switch: M3CornerRadius.ExtraLargeFull,

  // Checkbox & Radio
  /** 复选框 */
  checkbox: M3CornerRadius.Small,
  /** 单选框 */
  radio: M3CornerRadius.Small
};

/**
 * 圆角工具类
 */
export class ShapeUtils {
  /**
   * 获取圆角样式配置
   */
  static getCornerShape(key: M3CornerShapeKey): M3CornerShape {
    return M3CornerShapes[key];
  }

  /**
   * 获取组件圆角值
   */
  static getComponentRadius(component: keyof typeof ComponentCornerRadii): number {
    return ComponentCornerRadii[component];
  }

  /**
   * 创建自定义圆角样式
   */
  static createCustomShape(cornerRadius: number): M3CornerShape {
    return {
      cornerRadius
    };
  }

  /**
   * 创建圆角配置对象（用于 ArkTS borderRadius 属性）
   */
  static borderRadius(radius: M3CornerRadius | number): {
    topLeft: number;
    topRight: number;
    bottomLeft: number;
    bottomRight: number;
  } {
    const value = typeof radius === 'number' ? radius : radius;
    return {
      topLeft: value,
      topRight: value,
      bottomLeft: value,
      bottomRight: value
    };
  }

  /**
   * 创建不对称圆角
   */
  static createAsymmetricRadius(
    topLeft: number,
    topRight: number,
    bottomLeft: number,
    bottomRight: number
  ): {
    topLeft: number;
    topRight: number;
    bottomLeft: number;
    bottomRight: number;
  } {
    return {
      topLeft,
      topRight,
      bottomLeft,
      bottomRight
    };
  }

  /**
   * 仅顶部圆角
   */
  static topOnlyRadius(radius: number): {
    topLeft: number;
    topRight: number;
    bottomLeft: number;
    bottomRight: number;
  } {
    return ShapeUtils.createAsymmetricRadius(radius, radius, 0, 0);
  }

  /**
   * 仅底部圆角
   */
  static bottomOnlyRadius(radius: number): {
    topLeft: number;
    topRight: number;
    bottomLeft: number;
    bottomRight: number;
  } {
    return ShapeUtils.createAsymmetricRadius(0, 0, radius, radius);
  }

  /**
   * 仅左侧圆角
   */
  static leftOnlyRadius(radius: number): {
    topLeft: number;
    topRight: number;
    bottomLeft: number;
    bottomRight: number;
  } {
    return ShapeUtils.createAsymmetricRadius(radius, 0, radius, 0);
  }

  /**
   * 仅右侧圆角
   */
  static rightOnlyRadius(radius: number): {
    topLeft: number;
    topRight: number;
    bottomLeft: number;
    bottomRight: number;
  } {
    return ShapeUtils.createAsymmetricRadius(0, radius, 0, radius);
  }
}

/**
 * 响应式圆角计算
 * 根据组件尺寸动态调整圆角
 */
export class ResponsiveCorner {
  /**
   * 根据容器尺寸计算合适的圆角
   */
  static calculateRadius(
    containerSize: number,
    maxRadius: M3CornerRadius = M3CornerRadius.Large
  ): number {
    // 圆角不超过容器尺寸的 50%
    const maxAllowedRadius = containerSize / 2;
    return Math.min(maxRadius, maxAllowedRadius);
  }

  /**
   * 根据屏幕宽度调整圆角
   */
  static getResponsiveRadius(
    baseRadius: number,
    screenWidth: number,
    designWidth: number = 375
  ): number {
    const scale = Math.min(screenWidth / designWidth, 1.2);
    return Math.round(baseRadius * scale);
  }
}

/**
 * 形状动画配置
 */
export const ShapeAnimation = {
  /** 圆角变化动画时长 */
  duration: 300,
  /** 圆角变化动画曲线 */
  curve: Curve.EaseInOut,
  /** 弹性动画曲线 (用于 FAB 等组件) */
  springCurve: Curve.FastOutSlowIn
};
