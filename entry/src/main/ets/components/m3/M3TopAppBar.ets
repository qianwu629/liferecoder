/**
 * Material 3 TopAppBar 组件
 * 符合 Material Design 3 规范的应用栏组件
 */

import { M3CornerRadius, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';
import { M3TextStyles } from '../../theme/TypeTokens';
import { M3IconButton } from './M3Button';

/**
 * TopAppBar 类型
 */
export enum M3TopAppBarVariant {
  /** 小型 - 标题和操作按钮 */
  Small = 'small',
  /** 中型 - 标题、副标题和操作按钮 */
  Medium = 'medium',
  /** 大型 - 标题、副标题和操作按钮，更大高度 */
  Large = 'large',
  /** 居中型 - 标题居中 */
  Center = 'center'
}

/**
 * TopAppBar 滚动行为
 */
export enum M3TopAppBarScrollBehavior {
  /** 固定在顶部 */
  None = 'none',
  /** 向上滚动时收起 */
  Collapse = 'collapse',
  /** 向上滚动时固定 */
  Pin = 'pin'
}

/**
 * M3TopAppBar 组件属性
 */
export interface M3TopAppBarProps {
  /** 标题 */
  title: string;
  /** 副标题 */
  subtitle?: string;
  /** 应用栏类型 */
  variant?: M3TopAppBarVariant;
  /** 滚动行为 */
  scrollBehavior?: M3TopAppBarScrollBehavior;
  /** 是否显示返回按钮 */
  showBackButton?: boolean;
  /** 返回按钮点击 */
  onBackClick?: () => void;
  /** 操作按钮图标列表 */
  actionIcons?: Array<string | Resource>;
  /** 操作按钮点击 */
  onActionClick?: (index: number) => void;
  /** 自定义标题区域 */
  customTitle?: () => void;
  /** 自定义背景色 */
  backgroundColor?: string;
  /** 滚动进度 (0-1) */
  scrollProgress?: number;
}

/**
 * Material 3 TopAppBar 组件
 */
@Component
export struct M3TopAppBar {
  @Prop title: string = '';
  @Prop subtitle: string = '';
  @Prop variant: M3TopAppBarVariant = M3TopAppBarVariant.Small;
  @Prop scrollBehavior: M3TopAppBarScrollBehavior = M3TopAppBarScrollBehavior.None;
  @Prop showBackButton: boolean = false;
  @Prop actionIcons: Array<string | Resource> = [];
  @Prop backgroundColor: string = '';
  @Prop scrollProgress: number = 0;

  @State isScrolled: boolean = false;

  private onBackClick?: () => void = undefined;
  private onActionClick?: (index: number) => void = undefined;
  private customTitle?: () => void = undefined;

  /**
   * 获取应用栏高度
   */
  private getHeight(): number {
    switch (this.variant) {
      case M3TopAppBarVariant.Small:
        return 64;
      case M3TopAppBarVariant.Medium:
        return 112;
      case M3TopAppBarVariant.Large:
        return 152;
      case M3TopAppBarVariant.Center:
      default:
        return 64;
    }
  }

  /**
   * 获取标题样式
   */
  private getTitleStyle() {
    switch (this.variant) {
      case M3TopAppBarVariant.Large:
        return {
          fontSize: 28,
          fontWeight: 400
        };
      case M3TopAppBarVariant.Medium:
        return {
          fontSize: 22,
          fontWeight: 400
        };
      case M3TopAppBarVariant.Small:
      case M3TopAppBarVariant.Center:
      default:
        return {
          fontSize: 22,
          fontWeight: 500
        };
    }
  }

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    if (this.backgroundColor) {
      return this.backgroundColor;
    }
    if (this.isScrolled && this.scrollBehavior !== M3TopAppBarScrollBehavior.None) {
      return LightColorScheme.surface;
    }
    return LightColorScheme.surface;
  }

  /**
   * 获取阴影
   */
  private getShadow() {
    if (this.isScrolled || this.scrollBehavior === M3TopAppBarScrollBehavior.None) {
      return {
        radius: 4,
        color: 'rgba(0, 0, 0, 0.1)',
        offsetY: 2
      };
    }
    return {};
  }

  build() {
    Column() {
      // 导航行
      Row() {
        // 返回按钮
        if (this.showBackButton) {
          M3IconButton({
            icon: $r('app.media.ic_arrow_back'),
            onClick: () => {
              if (this.onBackClick) {
                this.onBackClick();
              }
            }
          })
        }

        // 标题区域
        if (this.variant === M3TopAppBarVariant.Center) {
          // 居中型
          Row() {
            Blank()
            this.TitleContent()
            Blank()
          }
          .layoutWeight(1)
        } else {
          // 其他类型
          Column() {
            this.TitleContent()
          }
          .alignItems(HorizontalAlign.Start)
          .layoutWeight(1)
          .margin({ left: this.showBackButton ? 16 : 0 })
        }

        // 操作按钮
        ForEach(this.actionIcons, (icon: string | Resource, index: number) => {
          M3IconButton({
            icon: icon,
            onClick: () => {
              if (this.onActionClick) {
                this.onActionClick!(index);
              }
            }
          })
          .margin({ left: 8 })
        })
      }
      .width('100%')
      .height(64)
      .padding({ left: 16, right: 16 })
    }
    .width('100%')
    .height(this.getHeight())
    .backgroundColor(this.getBackgroundColor())
    .shadow(this.getShadow())
    .animation({
      duration: 200,
      curve: Curve.EaseInOut
    })
  }

  /**
   * 标题内容
   */
  @Builder TitleContent() {
    if (this.customTitle) {
      this.customTitle();
    } else {
      Column() {
        // 主标题
        Text(this.title)
          .fontSize(this.getTitleStyle().fontSize)
          .fontColor(LightColorScheme.onSurface)
          .fontWeight(this.getTitleStyle().fontWeight as FontWeight)
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })

        // 副标题
        if (this.subtitle) {
          Text(this.subtitle)
            .fontSize(14)
            .fontColor(LightColorScheme.onSurfaceVariant)
            .fontWeight(400)
            .maxLines(1)
            .textOverflow({ overflow: TextOverflow.Ellipsis })
            .margin({ top: 2 })
        }
      }
      .alignItems(HorizontalAlign.Start)
    }
  }
}

/**
 * Center-Aligned TopAppBar（居中对齐）
 * 标题居中显示的应用栏
 */
@Component
export struct M3CenterTopAppBar {
  @Prop title: string = '';
  @Prop subtitle: string = '';
  @Prop showBackButton: boolean = false;
  @Prop actionIcons: Array<string | Resource> = [];

  private onBackClick?: () => void = undefined;
  private onActionClick?: (index: number) => void = undefined;

  build() {
    M3TopAppBar({
      title: this.title,
      subtitle: this.subtitle,
      variant: M3TopAppBarVariant.Center,
      showBackButton: this.showBackButton,
      actionIcons: this.actionIcons,
      onBackClick: this.onBackClick,
      onActionClick: this.onActionClick
    })
  }
}

/**
 * Medium TopAppBar（中型应用栏）
 * 带副标题的标准应用栏
 */
@Component
export struct M3MediumTopAppBar {
  @Prop title: string = '';
  @Prop subtitle: string = '';
  @Prop showBackButton: boolean = false;
  @Prop actionIcons: Array<string | Resource> = [];
  @Prop scrollProgress: number = 0;

  @State collapsed: boolean = false;

  private onBackClick?: () => void = undefined;
  private onActionClick?: (index: number) => void = undefined;

  build() {
    M3TopAppBar({
      title: this.title,
      subtitle: this.subtitle,
      variant: this.collapsed ? M3TopAppBarVariant.Small : M3TopAppBarVariant.Medium,
      showBackButton: this.showBackButton,
      actionIcons: this.actionIcons,
      scrollProgress: this.scrollProgress,
      onBackClick: this.onBackClick,
      onActionClick: this.onActionClick
    })
    .onChange(() => {
      // 根据滚动进度控制折叠状态
      this.collapsed = this.scrollProgress > 0.5;
    })
  }
}

/**
 * Prominent TopAppBar（突出型应用栏）
 * 更大、更醒目的应用栏
 */
@Component
export struct M3ProminentTopAppBar {
  @Prop title: string = '';
  @Prop subtitle: string = '';
  @Prop showBackButton: boolean = false;
  @Prop actionIcons: Array<string | Resource> = [];
  @Prop scrollProgress: number = 0;

  @State collapsed: boolean = false;

  private onBackClick?: () => void = undefined;
  private onActionClick?: (index: number) => void = undefined;

  build() {
    Stack() {
      // 大型应用栏（展开状态）
      M3TopAppBar({
        title: this.title,
        subtitle: this.subtitle,
        variant: M3TopAppBarVariant.Large,
        showBackButton: this.showBackButton,
        actionIcons: this.actionIcons,
        scrollProgress: this.scrollProgress,
        onBackClick: this.onBackClick,
        onActionClick: this.onActionClick
      })
      .opacity(this.collapsed ? 0 : 1)

      // 小型应用栏（折叠状态）
      if (this.collapsed) {
        M3TopAppBar({
          title: this.title,
          variant: M3TopAppBarVariant.Small,
          showBackButton: this.showBackButton,
          actionIcons: this.actionIcons,
          onBackClick: this.onBackClick,
          onActionClick: this.onActionClick
        })
      }
    }
    .height(this.collapsed ? 64 : 152)
    .onChange(() => {
      this.collapsed = this.scrollProgress > 0.5;
    })
    .animation({
      duration: 200,
      curve: Curve.EaseInOut
    })
  }
}
