/**
 * Material 3 Chip 组件
 * 符合 Material Design 3 规范的芯片/标签组件
 */

import { M3CornerRadius, ShapeUtils } from '../../theme/ShapeTokens';
import { LightColorScheme } from '../../theme/ColorTokens';

/**
 * 芯片类型
 */
export enum M3ChipType {
  /** 辅助芯片 - 帮助用户做选择 */
  Assist = 'assist',
  /** 筛选芯片 - 用于筛选内容 */
  Filter = 'filter',
  /** 输入芯片 - 代表输入的信息 */
  Input = 'input',
  /** 建议芯片 - 帮助用户完善输入 */
  Suggestion = 'suggestion'
}

/**
 * 芯片变体
 */
export enum M3ChipVariant {
  /** 填充样式 */
  Filled = 'filled',
  /** 边框样式 */
  Outlined = 'outlined',
  /** 色调样式 */
  Tonal = 'tonal'
}

/**
 * M3Chip 组件属性
 */
export interface M3ChipProps {
  /** 芯片文字 */
  label: string;
  /** 芯片类型 */
  type?: M3ChipType;
  /** 芯片变体 */
  variant?: M3ChipVariant;
  /** 是否选中 */
  selected?: boolean;
  /** 是否禁用 */
  disabled?: boolean;
  /** 图标 */
  icon?: string | Resource;
  /** 是否显示选中图标 */
  showSelectIcon?: boolean;
  /** 是否可关闭 */
  closable?: boolean;
  /** 点击事件 */
  onClick?: () => void;
  /** 关闭事件 */
  onClose?: () => void;
  /** 自定义文字颜色 */
  labelColor?: string;
  /** 自定义背景色 */
  backgroundColor?: string;
  /** 自定义边框色 */
  borderColor?: string;
}

/**
 * Material 3 Chip 组件
 */
@Component
export struct M3Chip {
  @Prop label: string = '';
  @Prop type: M3ChipType = M3ChipType.Assist;
  @Prop variant: M3ChipVariant = M3ChipVariant.Outlined;
  @Prop selected: boolean = false;
  @Prop disabled: boolean = false;
  @Prop icon: string | Resource = '';
  @Prop showSelectIcon: boolean = false;
  @Prop closable: boolean = false;
  @Prop labelColor: string = '';
  @Prop backgroundColor: string = '';
  @Prop borderColor: string = '';

  @State isPressed: boolean = false;

  private onClick?: () => void = undefined;
  private onClose?: () => void = undefined;

  /**
   * 获取文字颜色
   */
  private getLabelColor(): string {
    if (this.labelColor) {
      return this.labelColor;
    }
    if (this.disabled) {
      return LightColorScheme.onSurface;
    }
    if (this.selected) {
      switch (this.type) {
        case M3ChipType.Filter:
          return LightColorScheme.onSecondaryContainer;
        default:
          return LightColorScheme.primary;
      }
    }
    return LightColorScheme.onSurfaceVariant;
  }

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    if (this.backgroundColor) {
      return this.backgroundColor;
    }
    if (this.disabled) {
      return 'rgba(255, 255, 255, 0.04)';
    }
    if (this.selected) {
      switch (this.type) {
        case M3ChipType.Filter:
          return LightColorScheme.secondaryContainer;
        case M3ChipType.Assist:
        case M3ChipType.Suggestion:
          return LightColorScheme.surfaceVariant;
        default:
          return LightColorScheme.secondaryContainer;
      }
    }
    switch (this.variant) {
      case M3ChipVariant.Filled:
        return LightColorScheme.surfaceContainerHigh;
      case M3ChipVariant.Tonal:
        return LightColorScheme.secondaryContainer;
      case M3ChipVariant.Outlined:
      default:
        return '#00000000';
    }
  }

  /**
   * 获取边框配置
   */
  private getBorder() {
    if (this.variant === M3ChipVariant.Outlined && !this.selected) {
      return {
        width: 1,
        color: this.borderColor || LightColorScheme.outline
      };
    }
    return {
      width: 0,
      color: '#00000000'
    };
  }

  /**
   * 获取圆角
   */
  private getCornerRadius(): number {
    return ShapeUtils.getCornerShape('small').cornerRadius;
  }

  /**
   * 获取高度
   */
  private getHeight(): number {
    return 32;
  }

  build() {
    Row() {
      // 选中图标
      if (this.showSelectIcon && this.selected) {
        Image($r('app.media.ic_check'))
          .width(18)
          .height(18)
          .fillColor(this.getLabelColor())
          .margin({ right: 6 })
      }

      // 图标
      if (this.icon) {
        Image(this.icon)
          .width(18)
          .height(18)
          .fillColor(this.getLabelColor())
          .margin({ right: 6 })
      }

      // 文字
      Text(this.label)
        .fontSize(14)
        .fontColor(this.getLabelColor())
        .fontWeight(500)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .layoutWeight(1)

      // 关闭按钮
      if (this.closable && !this.disabled) {
        Image($r('app.media.ic_close'))
          .width(18)
          .height(18)
          .fillColor(this.getLabelColor())
          .margin({ left: 6 })
          .onClick(() => {
            if (this.onClose) {
              this.onClose();
            }
          })
      }
    }
    .height(this.getHeight())
    .padding({ left: 12, right: 12, top: 6, bottom: 6 })
    .backgroundColor(this.getBackgroundColor())
    .borderRadius(this.getCornerRadius())
    .border({
      width: this.getBorder().width,
      color: this.getBorder().color
    })
    .shadow(this.variant === M3ChipVariant.Filled ? {
      radius: 4,
      color: 'rgba(0, 0, 0, 0.12)',
      offsetY: 1
    } : {})
    .scale({
      x: this.isPressed ? 0.96 : 1,
      y: this.isPressed ? 0.96 : 1
    })
    .opacity(this.disabled ? 0.38 : 1)
    .animation({
      duration: 150,
      curve: Curve.EaseInOut
    })
    .onClick(() => {
      if (this.onClick && !this.disabled) {
        this.onClick();
      }
    })
  }
}

/**
 * 芯片组组件
 * 管理一组可选择的芯片
 */
@Component
export struct M3ChipGroup {
  @Prop chips: Array<{ label: string; value: string }> = [];
  @Prop type: M3ChipType = M3ChipType.Filter;
  @Prop variant: M3ChipVariant = M3ChipVariant.Outlined;
  @Prop multiSelect: boolean = false;
  @Prop disabled: boolean = false;

  @State selectedValues: Set<string> = new Set();

  private onSelectionChange?: (values: Set<string>) => void = undefined;

  /**
   * 处理芯片点击
   */
  private handleChipClick(value: string) {
    if (this.multiSelect) {
      // 多选模式
      const newSelection = new Set(this.selectedValues);
      if (newSelection.has(value)) {
        newSelection.delete(value);
      } else {
        newSelection.add(value);
      }
      this.selectedValues = newSelection;
    } else {
      // 单选模式
      if (this.selectedValues.has(value)) {
        this.selectedValues.clear();
      } else {
        this.selectedValues.clear();
        this.selectedValues.add(value);
      }
    }

    if (this.onSelectionChange) {
      this.onSelectionChange(this.selectedValues);
    }
  }

  build() {
    Flex({
      wrap: FlexWrap.Wrap,
      justifyContent: FlexAlign.Start
    }) {
      ForEach(this.chips, (chip: { label: string; value: string }) => {
        M3Chip({
          label: chip.label,
          type: this.type,
          variant: this.variant,
          selected: this.selectedValues.has(chip.value),
          disabled: this.disabled,
          showSelectIcon: this.type === M3ChipType.Filter,
          onClick: () => {
            this.handleChipClick(chip.value);
          }
        })
      })
    }
    .width('100%')
  }
}

/**
 * 输入芯片组件
 * 用于在输入框中显示已选择的标签
 */
@Component
export struct M3InputChip {
  @Prop label: string = '';
  @Prop disabled: boolean = false;
  @Prop showAvatar: boolean = false;
  @Prop avatarText: string = '';

  private onDelete?: () => void = undefined;

  build() {
    Row() {
      // 头像
      if (this.showAvatar && this.avatarText) {
        Text(this.avatarText.charAt(0).toUpperCase())
          .width(24)
          .height(24)
          .fontSize(12)
          .fontColor(LightColorScheme.onPrimaryContainer)
          .fontWeight(FontWeight.Medium)
          .textAlign(TextAlign.Center)
          .borderRadius(12)
          .backgroundColor(LightColorScheme.primaryContainer)
          .margin({ right: 8 })
      }

      // 文字
      Text(this.label)
        .fontSize(14)
        .fontColor(LightColorScheme.onSurfaceVariant)
        .maxLines(1)
        .textOverflow({ overflow: TextOverflow.Ellipsis })
        .layoutWeight(1)

      // 删除按钮
      if (!this.disabled) {
        Image($r('app.media.ic_close'))
          .width(16)
          .height(16)
          .fillColor(LightColorScheme.onSurfaceVariant)
          .margin({ left: 6 })
          .onClick(() => {
            if (this.onDelete) {
              this.onDelete();
            }
          })
      }
    }
    .height(32)
    .padding({ left: 10, right: 6, top: 6, bottom: 6 })
    .backgroundColor(LightColorScheme.surfaceContainerHigh)
    .borderRadius(ShapeUtils.getCornerShape('small').cornerRadius)
    .border({
      width: 1,
      color: LightColorScheme.outline
    })
  }
}
