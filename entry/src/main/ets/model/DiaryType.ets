/**
 * 日记类型枚举
 * 定义应用支持的7种日记模板类型
 */
export enum DiaryType {
  /** 恋爱日记 - 粉色系 */
  LOVE = 'love',
  /** 变强日记 - 深蓝+金色 */
  GROWTH = 'growth',
  /** 上学日记 - 天空蓝+黄色 */
  SCHOOL = 'school',
  /** 工作日记 - 深灰+蓝色 */
  WORK = 'work',
  /** 生活日记 - 绿色+米色 */
  LIFE = 'life',
  /** 旅游日记 - 橙色+青色 */
  TRAVEL = 'travel',
  /** 自定义日记 - 白色+蓝色 */
  CUSTOM = 'custom'
}

/**
 * 日记类型显示名称映射
 */
export const DiaryTypeNames: Map<DiaryType, string> = new Map([
  [DiaryType.LOVE, '恋爱日记'],
  [DiaryType.GROWTH, '变强日记'],
  [DiaryType.SCHOOL, '上学日记'],
  [DiaryType.WORK, '工作日记'],
  [DiaryType.LIFE, '生活日记'],
  [DiaryType.TRAVEL, '旅游日记'],
  [DiaryType.CUSTOM, '自定义日记']
]);

/**
 * 获取日记类型的显示名称
 */
export function getDiaryTypeName(type: DiaryType): string {
  return DiaryTypeNames.get(type) || '未知类型';
}
