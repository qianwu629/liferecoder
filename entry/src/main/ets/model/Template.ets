import { DiaryType } from './DiaryType';
import { Template, CardStyle } from './TemplateTypes';

// 导出类型
export type { Template, CardStyle };

/**
 * 模板配置集合
 * 定义7种日记类型的完整样式
 */
export const Templates: Map<DiaryType, Template> = new Map([
  [DiaryType.LOVE, createLoveTemplate()],
  [DiaryType.GROWTH, createGrowthTemplate()],
  [DiaryType.SCHOOL, createSchoolTemplate()],
  [DiaryType.WORK, createWorkTemplate()],
  [DiaryType.LIFE, createLifeTemplate()],
  [DiaryType.TRAVEL, createTravelTemplate()],
  [DiaryType.CUSTOM, createCustomTemplate()]
]);

/**
 * 创建恋爱日记模板
 */
function createLoveTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#FFB6C1',
    backgroundGradientEnd: '#FFC0CB',
    borderColor: '#FF69B4',
    borderWidth: 3,
    borderRadius: 20,
    shadowColor: '#FF69B440',
    shadowRadius: 10,
    hasTexture: false,
    decorationPosition: 'bottom-right'
  };

  return {
    type: DiaryType.LOVE,
    name: '恋爱日记',
    primaryColor: '#FF69B4',
    secondaryColor: '#FFB6C1',
    backgroundColor: '#FFF0F5',
    textColor: '#8B4513',
    iconResource: 'heart',
    cardStyle: cardStyle,
    fontWeight: 500,
    titleFontSize: 20,
    contentFontSize: 16
  };
}

/**
 * 创建变强日记模板
 */
function createGrowthTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#1E3A8A',
    backgroundGradientEnd: '#1E40AF',
    borderColor: '#F59E0B',
    borderWidth: 2,
    borderRadius: 12,
    shadowColor: '#F59E0B60',
    shadowRadius: 8,
    hasTexture: false,
    decorationPosition: 'top-left'
  };

  return {
    type: DiaryType.GROWTH,
    name: '变强日记',
    primaryColor: '#1E3A8A',
    secondaryColor: '#F59E0B',
    backgroundColor: '#0F172A',
    textColor: '#F8FAFC',
    iconResource: 'bolt',
    cardStyle: cardStyle,
    fontWeight: 700,
    titleFontSize: 22,
    contentFontSize: 16
  };
}

/**
 * 创建上学日记模板
 */
function createSchoolTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#FFFFFF',
    backgroundGradientEnd: '#F8FAFC',
    borderColor: '#3B82F6',
    borderWidth: 2,
    borderRadius: 8,
    shadowColor: '#3B82F630',
    shadowRadius: 6,
    hasTexture: true,
    decorationPosition: 'top-left'
  };

  return {
    type: DiaryType.SCHOOL,
    name: '上学日记',
    primaryColor: '#3B82F6',
    secondaryColor: '#FCD34D',
    backgroundColor: '#EFF6FF',
    textColor: '#1E40AF',
    iconResource: 'book',
    cardStyle: cardStyle,
    fontWeight: 400,
    titleFontSize: 20,
    contentFontSize: 15
  };
}

/**
 * 创建工作日记模板
 */
function createWorkTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#FFFFFF',
    backgroundGradientEnd: '#F1F5F9',
    borderColor: '#CBD5E1',
    borderWidth: 1,
    borderRadius: 8,
    shadowColor: '#00000010',
    shadowRadius: 4,
    hasTexture: false,
    decorationPosition: 'none'
  };

  return {
    type: DiaryType.WORK,
    name: '工作日记',
    primaryColor: '#2563EB',
    secondaryColor: '#64748B',
    backgroundColor: '#F8FAFC',
    textColor: '#334155',
    iconResource: 'briefcase',
    cardStyle: cardStyle,
    fontWeight: 500,
    titleFontSize: 18,
    contentFontSize: 15
  };
}

/**
 * 创建生活日记模板
 */
function createLifeTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#FEF3C7',
    backgroundGradientEnd: '#FDE68A',
    borderColor: '#10B981',
    borderWidth: 2,
    borderRadius: 16,
    shadowColor: '#10B98130',
    shadowRadius: 8,
    hasTexture: true,
    decorationPosition: 'bottom-left'
  };

  return {
    type: DiaryType.LIFE,
    name: '生活日记',
    primaryColor: '#10B981',
    secondaryColor: '#FEF3C7',
    backgroundColor: '#ECFDF5',
    textColor: '#065F46',
    iconResource: 'coffee',
    cardStyle: cardStyle,
    fontWeight: 400,
    titleFontSize: 19,
    contentFontSize: 15
  };
}

/**
 * 创建旅游日记模板
 */
function createTravelTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#F97316',
    backgroundGradientEnd: '#06B6D4',
    borderColor: '#F97316',
    borderWidth: 0,
    borderRadius: 16,
    shadowColor: '#F9731640',
    shadowRadius: 12,
    hasTexture: false,
    decorationPosition: 'top-right'
  };

  return {
    type: DiaryType.TRAVEL,
    name: '旅游日记',
    primaryColor: '#F97316',
    secondaryColor: '#06B6D4',
    backgroundColor: '#FFEDD5',
    textColor: '#7C2D12',
    iconResource: 'airplane',
    cardStyle: cardStyle,
    fontWeight: 600,
    titleFontSize: 21,
    contentFontSize: 16
  };
}

/**
 * 创建自定义日记模板
 */
function createCustomTemplate(): Template {
  let cardStyle: CardStyle = {
    backgroundGradientStart: '#FFFFFF',
    backgroundGradientEnd: '#F9FAFB',
    borderColor: '#3B82F6',
    borderWidth: 2,
    borderRadius: 8,
    shadowColor: '#3B82F620',
    shadowRadius: 6,
    hasTexture: false,
    decorationPosition: 'none'
  };

  return {
    type: DiaryType.CUSTOM,
    name: '自定义日记',
    primaryColor: '#3B82F6',
    secondaryColor: '#E5E7EB',
    backgroundColor: '#FFFFFF',
    textColor: '#1F2937',
    iconResource: 'square',
    cardStyle: cardStyle,
    fontWeight: 400,
    titleFontSize: 18,
    contentFontSize: 15
  };
}

/**
 * 获取指定类型的模板配置
 */
export function getTemplate(type: DiaryType): Template {
  return Templates.get(type) || createCustomTemplate();
}

/**
 * 获取所有模板列表
 */
export function getAllTemplates(): Template[] {
  return Array.from(Templates.values());
}
