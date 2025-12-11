# Obsidian 插件开发指南

## 🚀 快速开始

### 1. 找到你的 Obsidian Vault 路径

**方法一：通过 Obsidian 界面**
1. 打开 Obsidian
2. 设置 (Ctrl+,) → 关于 → 查看 "Vault 路径"
3. 记录这个路径，例如：`C:\Users\YourName\Documents\MyVault`

**方法二：通过插件文件夹**
1. 打开 Obsidian
2. 设置 → 第三方插件 → 已安装插件 → "打开插件文件夹" 按钮
3. 这会直接打开插件目录

### 2. 安装插件到 Obsidian

```powershell
# 替换为你的实际 vault 路径
.\install-plugin.ps1 -VaultPath "C:\Users\YourName\Documents\MyVault"
```

### 3. 启用插件

1. 打开 Obsidian
2. 设置 → 第三方插件
3. 找到 "Mousewheel Image zoom" 并启用
4. 点击设置图标配置插件

## 🔧 开发模式

### 方法一：自动监听模式（推荐）

```powershell
# 启动开发模式，自动监听文件变化
.\dev-mode.ps1 -VaultPath "C:\Users\YourName\Documents\MyVault"
```

这会：
- 启动 `npm run dev`（Rollup 监听模式）
- 监听 `main.js` 文件变化
- 自动复制更新的文件到 Obsidian 插件目录

### 方法二：手动更新模式

```powershell
# 手动构建并更新
.\quick-update.ps1 -VaultPath "C:\Users\YourName\Documents\MyVault"
```

### 方法三：传统开发模式

```bash
# 启动监听模式
npm run dev

# 在另一个终端手动复制文件
# 每次修改后运行：
copy main.js "C:\Users\YourName\Documents\MyVault\.obsidian\plugins\mousewheel-image-zoom\"
```

## 🔄 重新加载插件

在 Obsidian 中重新加载插件的方法：

1. **快捷键**：`Ctrl+R`（重新加载整个应用）
2. **开发者工具**：`Ctrl+Shift+I` → Console → `app.plugins.disablePlugin('mousewheel-image-zoom'); app.plugins.enablePlugin('mousewheel-image-zoom')`
3. **手动**：设置 → 第三方插件 → 禁用再启用插件

## 📁 文件结构

```
你的项目目录/
├── main.ts              # 源代码
├── src/util.ts          # 工具函数
├── main.js              # 编译后的代码（自动生成）
├── manifest.json        # 插件清单
└── 开发脚本/
    ├── install-plugin.ps1    # 安装插件
    ├── dev-mode.ps1          # 开发模式
    └── quick-update.ps1      # 快速更新

你的 Obsidian Vault/
└── .obsidian/
    └── plugins/
        └── mousewheel-image-zoom/
            ├── main.js       # 复制的文件
            ├── manifest.json # 复制的文件
            └── styles.css    # 复制的文件
```

## 🐛 调试技巧

### 1. 开发者工具
- 按 `Ctrl+Shift+I` 打开开发者工具
- 在 Console 中查看错误信息
- 使用 `console.log()` 调试

### 2. 插件重新加载
```javascript
// 在开发者工具 Console 中运行
app.plugins.disablePlugin('mousewheel-image-zoom');
app.plugins.enablePlugin('mousewheel-image-zoom');
```

### 3. 查看插件状态
```javascript
// 查看插件是否加载
app.plugins.plugins['mousewheel-image-zoom']

// 查看插件设置
app.plugins.plugins['mousewheel-image-zoom'].settings
```

## 🔧 常用开发命令

```bash
# 安装依赖
npm install

# 开发模式（监听文件变化）
npm run dev

# 生产构建
npm run build

# 运行测试
npm test
```

## 📝 添加新功能的流程

1. **修改代码**：编辑 `main.ts` 或 `src/util.ts`
2. **测试**：运行 `npm test` 确保没有破坏现有功能
3. **构建**：自动构建（如果使用 dev-mode）或手动运行 `npm run build`
4. **更新插件**：文件会自动复制到 Obsidian（如果使用 dev-mode）
5. **重新加载**：在 Obsidian 中按 `Ctrl+R` 重新加载
6. **测试功能**：在 Obsidian 中测试新功能

## 🎯 当前功能

- ✅ 鼠标滚轮缩放图片（原功能）
- ✅ 自动粘贴图片尺寸（新功能）
- ✅ 可配置的默认尺寸（280px）
- ✅ 支持 Obsidian 和 Markdown 格式图片

## 🚀 下一步开发

你现在可以：
1. 测试现有功能
2. 添加新功能
3. 实时看到效果
4. 快速迭代开发

有任何问题随时问我！