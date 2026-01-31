import { DiaryType } from '../model/DiaryType';
import { getTemplate, getAllTemplates, Template, CardStyle } from '../model/Template';

/**
 * 模板服务类
 * 负责模板配置和主题管理
 */
export class TemplateService {
  private static instance: TemplateService;
  private currentTemplate: Template | null = null;

  private constructor() {}

  /**
   * 获取 TemplateService 单例实例
   */
  static getInstance(): TemplateService {
    if (!TemplateService.instance) {
      TemplateService.instance = new TemplateService();
    }
    return TemplateService.instance;
  }

  /**
   * 获取指定类型的模板
   */
  getTemplate(type: DiaryType): Template {
    return getTemplate(type);
  }

  /**
   * 获取所有模板
   */
  getAllTemplates(): Template[] {
    return getAllTemplates();
  }

  /**
   * 设置当前模板
   */
  setCurrentTemplate(template: Template): void {
    this.currentTemplate = template;
  }

  /**
   * 获取当前模板
   */
  getCurrentTemplate(): Template | null {
    return this.currentTemplate;
  }

  /**
   * 获取模板的主色调
   */
  getPrimaryColor(type: DiaryType): string {
    return this.getTemplate(type).primaryColor;
  }

  /**
   * 获取模板的背景色
   */
  getBackgroundColor(type: DiaryType): string {
    return this.getTemplate(type).backgroundColor;
  }

  /**
   * 获取模板的文字颜色
   */
  getTextColor(type: DiaryType): string {
    return this.getTemplate(type).textColor;
  }

  /**
   * 获取模板的卡片样式
   */
  getCardStyle(type: DiaryType): CardStyle {
    return this.getTemplate(type).cardStyle;
  }
}

// 导出单例
export const templateService = TemplateService.getInstance();
