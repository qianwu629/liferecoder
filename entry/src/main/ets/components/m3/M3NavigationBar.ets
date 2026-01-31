/**
 * Material 3 NavigationBar 组件
 * 符合 Material Design 3 规范的导航栏组件
 */

import { DiaryType } from '../../model/DiaryType';
import { LightColorScheme } from '../../theme/ColorTokens';
import { M3TextStyles } from '../../theme/TypeTokens';
import { M3Chip, M3ChipType, M3ChipVariant } from './M3Chip';

/**
 * 导航项配置
 */
export interface NavigationItem {
  /** 显示文字 */
  label: string;
  /** 值/类型 */
  value: string | DiaryType | null;
  /** 图标 */
  icon?: string | Resource;
  /** 徽章数字 */
  badge?: number;
}

/**
 * NavigationBar 样式
 */
export enum M3NavigationBarStyle {
  /** 芯片样式 */
  Chip = 'chip',
  /** 标签页样式 */
  Tab = 'tab',
  /** 按钮样式 */
  Button = 'button'
}

/**
 * M3NavigationBar 组件属性
 */
export interface M3NavigationBarProps {
  /** 导航项列表 */
  items: NavigationItem[];
  /** 当前选中的值 */
  selectedValue: string | DiaryType | null;
  /** 导航栏样式 */
  style?: M3NavigationBarStyle;
  /** 是否可滚动 */
  scrollable?: boolean;
  /** 选择变化回调 */
  onSelectionChange?: (value: string | DiaryType | null) => void;
  /** 自定义背景色 */
  backgroundColor?: string;
  /** 自定义选中颜色 */
  selectedColor?: string;
}

/**
 * Material 3 NavigationBar 组件
 */
@Component
export struct M3NavigationBar {
  @Prop items: NavigationItem[] = [];
  @Prop selectedValue: string | DiaryType | null = null;
  @Prop style: M3NavigationBarStyle = M3NavigationBarStyle.Chip;
  @Prop scrollable: boolean = true;
  @Prop backgroundColor: string = '';
  @Prop selectedColor: string = '';

  private onSelectionChange?: (value: string | DiaryType | null) => void = undefined;

  /**
   * 获取背景颜色
   */
  private getBackgroundColor(): string {
    return this.backgroundColor || LightColorScheme.background;
  }

  /**
   * 处理导航项点击
   */
  private handleItemClick(value: string | DiaryType | null) {
    if (this.onSelectionChange) {
      this.onSelectionChange(value);
    }
  }

  /**
   * 判断是否选中
   */
  private isSelected(item: NavigationItem): boolean {
    return item.value === this.selectedValue;
  }

  build() {
    if (this.style === M3NavigationBarStyle.Chip) {
      this.ChipNavigationBar();
    } else if (this.style === M3NavigationBarStyle.Tab) {
      this.TabNavigationBar();
    } else {
      this.ButtonNavigationBar();
    }
  }

  /**
   * 芯片样式导航栏
   */
  @Builder ChipNavigationBar() {
    Scroll() {
      Row({ space: 12 }) {
        ForEach(this.items, (item: NavigationItem) => {
          M3Chip({
            label: item.label,
            type: M3ChipType.Filter,
            variant: M3ChipVariant.Outlined,
            selected: this.isSelected(item),
            onClick: () => {
              // 切换选中状态
              if (this.isSelected(item)) {
                // 如果已选中，再次点击取消选中（返回全部）
                this.handleItemClick(null);
              } else {
                this.handleItemClick(item.value);
              }
            }
          })
        })
      }
      .padding({ left: 16, right: 16 })
    }
    .scrollable(this.scrollable ? ScrollDirection.Horizontal : ScrollDirection.None)
    .scrollBar(BarState.Off)
    .width('100%')
    .height(80)
    .backgroundColor(this.getBackgroundColor())
    .align(Alignment.TopStart)
    .padding({ top: 12, bottom: 12 })
  }

  /**
   * 标签页样式导航栏
   */
  @Builder TabNavigationBar() {
    Tabs() {
      ForEach(this.items, (item: NavigationItem) => {
        TabContent() {
          // 内容由外部控制
        }
        .tabBar(this.TabBarItem(item))
      })
    }
    .width('100%')
    .height(56)
    .barMode(BarMode.Scrollable)
    .scrollable(this.scrollable)
    .backgroundColor(this.getBackgroundColor())
    .onChange((index: number) => {
      if (this.items[index]) {
        this.handleItemClick(this.items[index].value);
      }
    })
  }

  /**
   * 标签页项
   */
  @Builder TabBarItem(item: NavigationItem) {
    Row() {
      // 图标
      if (item.icon) {
        Image(item.icon)
          .width(24)
          .height(24)
          .fillColor(this.isSelected(item) ? (this.selectedColor || LightColorScheme.primary) : LightColorScheme.onSurfaceVariant)
          .margin({ right: 8 })
      }

      // 文字
      Text(item.label)
        .fontSize(14)
        .fontWeight(this.isSelected(item) ? 600 : 400)
        .fontColor(this.isSelected(item) ? (this.selectedColor || LightColorScheme.primary) : LightColorScheme.onSurfaceVariant)

      // 徽章
      if (item.badge && item.badge > 0) {
        Text(item.badge > 99 ? '99+' : item.badge.toString())
          .fontSize(10)
          .fontColor(LightColorScheme.onError)
          .fontWeight(600)
          .padding({ left: 4, right: 4, top: 2, bottom: 2 })
          .backgroundColor(LightColorScheme.error)
          .borderRadius(8)
          .margin({ left: 6 })
      }
    }
    .padding({ left: 16, right: 16, top: 8, bottom: 8 })
  }

  /**
   * 按钮样式导航栏
   */
  @Builder ButtonNavigationBar() {
    Scroll() {
      Row({ space: 8 }) {
        ForEach(this.items, (item: NavigationItem) => {
          this.ButtonItem(item)
        })
      }
      .padding({ left: 16, right: 16 })
    }
    .scrollable(this.scrollable ? ScrollDirection.Horizontal : ScrollDirection.None)
    .scrollBar(BarState.Off)
    .width('100%')
    .height(80)
    .backgroundColor(this.getBackgroundColor())
    .align(Alignment.TopStart)
  }

  /**
   * 按钮项
   */
  @Builder ButtonItem(item: NavigationItem) {
    Column() {
      // 图标
      if (item.icon) {
        Image(item.icon)
          .width(24)
          .height(24)
          .fillColor(this.isSelected(item) ? (this.selectedColor || LightColorScheme.primary) : LightColorScheme.onSurfaceVariant)
      }

      // 文字
      Text(item.label)
        .fontSize(12)
        .fontWeight(this.isSelected(item) ? 600 : 400)
        .fontColor(this.isSelected(item) ? (this.selectedColor || LightColorScheme.primary) : LightColorScheme.onSurfaceVariant)
        .margin({ top: 4 })

      // 徽章
      if (item.badge && item.badge > 0) {
        Text(item.badge > 99 ? '99+' : item.badge.toString())
          .fontSize(8)
          .fontColor(LightColorScheme.onError)
          .fontWeight(600)
          .padding({ left: 3, right: 3, top: 1, bottom: 1 })
          .backgroundColor(LightColorScheme.error)
          .borderRadius(6)
          .margin({ left: 20, top: -2 })
      }
    }
    .padding({ left: 12, right: 12, top: 8, bottom: 8 })
    .borderRadius(12)
    .backgroundColor(this.isSelected(item) ? (LightColorScheme.secondaryContainer) : '#00000000')
    .onClick(() => {
      this.handleItemClick(item.value);
    })
    .animation({
      duration: 200,
      curve: Curve.EaseInOut
    })
  }
}

/**
 * 日记类型导航栏
 * 专为日记应用定制的导航栏
 */
@Component
export struct DiaryTypeNavigationBar {
  @Prop selectedType: DiaryType | null = null;

  private onTypeChange?: (type: DiaryType | null) => void = undefined;

  /**
   * 获取日记类型导航项
   */
  private getDiaryTypeItems(): NavigationItem[] {
    return [
      { label: '全部', value: null, icon: '' },
      { label: '恋爱', value: DiaryType.LOVE, icon: '' },
      { label: '成长', value: DiaryType.GROWTH, icon: '' },
      { label: '学习', value: DiaryType.SCHOOL, icon: '' },
      { label: '工作', value: DiaryType.WORK, icon: '' },
      { label: '生活', value: DiaryType.LIFE, icon: '' },
      { label: '旅游', value: DiaryType.TRAVEL, icon: '' },
      { label: '自定义', value: DiaryType.CUSTOM, icon: '' }
    ];
  }

  build() {
    M3NavigationBar({
      items: this.getDiaryTypeItems(),
      selectedValue: this.selectedType,
      style: M3NavigationBarStyle.Chip,
      scrollable: true,
      onSelectionChange: (value) => {
        if (this.onTypeChange) {
          this.onTypeChange(value as DiaryType | null);
        }
      }
    })
  }
}

/**
 * 分段按钮导航栏
 * 用于在少量选项间切换
 */
@Component
export struct M3SegmentedButtonGroup {
  @Prop options: Array<{ label: string; value: string }> = [];
  @Prop selectedValue: string = '';

  private onSelectionChange?: (value: string) => void = undefined;

  build() {
    Row({ space: 0 }) {
      ForEach(this.options, (option: { label: string; value: string }, index: number) => {
        Row() {
          Text(option.label)
            .fontSize(14)
            .fontWeight(500)
            .fontColor(this.selectedValue === option.value ? LightColorScheme.primary : LightColorScheme.onSurfaceVariant)
        }
        .height(32)
        .padding({ left: 16, right: 16 })
        .backgroundColor(this.selectedValue === option.value ? LightColorScheme.secondaryContainer : '#00000000')
        .borderRadius(
          index === 0
            ? { topLeft: 8, bottomLeft: 8, topRight: 0, bottomRight: 0 }
            : index === this.options.length - 1
            ? { topLeft: 0, bottomLeft: 0, topRight: 8, bottomRight: 8 }
            : 0
        )
        .border({
          width: {
            left: index > 0 ? 1 : 0,
            right: 0,
            top: 1,
            bottom: 1
          },
          color: LightColorScheme.outline
        })
        .onClick(() => {
          if (this.onSelectionChange) {
            this.onSelectionChange!(option.value);
          }
        })
        .animation({
          duration: 200,
          curve: Curve.EaseInOut
        })
      })
    }
    .width('100%')
    .height(40)
    .padding(4)
    .backgroundColor(LightColorScheme.surface)
    .borderRadius(8)
    .border({
      width: 1,
      color: LightColorScheme.outline
    })
  }
}
