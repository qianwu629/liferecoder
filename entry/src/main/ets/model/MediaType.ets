/**
 * 媒体类型枚举
 * 定义支持的媒体文件类型
 */
export enum MediaType {
  /** 图片类型 */
  IMAGE = 'image',
  /** 视频类型 */
  VIDEO = 'video',
  /** 音频类型 */
  AUDIO = 'audio'
}

/**
 * 媒体类型显示名称映射
 */
export const MediaTypeNames: Map<MediaType, string> = new Map([
  [MediaType.IMAGE, '图片'],
  [MediaType.VIDEO, '视频'],
  [MediaType.AUDIO, '音频']
]);

/**
 * 获取媒体类型的显示名称
 */
export function getMediaTypeName(type: MediaType): string {
  return MediaTypeNames.get(type) || '未知类型';
}

/**
 * 根据文件扩展名判断媒体类型
 */
export function getMediaTypeFromExtension(extension: string): MediaType | null {
  const ext = extension.toLowerCase();
  const imageExts = ['.jpg', '.jpeg', '.png', '.gif', '.bmp', '.webp'];
  const videoExts = ['.mp4', '.mov', '.avi', '.mkv', '.flv'];
  const audioExts = ['.mp3', '.m4a', '.aac', '.wav', '.ogg'];

  if (imageExts.includes(ext)) return MediaType.IMAGE;
  if (videoExts.includes(ext)) return MediaType.VIDEO;
  if (audioExts.includes(ext)) return MediaType.AUDIO;

  return null;
}
