import image from '@ohos.multimedia.image';
import fs from '@ohos.file.fs';
import { MediaItem } from '../model/MediaItem';
import { MediaType } from '../model/MediaType';
import { CustomError } from '../utils/CustomError';

/**
 * 媒体错误类
 */
export class MediaError extends CustomError {
  constructor(message: string, code: string = 'MEDIA_ERROR') {
    super(message, code);
    this.name = 'MediaError';
  }
}

/**
 * 视频信息接口
 */
interface VideoInfo {
  duration: number;
  width: number;
  height: number;
  size: number;
}

/**
 * 音频信息接口
 */
interface AudioInfo {
  duration: number;
  size: number;
}

/**
 * 图片尺寸接口
 */
interface ImageSize {
  width: number;
  height: number;
}

/**
 * 图片解码选项接口
 */
interface ImageDecodeOptions {
  editable: boolean;
  desiredSize: ImageSize;
}

/**
 * 图片打包选项接口
 */
interface ImagePackOptions {
  format: string;
  quality: number;
}

/**
 * 媒体服务类
 * 负责媒体文件的压缩、存储和加载
 */
export class MediaService {
  private static instance: MediaService;
  private context: Context | null = null;

  // 媒体文件存储目录
  private readonly IMAGE_DIR = 'images';
  private readonly VIDEO_DIR = 'videos';
  private readonly AUDIO_DIR = 'audio';

  // 压缩配置
  private readonly IMAGE_MAX_WIDTH = 1080;
  private readonly IMAGE_QUALITY = 80;
  private readonly VIDEO_MAX_DURATION = 60; // 秒
  private readonly AUDIO_MAX_DURATION = 300; // 秒（5分钟）
  private readonly VIDEO_BITRATE = 2000000; // 2Mbps
  private readonly AUDIO_BITRATE = 64000; // 64kbps

  private constructor() {}

  /**
   * 获取 MediaService 单例实例
   */
  static getInstance(): MediaService {
    if (!MediaService.instance) {
      MediaService.instance = new MediaService();
    }
    return MediaService.instance;
  }

  /**
   * 初始化服务
   */
  initialize(context: Context): void {
    this.context = context;
    this.createDirectories();
    console.info('[MediaService] 初始化成功');
  }

  /**
   * 创建存储目录
   */
  private createDirectories(): void {
    try {
      if (!this.context) return;

      let filesDir = this.context.filesDir;
      let dirs: string[] = [];
      dirs.push(`${filesDir}/${this.IMAGE_DIR}`);
      dirs.push(`${filesDir}/${this.VIDEO_DIR}`);
      dirs.push(`${filesDir}/${this.AUDIO_DIR}`);

      dirs.forEach((dir: string) => {
        if (!fs.accessSync(dir)) {
          fs.mkdirSync(dir);
          console.info(`[MediaService] 创建目录: ${dir}`);
        }
      });
    } catch (error) {
      console.error('[MediaService] 创建目录失败:', error);
    }
  }

  /**
   * 压缩并保存图片
   */
  async compressAndSaveImage(uri: string, diaryId: string): Promise<MediaItem> {
    try {
      console.info('[MediaService] 开始压缩图片:', uri);

      // 创建图片源
      let imageSource = image.createImageSource(uri);
      let imageInfo = await imageSource.getImageInfo();

      // 计算缩放比例
      let scale = 1;
      if (imageInfo.size.width > this.IMAGE_MAX_WIDTH) {
        scale = this.IMAGE_MAX_WIDTH / imageInfo.size.width;
      }

      // 解码为 PixelMap
      let size: ImageSize = {
        width: Math.floor(imageInfo.size.width * scale),
        height: Math.floor(imageInfo.size.height * scale)
      };
      let options: ImageDecodeOptions = {
        editable: true,
        desiredSize: size
      };

      let pixelMap = await imageSource.createPixelMap(options);

      // 压缩为 JPEG
      let packer = image.createImagePacker();
      let packArgs: ImagePackOptions = {
        format: 'image/jpeg',
        quality: this.IMAGE_QUALITY
      };

      let data = await packer.packing(pixelMap, packArgs);

      // 保存文件
      let mediaId = this.generateMediaId();
      let fileName = `${mediaId}.jpg`;
      let filePath = this.getFilePath(diaryId, MediaType.IMAGE, fileName);

      await this.saveDataToFile(data, filePath);

      // 生成缩略图
      let thumbnailUri = await this.generateThumbnail(pixelMap, diaryId, mediaId);

      // 创建 MediaItem
      let mediaItem: MediaItem = {
        id: mediaId,
        type: MediaType.IMAGE,
        uri: `file://${filePath}`,
        thumbnailUri: thumbnailUri,
        size: data.byteLength,
        compressedSize: data.byteLength,
        width: Math.floor(imageInfo.size.width * scale),
        height: Math.floor(imageInfo.size.height * scale),
        createdAt: Date.now()
      };

      console.info('[MediaService] 图片压缩完成:', mediaItem);
      return mediaItem;
    } catch (error) {
      console.error('[MediaService] 图片压缩失败:', error);
      throw new MediaError('图片压缩失败');
    }
  }

  /**
   * 压缩并保存视频
   */
  async compressAndSaveVideo(uri: string, diaryId: string): Promise<MediaItem> {
    try {
      console.info('[MediaService] 开始处理视频:', uri);

      // 获取视频信息
      let videoInfo = await this.getVideoInfo(uri);

      if (videoInfo.duration > this.VIDEO_MAX_DURATION) {
        throw new MediaError(`视频时长超过限制（${this.VIDEO_MAX_DURATION}秒）`);
      }

      // TODO: 实现视频压缩
      // 目前直接复制文件到目标位置
      let mediaId = this.generateMediaId();
      let fileName = `${mediaId}.mp4`;
      let filePath = this.getFilePath(diaryId, MediaType.VIDEO, fileName);

      await this.copyFile(uri.replace('file://', ''), filePath);

      // 生成缩略图（提取第一帧）
      let thumbnailUri = await this.extractVideoThumbnail(uri, diaryId, mediaId);

      let mediaItem: MediaItem = {
        id: mediaId,
        type: MediaType.VIDEO,
        uri: `file://${filePath}`,
        thumbnailUri: thumbnailUri,
        duration: videoInfo.duration,
        size: videoInfo.size,
        width: videoInfo.width,
        height: videoInfo.height,
        createdAt: Date.now()
      };

      console.info('[MediaService] 视频处理完成:', mediaItem);
      return mediaItem;
    } catch (error) {
      console.error('[MediaService] 视频处理失败:', error);
      throw new MediaError('视频处理失败');
    }
  }

  /**
   * 保存音频
   */
  async saveAudio(uri: string, diaryId: string): Promise<MediaItem> {
    try {
      console.info('[MediaService] 开始处理音频:', uri);

      // 获取音频信息
      let audioInfo = await this.getAudioInfo(uri);

      if (audioInfo.duration > this.AUDIO_MAX_DURATION) {
        throw new MediaError(`音频时长超过限制（${this.AUDIO_MAX_DURATION}秒）`);
      }

      // 复制文件到目标位置
      let mediaId = this.generateMediaId();
      let fileName = `${mediaId}.m4a`;
      let filePath = this.getFilePath(diaryId, MediaType.AUDIO, fileName);

      await this.copyFile(uri.replace('file://', ''), filePath);

      let mediaItem: MediaItem = {
        id: mediaId,
        type: MediaType.AUDIO,
        uri: `file://${filePath}`,
        duration: audioInfo.duration,
        size: audioInfo.size,
        createdAt: Date.now()
      };

      console.info('[MediaService] 音频处理完成:', mediaItem);
      return mediaItem;
    } catch (error) {
      console.error('[MediaService] 音频处理失败:', error);
      throw new MediaError('音频处理失败');
    }
  }

  /**
   * 删除媒体文件
   */
  async deleteMediaItem(diaryId: string, mediaItem: MediaItem): Promise<void> {
    try {
      // 删除主文件
      let uri = mediaItem.uri.replace('file://', '');
      if (fs.accessSync(uri)) {
        fs.unlinkSync(uri);
      }

      // 删除缩略图
      if (mediaItem.thumbnailUri) {
        let thumbUri = mediaItem.thumbnailUri.replace('file://', '');
        if (fs.accessSync(thumbUri)) {
          fs.unlinkSync(thumbUri);
        }
      }

      console.info('[MediaService] 删除媒体文件:', mediaItem.id);
    } catch (error) {
      console.error('[MediaService] 删除媒体文件失败:', error);
    }
  }

  /**
   * 获取文件路径
   */
  private getFilePath(diaryId: string, mediaType: MediaType, fileName: string): string {
    if (!this.context) {
      throw new MediaError('MediaService 未初始化');
    }

    let filesDir = this.context.filesDir;
    let typeDir = '';

    switch (mediaType) {
      case MediaType.IMAGE:
        typeDir = this.IMAGE_DIR;
        break;
      case MediaType.VIDEO:
        typeDir = this.VIDEO_DIR;
        break;
      case MediaType.AUDIO:
        typeDir = this.AUDIO_DIR;
        break;
    }

    return `${filesDir}/${typeDir}/${diaryId}/${fileName}`;
  }

  /**
   * 生成媒体ID
   */
  private generateMediaId(): string {
    return `media_${Date.now()}_${Math.random().toString(36).substring(2, 9)}`;
  }

  /**
   * 保存数据到文件
   */
  private async saveDataToFile(data: ArrayBuffer, filePath: string): Promise<void> {
    try {
      let dir = filePath.substring(0, filePath.lastIndexOf('/'));
      if (!fs.accessSync(dir)) {
        fs.mkdirSync(dir);
      }

      let file = fs.openSync(filePath, fs.OpenMode.CREATE | fs.OpenMode.WRITE_ONLY);
      fs.writeSync(file.fd, data);
      fs.closeSync(file);

      console.info('[MediaService] 文件保存成功:', filePath);
    } catch (error) {
      console.error('[MediaService] 文件保存失败:', error);
      throw new MediaError('文件保存失败');
    }
  }

  /**
   * 复制文件
   */
  private async copyFile(sourcePath: string, destPath: string): Promise<void> {
    try {
      let dir = destPath.substring(0, destPath.lastIndexOf('/'));
      if (!fs.accessSync(dir)) {
        fs.mkdirSync(dir);
      }

      let sourceFile = fs.openSync(sourcePath, fs.OpenMode.READ_ONLY);
      let destFile = fs.openSync(destPath, fs.OpenMode.CREATE | fs.OpenMode.WRITE_ONLY);

      let buffer = new ArrayBuffer(4096);
      let readSize = 0;

      readSize = fs.readSync(sourceFile.fd, buffer);
      while (readSize > 0) {
        fs.writeSync(destFile.fd, buffer, { length: readSize });
        readSize = fs.readSync(sourceFile.fd, buffer);
      }

      fs.closeSync(sourceFile);
      fs.closeSync(destFile);

      console.info('[MediaService] 文件复制成功:', destPath);
    } catch (error) {
      console.error('[MediaService] 文件复制失败:', error);
      throw new MediaError('文件复制失败');
    }
  }

  /**
   * 生成缩略图
   */
  private async generateThumbnail(
    pixelMap: image.PixelMap,
    diaryId: string,
    mediaId: string
  ): Promise<string> {
    try {
      // 缩放到缩略图尺寸
      let thumbnailSize = 200;
      let info = await pixelMap.getImageInfo();
      let scaleX = thumbnailSize / info.size.width;
      let scaleY = thumbnailSize / info.size.height;
      await pixelMap.scale(scaleX, scaleY);

      let packer = image.createImagePacker();
      let data = await packer.packing(pixelMap, { format: 'image/jpeg', quality: 70 });

      let fileName = `${mediaId}_thumb.jpg`;
      let filePath = this.getFilePath(diaryId, MediaType.IMAGE, fileName);
      await this.saveDataToFile(data, filePath);

      return `file://${filePath}`;
    } catch (error) {
      console.error('[MediaService] 生成缩略图失败:', error);
      return '';
    }
  }

  /**
   * 提取视频缩略图
   */
  private async extractVideoThumbnail(
    uri: string,
    diaryId: string,
    mediaId: string
  ): Promise<string> {
    // TODO: 实现视频第一帧提取
    return '';
  }

  /**
   * 获取视频信息
   */
  private async getVideoInfo(uri: string): Promise<VideoInfo> {
    // TODO: 实现视频信息获取
    let info: VideoInfo = {
      duration: 30,
      width: 1920,
      height: 1080,
      size: 10485760
    };
    return info;
  }

  /**
   * 获取音频信息
   */
  private async getAudioInfo(uri: string): Promise<AudioInfo> {
    // TODO: 实现音频信息获取
    let info: AudioInfo = {
      duration: 60,
      size: 1048576
    };
    return info;
  }

  /**
   * 清理指定日记的所有媒体文件
   */
  async cleanupDiaryMedia(diaryId: string): Promise<void> {
    try {
      if (!this.context) return;

      let filesDir = this.context.filesDir;
      let dirs: string[] = [];
      dirs.push(`${filesDir}/${this.IMAGE_DIR}/${diaryId}`);
      dirs.push(`${filesDir}/${this.VIDEO_DIR}/${diaryId}`);
      dirs.push(`${filesDir}/${this.AUDIO_DIR}/${diaryId}`);

      dirs.forEach((dir: string) => {
        if (fs.accessSync(dir)) {
          fs.rmdirSync(dir);
          console.info('[MediaService] 清理日记媒体:', dir);
        }
      });
    } catch (error) {
      console.error('[MediaService] 清理日记媒体失败:', error);
    }
  }
}

// 导出单例
export const mediaService = MediaService.getInstance();
