# 🚀 Obsidian 插件开发 - 快速开始

## 一键设置（推荐）

```powershell
# 1. 运行一键设置脚本
.\setup.ps1
```

这个脚本会：
- ✅ 构建插件
- ✅ 询问你的 Obsidian vault 路径
- ✅ 自动安装插件到 Obsidian
- ✅ 保存路径供后续使用

## 开发模式

```powershell
# 2. 启动开发模式（自动监听文件变化）
.\dev.ps1
```

开发模式功能：
- 🔄 自动监听代码变化
- 📁 自动复制文件到 Obsidian
- 🔧 实时重新构建
- ⚡ 快速迭代开发

## 手动更新

```powershell
# 如果需要手动更新
.\quick-update.ps1 -VaultPath "你的vault路径"
```

## 在 Obsidian 中启用插件

1. 打开 Obsidian
2. 设置 (Ctrl+,) → 第三方插件
3. 找到 "Mousewheel Image zoom" 并启用
4. 点击设置图标配置插件

## 🎯 测试新功能

### 自动粘贴图片尺寸功能

1. **启用功能**：
   - 插件设置 → "Auto-size pasted images" 开关 → 开启
   - "Auto paste size" 滑块 → 设置为 280

2. **测试步骤**：
   - 复制一张图片到剪贴板
   - 在 Obsidian 笔记中粘贴 (Ctrl+V)
   - 图片应该自动带有 `|280` 尺寸标记

3. **支持格式**：
   - Obsidian 格式：`![[image.png]]` → `![[image.png|280]]`
   - Markdown 格式：`![](image.png)` → `![|280](image.png)`

### 原有滚轮缩放功能

1. 按住 Alt 键（或设置的其他键）
2. 鼠标悬停在图片上
3. 滚动鼠标滚轮放大/缩小图片

## 🔧 开发技巧

### 重新加载插件
- **快捷键**：`Ctrl+R`（重新加载整个 Obsidian）
- **开发者工具**：`Ctrl+Shift+I` 打开控制台调试

### 查看日志
```javascript
// 在开发者工具控制台中
console.log(app.plugins.plugins['mousewheel-image-zoom']);
```

### 调试设置
```javascript
// 查看当前设置
app.plugins.plugins['mousewheel-image-zoom'].settings
```

## 📁 项目结构

```
项目目录/
├── main.ts              # 主要源代码
├── src/util.ts          # 工具函数
├── main.js              # 编译后的代码
├── manifest.json        # 插件清单
├── setup.ps1            # 一键设置脚本
├── dev.ps1              # 开发模式脚本
└── vault-path.txt       # 保存的 vault 路径
```

## 🎉 成功标志

如果一切正常，你应该看到：

1. ✅ 插件在 Obsidian 中成功加载
2. ✅ 设置界面有新的自动粘贴选项
3. ✅ 粘贴图片时自动添加 `|280` 尺寸
4. ✅ 原有的滚轮缩放功能正常工作

## 🆘 遇到问题？

1. **构建失败**：检查 Node.js 和 npm 是否正确安装
2. **找不到 vault**：确保 Obsidian vault 路径正确
3. **插件不加载**：检查 Obsidian 是否启用了第三方插件
4. **功能不工作**：打开开发者工具查看错误信息

---

**下一步**：开始添加你想要的新功能！修改 `main.ts`，保存后会自动更新到 Obsidian。