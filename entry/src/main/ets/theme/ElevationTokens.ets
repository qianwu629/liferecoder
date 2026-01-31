/**
 * Material 3 Elevation 令牌系统
 * 定义阴影层级，符合 Material Design 3 规范
 */

/**
 * Elevation Level 定义
 * Material 3 Elevation Levels (单位: vp)
 */
export enum M3ElevationLevel {
  /** Level 0 - 无阴影 - 平面元素、背景 */
  Level0 = 0,
  /** Level 1 - 轻微阴影 - 卡片、列表项 */
  Level1 = 1,
  /** Level 2 - 中等阴影 - 按钮、下拉菜单 */
  Level2 = 2,
  /** Level 3 - 明显阴影 - 对话框、底部表单 */
  Level3 = 3,
  /** Level 4 - 强烈阴影 - FAB、Snackbar */
  Level4 = 4,
  /** Level 5 - 最强阴影 - 模态对话框 */
  Level5 = 5
}

/**
 * 阴影配置
 */
export interface M3Elevation {
  level: M3ElevationLevel;
  shadowRadius: number;
  shadowColor: string;
  offsetX: number;
  offsetY: number;
}

/**
 * Material 3 标准阴影配置
 * 亮色模式
 */
export const LightElevationShadows: Record<M3ElevationLevel, M3Elevation> = {
  [M3ElevationLevel.Level0]: {
    level: M3ElevationLevel.Level0,
    shadowRadius: 0,
    shadowColor: '#00000000',
    offsetX: 0,
    offsetY: 0
  },
  [M3ElevationLevel.Level1]: {
    level: M3ElevationLevel.Level1,
    shadowRadius: 4,
    shadowColor: '#0000001F', // 12% opacity
    offsetX: 0,
    offsetY: 1
  },
  [M3ElevationLevel.Level2]: {
    level: M3ElevationLevel.Level2,
    shadowRadius: 8,
    shadowColor: '#0000003D', // 24% opacity
    offsetX: 0,
    offsetY: 2
  },
  [M3ElevationLevel.Level3]: {
    level: M3ElevationLevel.Level3,
    shadowRadius: 12,
    shadowColor: '#0000004D', // 30% opacity
    offsetX: 0,
    offsetY: 4
  },
  [M3ElevationLevel.Level4]: {
    level: M3ElevationLevel.Level4,
    shadowRadius: 16,
    shadowColor: '#0000005E', // 37% opacity
    offsetX: 0,
    offsetY: 6
  },
  [M3ElevationLevel.Level5]: {
    level: M3ElevationLevel.Level5,
    shadowRadius: 24,
    shadowColor: '#0000006B', // 42% opacity
    offsetX: 0,
    offsetY: 8
  }
};

/**
 * Material 3 标准阴影配置
 * 暗色模式（暗色模式下使用更高的透明度）
 */
export const DarkElevationShadows: Record<M3ElevationLevel, M3Elevation> = {
  [M3ElevationLevel.Level0]: {
    level: M3ElevationLevel.Level0,
    shadowRadius: 0,
    shadowColor: '#00000000',
    offsetX: 0,
    offsetY: 0
  },
  [M3ElevationLevel.Level1]: {
    level: M3ElevationLevel.Level1,
    shadowRadius: 4,
    shadowColor: '#00000033', // 20% opacity
    offsetX: 0,
    offsetY: 1
  },
  [M3ElevationLevel.Level2]: {
    level: M3ElevationLevel.Level2,
    shadowRadius: 8,
    shadowColor: '#00000066', // 40% opacity
    offsetX: 0,
    offsetY: 2
  },
  [M3ElevationLevel.Level3]: {
    level: M3ElevationLevel.Level3,
    shadowRadius: 12,
    shadowColor: '#00000080', // 50% opacity
    offsetX: 0,
    offsetY: 4
  },
  [M3ElevationLevel.Level4]: {
    level: M3ElevationLevel.Level4,
    shadowRadius: 16,
    shadowColor: '#00000099', // 60% opacity
    offsetX: 0,
    offsetY: 6
  },
  [M3ElevationLevel.Level5]: {
    level: M3ElevationLevel.Level5,
    shadowRadius: 24,
    shadowColor: '#000000B3', // 70% opacity
    offsetX: 0,
    offsetY: 8
  }
};

/**
 * 组件 Elevation 映射
 * 定义每个标准组件应使用的阴影层级
 */
export const ComponentElevations = {
  // Surface
  /** 基础表面 */
  surface: M3ElevationLevel.Level0,
  /** 表面变体 */
  surfaceVariant: M3ElevationLevel.Level0,

  // Card
  /** 卡片 */
  card: M3ElevationLevel.Level1,
  /** 抬起的卡片 */
  elevatedCard: M3ElevationLevel.Level2,
  /** 悬浮卡片 */
  floatingCard: M3ElevationLevel.Level3,

  // Button
  /** 文本按钮 */
  textButton: M3ElevationLevel.Level0,
  /** 边框按钮 */
  outlinedButton: M3ElevationLevel.Level0,
  /** 填充按钮 */
  filledButton: M3ElevationLevel.Level0,
  /** 悬浮按钮 */
  floatingButton: M3ElevationLevel.Level3,

  // Navigation
  /** 导航栏 */
  navigationBar: M3ElevationLevel.Level0,

  // Dialog & Menu
  /** 对话框 */
  dialog: M3ElevationLevel.Level5,
  /** 全屏对话框 */
  fullScreenDialog: M3ElevationLevel.Level0,
  /** 菜单 */
  menu: M3ElevationLevel.Level3,
  /** 下拉菜单 */
  dropdownMenu: M3ElevationLevel.Level3,

  // Snackbar & Toast
  /** 消息提示 */
  snackbar: M3ElevationLevel.Level3,
  /** Toast 提示 */
  toast: M3ElevationLevel.Level2,

  // BottomSheet
  /** 底部表单 */
  bottomSheet: M3ElevationLevel.Level5,
  /** 模态底部表单 */
  modalBottomSheet: M3ElevationLevel.Level5,

  // Fab
  /** 标准 FAB */
  fab: M3ElevationLevel.Level3,
  /** 扩展 FAB */
  extendedFab: M3ElevationLevel.Level3,
  /** 大尺寸 FAB */
  largeFab: M3ElevationLevel.Level4,

  // SearchBar
  /** 搜索栏 */
  searchBar: M3ElevationLevel.Level2,
  /** 搜索栏悬停态 */
  searchBarHovered: M3ElevationLevel.Level3,

  // Chip
  /** 芯片 */
  chip: M3ElevationLevel.Level0,
  /** 助手芯片 */
  assistantChip: M3ElevationLevel.Level0,

  // Progress
  /** 线性进度条 */
  linearProgress: M3ElevationLevel.Level0,
  /** 圆形进度条 */
  circularProgress: M3ElevationLevel.Level0,

  // Switch
  /** 开关 */
  switch: M3ElevationLevel.Level1,

  // Slider
  /** 滑块 */
  slider: M3ElevationLevel.Level0,

  // Tooltip
  /** 提示框 */
  tooltip: M3ElevationLevel.Level2
};

/**
 * Elevation 状态映射
 * 交互状态下的 Elevation 变化
 */
export const StateElevationChanges = {
  /** 悬停态 - 提升 1 级 */
  hovered: 1,
  /** 聚焦态 - 提升 1 级 */
  focused: 1,
  /** 按下态 - 降低 1 级 */
  pressed: -1,
  /** 拖拽态 - 提升 2 级 */
  dragged: 2
};

/**
 * Elevation 工具类
 */
export class ElevationUtils {
  /**
   * 获取阴影配置
   */
  static getElevation(
    level: M3ElevationLevel,
    isDarkMode: boolean = false
  ): M3Elevation {
    const shadows = isDarkMode ? DarkElevationShadows : LightElevationShadows;
    return shadows[level];
  }

  /**
   * 获取组件 Elevation
   */
  static getComponentElevation(
    component: keyof typeof ComponentElevations,
    isDarkMode: boolean = false
  ): M3Elevation {
    const level = ComponentElevations[component];
    return ElevationUtils.getElevation(level, isDarkMode);
  }

  /**
   * 计算状态下的 Elevation
   */
  static getStateElevation(
    baseLevel: M3ElevationLevel,
    state: keyof typeof StateElevationChanges
  ): M3ElevationLevel {
    const change = StateElevationChanges[state];
    const newLevel = Math.min(
      Math.max(baseLevel + change, M3ElevationLevel.Level0),
      M3ElevationLevel.Level5
    );
    return newLevel;
  }

  /**
   * 创建 ArkTS 阴影配置
   */
  static createShadow(
    level: M3ElevationLevel,
    isDarkMode: boolean = false
  ): {
    radius: number;
    color: string;
    offsetX: number;
    offsetY: number;
  } {
    const elevation = ElevationUtils.getElevation(level, isDarkMode);
    return {
      radius: elevation.shadowRadius,
      color: elevation.shadowColor,
      offsetX: elevation.offsetX,
      offsetY: elevation.offsetY
    };
  }

  /**
   * 创建自定义 Elevation
   */
  static createCustomElevation(
    shadowRadius: number,
    shadowColor: string,
    offsetX: number = 0,
    offsetY: number = 2
  ): M3Elevation {
    return {
      level: M3ElevationLevel.Level0,
      shadowRadius,
      shadowColor,
      offsetX,
      offsetY
    };
  }

  /**
   * Elevation 过渡动画配置
   */
  static getTransitionConfig(): {
    duration: number;
    curve: string;
  } {
    return {
      duration: 300,
      curve: Curve.EaseInOut
    };
  }
}

/**
 * 层叠 Elevation
 * 用于处理多个阴影叠加的场景
 */
export class LayeredElevation {
  /**
   * 创建多层阴影效果
   * 适用于需要更立体感的场景
   */
  static createLayeredShadow(
    primaryLevel: M3ElevationLevel,
    secondaryLevel: M3ElevationLevel,
    isDarkMode: boolean = false
  ): {
    primary: M3Elevation;
    secondary: M3Elevation;
  } {
    return {
      primary: ElevationUtils.getElevation(primaryLevel, isDarkMode),
      secondary: ElevationUtils.getElevation(secondaryLevel, isDarkMode)
    };
  }
}

/**
 * 表面颜色叠加
 * 在暗色模式下，使用表面颜色叠加替代阴影
 */
export class SurfaceTonal {
  /**
   * 获取表面色调色值
   * 暗色模式下使用，不同 Elevation 对应不同明度的表面色
   */
  static getSurfaceTone(
    baseColor: string,
    elevation: M3ElevationLevel
  ): string {
    // TODO: 实现颜色混合算法
    // 根据海拔调整表面颜色明度
    return baseColor;
  }

  /**
   * 创建表面色调样式
   */
  static createSurfaceStyle(
    elevation: M3ElevationLevel,
    baseSurfaceColor: string
  ): string {
    return SurfaceTonal.getSurfaceTone(baseSurfaceColor, elevation);
  }
}
