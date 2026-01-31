import { DiaryType } from './DiaryType';
import { MediaItem } from './MediaItem';

/**
 * 日记数据模型
 * 表示一篇完整的日记
 */
export interface Diary {
  /** 日记唯一标识 */
  id: string;
  /** 日记标题 */
  title: string;
  /** 文字内容 */
  content: string;
  /** 日记类型 */
  type: DiaryType;
  /** 标签列表（如：["恋爱", "约会"]） */
  tags: string[];
  /** 媒体文件列表 */
  mediaItems: MediaItem[];
  /** 创建时间戳 */
  createdAt: number;
  /** 更新时间戳 */
  updatedAt: number;
  /** 是否置顶 */
  isPinned: boolean;
  /** 可选：心情记录 */
  mood?: string;
}

/**
 * 创建新日记
 */
export function createDiary(
  title: string,
  content: string,
  type: DiaryType,
  tags: string[] = [],
  mediaItems: MediaItem[] = []
): Diary {
  const now = Date.now();
  return {
    id: generateDiaryId(),
    title,
    content,
    type,
    tags,
    mediaItems,
    createdAt: now,
    updatedAt: now,
    isPinned: false
  };
}

/**
 * 生成日记唯一标识
 */
function generateDiaryId(): string {
  return `diary_${Date.now()}_${Math.random().toString(36).substring(2, 9)}`;
}

/**
 * 克隆日记（用于编辑）
 */
export function cloneDiary(diary: Diary): Diary {
  return {
    id: diary.id,
    title: diary.title,
    content: diary.content,
    type: diary.type,
    tags: [...diary.tags],
    mediaItems: [...diary.mediaItems],
    createdAt: diary.createdAt,
    updatedAt: diary.updatedAt,
    isPinned: diary.isPinned,
    mood: diary.mood
  };
}

/**
 * 检查日记是否包含指定标签
 */
export function hasTag(diary: Diary, tag: string): boolean {
  return diary.tags.includes(tag);
}

/**
 * 检查日记标题是否匹配搜索关键词
 */
export function titleMatches(diary: Diary, keyword: string): boolean {
  return diary.title.toLowerCase().includes(keyword.toLowerCase());
}

/**
 * 格式化创建时间显示
 */
export function formatCreatedTime(timestamp: number): string {
  const date = new Date(timestamp);
  const now = new Date();
  const diff = now.getTime() - date.getTime();
  const days = Math.floor(diff / (1000 * 60 * 60 * 24));

  if (days === 0) {
    return '今天';
  } else if (days === 1) {
    return '昨天';
  } else if (days < 7) {
    return `${days}天前`;
  } else {
    return `${date.getMonth() + 1}月${date.getDate()}日`;
  }
}

/**
 * 格式化完整时间显示
 */
export function formatFullTime(timestamp: number): string {
  const date = new Date(timestamp);
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  const hours = String(date.getHours()).padStart(2, '0');
  const minutes = String(date.getMinutes()).padStart(2, '0');
  return `${year}-${month}-${day} ${hours}:${minutes}`;
}
