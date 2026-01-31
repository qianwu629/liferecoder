import { MediaType } from './MediaType';

export { MediaType };

/**
 * 媒体项数据模型
 * 表示日记中的单个媒体文件（图片/视频/音频）
 */
export interface MediaItem {
  /** 媒体唯一标识 */
  id: string;
  /** 媒体类型 */
  type: MediaType;
  /** 本地文件URI */
  uri: string;
  /** 缩略图URI（视频/音频可选） */
  thumbnailUri?: string;
  /** 时长（视频/音频，单位：秒） */
  duration?: number;
  /** 文件大小（字节） */
  size: number;
  /** 宽度（图片/视频，单位：px） */
  width?: number;
  /** 高度（图片/视频，单位：px） */
  height?: number;
  /** 压缩后文件大小（字节） */
  compressedSize?: number;
  /** 创建时间戳 */
  createdAt: number;
}

/**
 * 创建新的媒体项
 */
export function createMediaItem(
  type: MediaType,
  uri: string,
  size: number
): MediaItem {
  return {
    id: generateMediaId(),
    type,
    uri,
    size,
    createdAt: Date.now()
  };
}

/**
 * 生成媒体唯一标识
 */
function generateMediaId(): string {
  return `media_${Date.now()}_${Math.random().toString(36).substring(2, 9)}`;
}

/**
 * 格式化文件大小显示
 */
export function formatFileSize(bytes: number): string {
  if (bytes < 1024) return `${bytes} B`;
  if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
}

/**
 * 格式化时长显示
 */
export function formatDuration(seconds: number): string {
  const mins = Math.floor(seconds / 60);
  const secs = Math.floor(seconds % 60);
  return `${mins}:${secs.toString().padStart(2, '0')}`;
}
