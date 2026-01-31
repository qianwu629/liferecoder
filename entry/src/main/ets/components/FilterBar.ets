import { DiaryType } from '../model/DiaryType';
import { TypeOption } from './FilterBarTypes';

/**
 * 筛选栏组件
 * 横向滚动的日记类型筛选标签
 */
@Component
export struct FilterBar {
  @Prop selectedType: DiaryType | null = null;
  @State currentIndex: number = 0;

  private onTypeChange?: (type: DiaryType | null) => void;

  build() {
    Scroll() {
      Row({ space: 12 }) {
        ForEach(this.getTypeOptions(), (option: TypeOption, index: number) => {
          this.FilterChip(option, index);
        })
      }
      .padding({ left: 16, right: 16 })
    }
    .scrollable(ScrollDirection.Horizontal)
    .scrollBar(BarState.Off)
    .width('100%')
    .height(50)
    .align(Alignment.TopStart)
  }

  /**
   * 获取类型选项列表
   */
  private getTypeOptions(): TypeOption[] {
    let options: TypeOption[] = [];
    options.push({ type: null, name: '全部' });
    options.push({ type: DiaryType.LOVE, name: '恋爱' });
    options.push({ type: DiaryType.GROWTH, name: '变强' });
    options.push({ type: DiaryType.SCHOOL, name: '上学' });
    options.push({ type: DiaryType.WORK, name: '工作' });
    options.push({ type: DiaryType.LIFE, name: '生活' });
    options.push({ type: DiaryType.TRAVEL, name: '旅游' });
    options.push({ type: DiaryType.CUSTOM, name: '自定义' });
    return options;
  }

  /**
   * 筛选标签
   */
  @Builder FilterChip(option: TypeOption, index: number) {
    Text(option.name)
      .fontSize(14)
      .fontColor(this.selectedType === option.type ? Color.White : '#666666')
      .fontWeight(this.selectedType === option.type ? 600 : 400)
      .padding({ left: 16, right: 16, top: 8, bottom: 8 })
      .borderRadius(20)
      .backgroundColor(this.selectedType === option.type ? this.getSelectedColor(option.type) : '#F0F0F0')
      .animation({
        duration: 300,
        curve: Curve.EaseInOut,
        delay: index * 50
      })
      .onClick(() => {
        this.handleTypeChange(option.type);
      })
  }

  /**
   * 处理类型变化
   */
  private handleTypeChange(type: DiaryType | null): void {
    if (this.onTypeChange) {
      this.onTypeChange(type);
    }
  }

  /**
   * 获取选中状态的颜色
   */
  private getSelectedColor(type: DiaryType | null): string {
    if (type === null) return '#666666';

    let colors = new Map<DiaryType, string>();
    colors.set(DiaryType.LOVE, '#FF69B4');
    colors.set(DiaryType.GROWTH, '#1E3A8A');
    colors.set(DiaryType.SCHOOL, '#3B82F6');
    colors.set(DiaryType.WORK, '#2563EB');
    colors.set(DiaryType.LIFE, '#10B981');
    colors.set(DiaryType.TRAVEL, '#F97316');
    colors.set(DiaryType.CUSTOM, '#3B82F6');

    let color = colors.get(type);
    return color || '#666666';
  }
}
