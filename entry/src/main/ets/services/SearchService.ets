import { Diary } from '../model/Diary';
import { DiaryType } from '../model/DiaryType';
import { diaryService } from './DiaryService';

/**
 * 搜索条件
 */
export interface SearchCriteria {
  /** 搜索关键词 */
  keyword?: string;
  /** 日记类型筛选 */
  type?: DiaryType;
  /** 标签筛选 */
  tag?: string;
  /** 是否只看置顶 */
  pinnedOnly?: boolean;
}

/**
 * 搜索结果
 */
export interface SearchResult {
  /** 匹配的日记列表 */
  diaries: Diary[];
  /** 总数 */
  total: number;
  /** 搜索耗时（毫秒） */
  duration: number;
}

/**
 * 搜索服务类
 * 负责日记的搜索和筛选功能
 */
export class SearchService {
  private static instance: SearchService;

  private constructor() {}

  /**
   * 获取 SearchService 单例实例
   */
  static getInstance(): SearchService {
    if (!SearchService.instance) {
      SearchService.instance = new SearchService();
    }
    return SearchService.instance;
  }

  /**
   * 搜索日记
   */
  async search(criteria: SearchCriteria): Promise<SearchResult> {
    const startTime = Date.now();

    try {
      let diaries: Diary[];

      // 根据条件获取数据
      if (criteria.type) {
        diaries = await diaryService.getDiariesByType(criteria.type);
      } else {
        diaries = await diaryService.getAllDiaries();
      }

      // 应用筛选条件
      let filtered = diaries;

      // 关键词搜索（标题）
      if (criteria.keyword && criteria.keyword.trim()) {
        const keyword = criteria.keyword.toLowerCase().trim();
        filtered = filtered.filter(d =>
          d.title.toLowerCase().includes(keyword) ||
          d.content.toLowerCase().includes(keyword)
        );
      }

      // 标签筛选
      if (criteria.tag && criteria.tag.trim()) {
        filtered = filtered.filter(d => d.tags.includes(criteria.tag!));
      }

      // 置顶筛选
      if (criteria.pinnedOnly) {
        filtered = filtered.filter(d => d.isPinned);
      }

      const duration = Date.now() - startTime;

      return {
        diaries: filtered,
        total: filtered.length,
        duration
      };
    } catch (error) {
      console.error('[SearchService] 搜索失败:', error);
      return {
        diaries: [],
        total: 0,
        duration: Date.now() - startTime
      };
    }
  }

  /**
   * 获取所有使用过的标签
   */
  async getAllTags(): Promise<string[]> {
    try {
      const diaries = await diaryService.getAllDiaries();
      const tagSet = new Set<string>();

      diaries.forEach(diary => {
        diary.tags.forEach(tag => tagSet.add(tag));
      });

      return Array.from(tagSet).sort();
    } catch (error) {
      console.error('[SearchService] 获取标签失败:', error);
      return [];
    }
  }

  /**
   * 获取热门标签（按使用次数排序）
   */
  async getPopularTags(limit: number = 10): Promise<Array<{ tag: string; count: number }>> {
    try {
      const diaries = await diaryService.getAllDiaries();
      const tagCountMap = new Map<string, number>();

      diaries.forEach(diary => {
        diary.tags.forEach(tag => {
          const count = tagCountMap.get(tag) || 0;
          tagCountMap.set(tag, count + 1);
        });
      });

      const sorted = Array.from(tagCountMap.entries())
        .map(([tag, count]) => ({ tag, count }))
        .sort((a, b) => b.count - a.count)
        .slice(0, limit);

      return sorted;
    } catch (error) {
      console.error('[SearchService] 获取热门标签失败:', error);
      return [];
    }
  }

  /**
   * 智能建议（根据输入提供建议）
   */
  async getSuggestions(input: string): Promise<{
    tags: string[];
    titles: string[];
  }> {
    try {
      const diaries = await diaryService.getAllDiaries();
      const lowerInput = input.toLowerCase();

      // 匹配标签
      const tagSet = new Set<string>();
      // 匹配标题
      const titleSet = new Set<string>();

      diaries.forEach(diary => {
        // 标签匹配
        diary.tags.forEach(tag => {
          if (tag.toLowerCase().includes(lowerInput)) {
            tagSet.add(tag);
          }
        });

        // 标题匹配
        if (diary.title.toLowerCase().includes(lowerInput)) {
          titleSet.add(diary.title);
        }
      });

      return {
        tags: Array.from(tagSet).slice(0, 5),
        titles: Array.from(titleSet).slice(0, 5)
      };
    } catch (error) {
      console.error('[SearchService] 获取建议失败:', error);
      return {
        tags: [],
        titles: []
      };
    }
  }
}

// 导出单例
export const searchService = SearchService.getInstance();
