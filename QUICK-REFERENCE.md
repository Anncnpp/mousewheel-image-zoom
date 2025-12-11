# 快速参考

## 🎯 功能速查

| 功能 | 操作方式 | 效果 |
|-----|---------|------|
| 滚轮缩放 | Alt + 滚轮 | 放大/缩小图片 |
| 粘贴图片 | Ctrl+V | 自动添加尺寸 |
| 拖拽图片 | 拖拽到笔记 | 自动添加尺寸 |
| 多图粘贴 | 选中多图 + Ctrl+V | 全部添加尺寸 |
| 多图拖拽 | 选中多图 + 拖拽 | 全部添加尺寸 |

## ⚙️ 设置位置

设置 → 第三方插件 → Mousewheel Image zoom → 设置图标

## 🔧 关键设置

| 设置项 | 默认值 | 说明 |
|-------|--------|------|
| Auto-size pasted images | 开启 | 是否自动添加尺寸 |
| Auto paste size | 280px | 默认图片尺寸 |
| Trigger Key | Alt | 滚轮缩放触发键 |
| Step size | 25px | 每次缩放步长 |

## 📋 支持格式

```markdown
# Obsidian 格式
![[image.png]] → ![[image.png|280]]

# Markdown 格式
![](image.png) → ![|280](image.png)

# 带属性
![[image.png|ctr]] → ![[image.png|ctr|280]]
```

## ⌨️ 快捷键

| 操作 | 快捷键 |
|-----|--------|
| 粘贴 | Ctrl+V |
| 重新加载插件 | Ctrl+R |
| 开发者工具 | Ctrl+Shift+I |

## 🎯 常用场景

### 批量导入图片
1. 选中多张图片
2. 拖拽到笔记
3. 自动统一尺寸 ✅

### 调整单张图片
1. 按住 Alt
2. 鼠标悬停图片
3. 滚轮调整大小 ✅

### 临时禁用
1. 打开设置
2. 关闭 "Auto-size pasted images"
3. 粘贴图片（不添加尺寸）

## 🐛 故障排除

| 问题 | 解决方案 |
|-----|---------|
| 图片没有自动添加尺寸 | 检查开关是否开启 |
| 拖拽不生效 | 重新加载插件 (Ctrl+R) |
| 滚轮缩放不工作 | 检查触发键设置 |
| 多图只有一张生效 | 更新到最新版本 |

## 🔄 更新插件

```powershell
# 在项目目录运行
.\update.ps1
```

然后在 Obsidian 中按 Ctrl+R 重新加载。

## 📚 更多文档

- [完整功能说明](FEATURES.md)
- [开发指南](DEVELOPMENT.md)
- [更新日志](CHANGELOG.md)
- [测试文档](test-autopaste.md)