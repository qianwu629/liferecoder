import preferences from '@ohos.data.preferences';
import { Diary } from '../model/Diary';
import { DiaryType } from '../model/DiaryType';
import { ServiceNotInitializedError } from '../utils/CustomError';
import { DiaryStatistics, createEmptyDiaryTypeStatistics, getTypeStatisticsFieldName } from '../model/Statistics';

/**
 * 日记服务类
 * 负责日记的增删改查操作
 * 使用 Preferences 进行本地数据存储
 */
export class DiaryService {
  private static instance: DiaryService;
  private preferences: preferences.Preferences | null = null;
  private readonly STORE_NAME = 'diary_store';
  private readonly KEY_DIARIES = 'diaries';
  private readonly KEY_DIARIES_BY_TYPE = 'diaries_by_type';

  private constructor() {}

  /**
   * 获取 DiaryService 单例实例
   */
  static getInstance(): DiaryService {
    if (!DiaryService.instance) {
      DiaryService.instance = new DiaryService();
    }
    return DiaryService.instance;
  }

  /**
   * 初始化服务
   * 在应用启动时调用
   */
  async initialize(context: Context): Promise<void> {
    try {
      this.preferences = await preferences.getPreferences(context, this.STORE_NAME);
      console.info('[DiaryService] 初始化成功');
    } catch (error) {
      console.error('[DiaryService] 初始化失败:', error);
      // Error already logged, do not rethrow
    }
  }

  /**
   * 获取所有日记
   */
  async getAllDiaries(): Promise<Diary[]> {
    try {
      if (!this.preferences) {
        throw new ServiceNotInitializedError('DiaryService');
      }

      const data = await this.preferences.get(this.KEY_DIARIES, '[]');
      const diariesJson = data as string;
      const diaries: Diary[] = JSON.parse(diariesJson);

      // 按创建时间倒序排序
      diaries.sort((a, b) => b.createdAt - a.createdAt);

      console.info(`[DiaryService] 获取到 ${diaries.length} 篇日记`);
      return diaries;
    } catch (error) {
      console.error('[DiaryService] 获取日记失败:', error);
      return [];
    }
  }

  /**
   * 根据ID获取日记
   */
  async getDiaryById(id: string): Promise<Diary | null> {
    try {
      const diaries = await this.getAllDiaries();
      return diaries.find(d => d.id === id) || null;
    } catch (error) {
      console.error('[DiaryService] 根据ID获取日记失败:', error);
      return null;
    }
  }

  /**
   * 根据类型获取日记
   */
  async getDiariesByType(type: DiaryType): Promise<Diary[]> {
    try {
      const diaries = await this.getAllDiaries();
      return diaries.filter(d => d.type === type);
    } catch (error) {
      console.error('[DiaryService] 根据类型获取日记失败:', error);
      return [];
    }
  }

  /**
   * 搜索日记（按标题）
   */
  async searchDiaries(keyword: string): Promise<Diary[]> {
    try {
      const diaries = await this.getAllDiaries();
      const lowerKeyword = keyword.toLowerCase();
      return diaries.filter(d => d.title.toLowerCase().includes(lowerKeyword));
    } catch (error) {
      console.error('[DiaryService] 搜索日记失败:', error);
      return [];
    }
  }

  /**
   * 根据标签搜索日记
   */
  async getDiariesByTag(tag: string): Promise<Diary[]> {
    try {
      const diaries = await this.getAllDiaries();
      return diaries.filter(d => d.tags.includes(tag));
    } catch (error) {
      console.error('[DiaryService] 根据标签获取日记失败:', error);
      return [];
    }
  }

  /**
   * 保存日记（新建或更新）
   */
  async saveDiary(diary: Diary): Promise<void> {
    try {
      if (!this.preferences) {
        throw new ServiceNotInitializedError('DiaryService');
      }

      const diaries = await this.getAllDiaries();
      const existingIndex = diaries.findIndex(d => d.id === diary.id);

      if (existingIndex >= 0) {
        // 更新现有日记
        let updatedDiary: Diary = {
          id: diary.id,
          title: diary.title,
          content: diary.content,
          type: diary.type,
          tags: diary.tags,
          mediaItems: diary.mediaItems,
          createdAt: diary.createdAt,
          updatedAt: Date.now(),
          isPinned: diary.isPinned,
          mood: diary.mood
        };
        diaries[existingIndex] = updatedDiary;
        console.info(`[DiaryService] 更新日记: ${diary.id}`);
      } else {
        // 添加新日记
        diaries.unshift(diary);
        console.info(`[DiaryService] 新建日记: ${diary.id}`);
      }

      await this.preferences.put(this.KEY_DIARIES, JSON.stringify(diaries));
      await this.preferences.flush();

      // 更新类型索引
      await this.updateTypeIndex(diary);
    } catch (error) {
      console.error('[DiaryService] 保存日记失败:', error);
      // Error already logged, do not rethrow
    }
  }

  /**
   * 删除日记
   */
  async deleteDiary(id: string): Promise<void> {
    try {
      if (!this.preferences) {
        throw new ServiceNotInitializedError('DiaryService');
      }

      const diaries = await this.getAllDiaries();
      const filteredDiaries = diaries.filter(d => d.id !== id);

      if (filteredDiaries.length === diaries.length) {
        console.warn(`[DiaryService] 日记不存在: ${id}`);
        return;
      }

      await this.preferences.put(this.KEY_DIARIES, JSON.stringify(filteredDiaries));
      await this.preferences.flush();

      console.info(`[DiaryService] 删除日记: ${id}`);
    } catch (error) {
      console.error('[DiaryService] 删除日记失败:', error);
      // Error already logged, do not rethrow
    }
  }

  /**
   * 切换日记置顶状态
   */
  async togglePin(id: string): Promise<void> {
    try {
      const diaries = await this.getAllDiaries();
      const diary = diaries.find(d => d.id === id);

      if (diary) {
        diary.isPinned = !diary.isPinned;
        await this.saveDiary(diary);
        console.info(`[DiaryService] 切换置顶状态: ${id}, isPinned=${diary.isPinned}`);
      }
    } catch (error) {
      console.error('[DiaryService] 切换置顶状态失败:', error);
      // Error already logged, do not rethrow
    }
  }

  /**
   * 更新类型索引
   */
  private async updateTypeIndex(diary: Diary): Promise<void> {
    try {
      if (!this.preferences) {
        return;
      }

      const key = `${this.KEY_DIARIES_BY_TYPE}_${diary.type}`;
      const data = await this.preferences.get(key, '[]');
      const diaryIds: string[] = JSON.parse(data as string);

      if (!diaryIds.includes(diary.id)) {
        diaryIds.unshift(diary.id);
        await this.preferences.put(key, JSON.stringify(diaryIds));
      }
    } catch (error) {
      console.error('[DiaryService] 更新类型索引失败:', error);
    }
  }

  /**
   * 获取统计信息
   */
  async getStatistics(): Promise<DiaryStatistics> {
    try {
      const diaries = await this.getAllDiaries();
      let byType = createEmptyDiaryTypeStatistics();
      let totalMedia = 0;

      diaries.forEach(diary => {
        let fieldName = getTypeStatisticsFieldName(diary.type);
        if (fieldName === 'love') byType.love++;
        else if (fieldName === 'growth') byType.growth++;
        else if (fieldName === 'school') byType.school++;
        else if (fieldName === 'work') byType.work++;
        else if (fieldName === 'life') byType.life++;
        else if (fieldName === 'travel') byType.travel++;
        else if (fieldName === 'custom') byType.custom++;
        totalMedia += diary.mediaItems.length;
      });

      let stats: DiaryStatistics = {
        total: diaries.length,
        byType: byType,
        totalMedia: totalMedia
      };
      return stats;
    } catch (error) {
      console.error('[DiaryService] 获取统计信息失败:', error);
      let emptyStats: DiaryStatistics = {
        total: 0,
        byType: createEmptyDiaryTypeStatistics(),
        totalMedia: 0
      };
      return emptyStats;
    }
  }
}

// 导出单例
export const diaryService = DiaryService.getInstance();
