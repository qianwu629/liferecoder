# M3 组件调试指南

## 🎯 问题定位

如果无法预览或编译，按以下步骤找出问题组件：

### 方法 A：使用 ComponentTestPage

1. **打开测试页面**
   - 在 DevEco Studio 中打开 `entry/src/main/ets/pages/ComponentTestPage.ets`
   - 尝试预览此页面（应该能正常预览）

2. **逐个测试组件**
   - 在文件中找到 `// ==================== 第1步`
   - 逐个取消注释 `import` 语句
   - 每次取消注释后，**保存文件** (Ctrl+S)
   - 查看是否能预览

3. **定位问题**
   - 当某一步骤取消注释后无法预览
   - 该步骤对应的组件就是问题所在

---

### 方法 B：简化 HomePage 临时恢复

如果测试页面也无法预览，说明主题文件本身有问题：

1. **恢复原始 HomePage**
   - 将 `HomePage.ets` 的内容替换为原始版本
   - 保存并尝试预览

2. **逐步添加主题文件**
   ```typescript
   // 第1步：只导入颜色
   import { LightColorScheme } from '../theme/ColorTokens';

   // 第2步：添加形状
   import { M3CornerRadius } from '../theme/ShapeTokens';

   // 第3步：添加其他...
   ```

---

## 🐛 常见问题修复

### 问题1：导入循环

**症状**: 预览器报错 "检测到循环导入"

**解决**: 检查组件间是否相互导入，例如：
- M3TopAppBar 导入 M3Button
- M3Button 导入 M3TopAppBar

### 问题2：类型不匹配

**症状**: 报错 "类型不兼容"

**解决**: 检查组件间的接口定义是否一致

### 问题3：枚举未导出

**症状**: 报错 "找不到枚举"

**解决**: 确保所有使用的枚举都用 `export enum` 导出

---

## 📋 测试检查清单

- [ ] 测试页面能否正常预览
- [ ] 第1步：主题文件导入
- [ ] 第2步：M3Card
- [ ] 第3步：M3Button
- [ ] 第4步：M3FAB
- [ ] 第5步：M3TextField
- [ ] 第6步：M3TextArea
- [ ] 第7步：M3Chip
- [ ] 第8步：M3TopAppBar
- [ ] 第9步：M3NavigationBar
- [ ] 第10步：工具类

---

## 🔧 紧急恢复方案

如果需要立即恢复项目功能，可以：

1. **删除或重命名 M3 组件目录**
   ```bash
   mv entry/src/main/ets/components/m3 entry/src/main/ets/components/m3_backup
   ```

2. **恢复原始页面**
   ```bash
   git checkout entry/src/main/ets/pages/HomePage.ets
   git checkout entry/src/main/ets/pages/CreatePage.ets
   ```

3. **逐步重新引入**
   确认每个组件可正常工作后，再引入下一个
