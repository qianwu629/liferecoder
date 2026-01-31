import { DiaryType } from './DiaryType';

/**
 * 卡片样式配置
 */
export interface CardStyle {
  backgroundGradientStart: string;
  backgroundGradientEnd: string;
  borderColor: string;
  borderWidth: number;
  borderRadius: number;
  shadowColor: string;
  shadowRadius: number;
  hasTexture: boolean;
  decorationPosition?: 'top-left' | 'top-right' | 'bottom-left' | 'bottom-right' | 'none';
}

/**
 * 模板配置数据模型
 */
export interface Template {
  type: DiaryType;
  name: string;
  primaryColor: string;
  secondaryColor: string;
  backgroundColor: string;
  textColor: string;
  iconResource: string;
  cardStyle: CardStyle;
  fontFamily?: string;
  fontWeight: number | string;
  titleFontSize: number;
  contentFontSize: number;
}
