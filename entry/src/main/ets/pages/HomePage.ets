/**
 * Material 3 首页重构
 * 使用 Material 3 组件的日记首页
 * 符合 Material Design 3 规范
 */

import { Diary } from '../model/Diary';
import { DiaryType } from '../model/DiaryType';
import { diaryService } from '../services/DiaryService';
import { DiaryCard } from '../components/DiaryCard';
import router from '@ohos.router';

// Material 3 组件
import { M3TopAppBar, M3TopAppBarVariant, M3TopAppBarScrollBehavior } from '../components/m3/M3TopAppBar';
import { M3NavigationBar, M3NavigationBarStyle, DiaryTypeNavigationBar } from '../components/m3/M3NavigationBar';
import { M3FAB, M3FABSize, M3FABVariant } from '../components/m3/M3FAB';
import { M3SearchBar } from '../components/m3/M3TextField';
import { LightColorScheme } from '../theme/ColorTokens';
import { M3Duration, M3Easing, StaggerDelays } from '../utils/AnimationUtils';
import { Haptic } from '../utils/HapticUtils';

/**
 * 主页面（首页）
 * Material 3 重构版本 - 显示日记时间线流
 */
@Entry
@Component
struct HomePage {
  @State diaries: Diary[] = [];
  @State filteredDiaries: Diary[] = [];
  @State selectedType: DiaryType | null = null;
  @State searchKeyword: string = '';
  @State isLoading: boolean = true;
  @State showSearchBar: boolean = false;
  @State searchProgress: number = 0; // 搜索栏展开进度

  aboutToAppear(): void {
    this.initializePage();
  }

  /**
   * 初始化页面
   */
  private async initializePage(): Promise<void> {
    try {
      this.isLoading = true;

      // 初始化服务
      await diaryService.initialize(getContext(this));

      // 加载日记列表
      await this.loadDiaries();
    } catch (error) {
      console.error('[HomePage] 初始化失败:', error);
    } finally {
      this.isLoading = false;
    }
  }

  /**
   * 加载日记列表
   */
  private async loadDiaries(): Promise<void> {
    try {
      if (this.selectedType) {
        this.diaries = await diaryService.getDiariesByType(this.selectedType);
      } else {
        this.diaries = await diaryService.getAllDiaries();
      }

      // 应用搜索过滤
      this.applySearch();
    } catch (error) {
      console.error('[HomePage] 加载日记失败:', error);
    }
  }

  /**
   * 应用搜索过滤
   */
  private applySearch(): void {
    if (this.searchKeyword.trim()) {
      const keyword = this.searchKeyword.toLowerCase().trim();
      this.filteredDiaries = this.diaries.filter(d =>
        d.title.toLowerCase().includes(keyword) ||
        d.content.toLowerCase().includes(keyword)
      );
    } else {
      this.filteredDiaries = this.diaries;
    }
  }

  /**
   * 处理类型筛选
   */
  private handleTypeChange(type: DiaryType | null): void {
    // 触觉反馈
    Haptic.selection();

    this.selectedType = type;
    this.loadDiaries();
  }

  /**
   * 处理搜索输入
   */
  private handleSearchInput(value: string): void {
    this.searchKeyword = value;
    this.applySearch();
  }

  /**
   * 切换搜索栏
   */
  private toggleSearchBar(): void {
    this.showSearchBar = !this.showSearchBar;
    Haptic.click();

    // 搜索栏展开动画
    animateTo({
      duration: M3Duration.Long,
      curve: M3Easing.Emphasized
    }, () => {
      this.searchProgress = this.showSearchBar ? 1 : 0;
    });
  }

  /**
   * 跳转到创建页面
   */
  private navigateToCreate(): void {
    Haptic.confirm();
    router.pushUrl({
      url: 'pages/TemplateSelectPage'
    });
  }

  /**
   * 跳转到详情页面
   */
  private navigateToDetail(diary: Diary): void {
    Haptic.click();
    router.pushUrl({
      url: 'pages/DetailPage',
      params: {
        diaryId: diary.id
      }
    });
  }

  build() {
    Stack() {
      Column() {
        // Material 3 顶部应用栏
        M3TopAppBar({
          title: '人生记',
          variant: M3TopAppBarVariant.Small,
          scrollBehavior: M3TopAppBarScrollBehavior.None,
          showBackButton: false,
          actionIcons: [
            $r('app.media.ic_search'),
            $r('app.media.ic_settings')
          ],
          onActionClick: (index: number) => {
            if (index === 0) {
              this.toggleSearchBar();
            } else if (index === 1) {
              // TODO: 打开设置页面
              Haptic.click();
            }
          }
        })

        // Material 3 导航栏
        DiaryTypeNavigationBar({
          selectedType: this.selectedType,
          onTypeChange: (type) => this.handleTypeChange(type)
        })

        // 搜索栏（展开式）
        if (this.showSearchBar) {
          this.SearchBarSection();
        }

        // 日记列表
        if (this.isLoading) {
          this.LoadingView();
        } else if (this.filteredDiaries.length === 0) {
          this.EmptyView();
        } else {
          this.DiaryList();
        }
      }
      .width('100%')
      .height('100%')
      .backgroundColor(LightColorScheme.background)

      // Material 3 浮动操作按钮 (FAB)
      M3FAB({
        icon: $r('app.media.ic_add'),
        size: M3FABSize.Medium,
        onClick: () => {
          this.navigateToCreate();
        }
      })
      .position({ x: '85%', y: '85%' })
    }
    .width('100%')
    .height('100%')
  }

  /**
   * 搜索栏区域
   */
  @Builder SearchBarSection() {
    Column() {
      M3SearchBar({
        placeholder: '搜索日记标题或内容...',
        disabled: false,
        leadingIcon: $r('app.media.ic_search'),
        trailingIcon: $r('app.media.ic_close')
      })
      .margin({ left: 16, right: 16, top: 8, bottom: 8 })
      .onChange((value: string) => {
        this.handleSearchInput(value);
      })
    }
    .width('100%')
    .backgroundColor(LightColorScheme.surface)
    .padding({ bottom: 8 })
    .animation({
      duration: M3Duration.Long,
      curve: M3Easing.Emphasized
    })
  }

  /**
   * 加载视图
   */
  @Builder LoadingView() {
    Column() {
      LoadingProgress()
        .width(50)
        .height(50)
        .color(LightColorScheme.primary)

      Text('加载中...')
        .fontSize(14)
        .fontColor(LightColorScheme.onSurfaceVariant)
        .margin({ top: 16 })
        .fontWeight(500)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
  }

  /**
   * 空视图
   */
  @Builder EmptyView() {
    Column() {
      // 空状态图标
      Text('📔')
        .fontSize(64)
        .margin({ bottom: 16 })

      Text(this.selectedType ? '该分类下还没有日记' : '还没有日记，开始记录吧！')
        .fontSize(16)
        .fontColor(LightColorScheme.onSurfaceVariant)
        .margin({ bottom: 8 })
        .fontWeight(400)

      Text('点击右下角按钮创建第一篇日记')
        .fontSize(14)
        .fontColor(LightColorScheme.onSurface)
        .opacity(0.6)
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .padding({ left: 16, right: 16 })
  }

  /**
   * 日记列表
   */
  @Builder DiaryList() {
    List({ space: 0 }) {
      ForEach(this.filteredDiaries, (diary: Diary, index: number) => {
        ListItem() {
          DiaryCard({
            diary: diary,
            index: index,
            onItemClick: (d) => this.navigateToDetail(d)
          })
        }
        .transition({
          opacity: 0,
          translate: { y: 50 }
        })
        .animation({
          duration: M3Duration.Medium,
          delay: index * StaggerDelays.Fast,
          curve: M3Easing.Decelerated
        })
      })
    }
    .width('100%')
    .layoutWeight(1)
    .padding({ left: 16, right: 16, top: 12 })
    .scrollBar(BarState.Off)
    .divider({
      strokeWidth: 0,
      color: '#00000000'
    })
  }
}
