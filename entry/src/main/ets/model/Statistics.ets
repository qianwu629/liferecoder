import { DiaryType } from './DiaryType';

/**
 * 统计信息接口
 */
export interface DiaryStatistics {
  total: number;
  byType: DiaryTypeStatistics;
  totalMedia: number;
}

/**
 * 日记类型统计接口
 */
export interface DiaryTypeStatistics {
  love: number;
  growth: number;
  school: number;
  work: number;
  life: number;
  travel: number;
  custom: number;
}

/**
 * 创建空的日记类型统计
 */
export function createEmptyDiaryTypeStatistics(): DiaryTypeStatistics {
  return {
    love: 0,
    growth: 0,
    school: 0,
    work: 0,
    life: 0,
    travel: 0,
    custom: 0
  };
}

/**
 * 根据日记类型获取对应的统计字段名
 */
export function getTypeStatisticsFieldName(type: DiaryType): keyof DiaryTypeStatistics {
  const fieldMap: Map<DiaryType, keyof DiaryTypeStatistics> = new Map([
    [DiaryType.LOVE, 'love'],
    [DiaryType.GROWTH, 'growth'],
    [DiaryType.SCHOOL, 'school'],
    [DiaryType.WORK, 'work'],
    [DiaryType.LIFE, 'life'],
    [DiaryType.TRAVEL, 'travel'],
    [DiaryType.CUSTOM, 'custom']
  ]);

  return fieldMap.get(type) || 'custom';
}
