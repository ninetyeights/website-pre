# Ruby 智能诗歌生成器 🌸

一个展示Ruby面向对象编程特性的创新示例程序。

## 项目简介

这是一个智能诗歌生成器，能够根据不同的主题和风格自动创作诗歌。该程序展示了Ruby语言的多个核心特性：

- **面向对象编程**：类、继承、多态
- **模块化设计**：Module的使用
- **异常处理**：raise和rescue机制
- **数据结构**：Hash和Array的灵活运用
- **字符串处理**：插值、拼接等操作
- **时间处理**：Time类的使用
- **命令行交互**：用户友好的CLI界面

## 功能特性

### 🎨 多种诗歌风格
- **五言绝句** (wuyan) - 传统中文诗歌形式
- **现代自由诗** (modern) - 自由奔放的现代风格
- **俳句** (haiku) - 简洁凝练的日式风格

### 🌍 丰富的主题
- **自然** (nature) - 山川、流水、花鸟虫鱼
- **爱情** (love) - 思念、温暖、永恒誓言
- **科技** (technology) - 代码、创新、未来梦想

### ⚡ 多种使用模式
- 交互式菜单模式
- 命令行快速生成模式
- 批量生成功能
- 随机生成功能

## 安装要求

```bash
# 需要 Ruby 2.0 或更高版本
ruby --version
```

## 使用方法

### 方式一：交互式模式

```bash
ruby poem_generator.rb
```

进入交互式菜单，可以：
1. 自定义生成诗歌（选择主题和风格）
2. 随机生成诗歌
3. 批量生成多首诗歌
4. 查看统计信息
5. 查看帮助文档

### 方式二：命令行快速生成

```bash
# 基本用法
ruby poem_generator.rb [主题] [风格] [数量]

# 示例：生成1首自然主题的现代诗
ruby poem_generator.rb nature modern 1

# 示例：生成3首爱情主题的五言绝句
ruby poem_generator.rb love wuyan 3

# 示例：生成5首科技主题的俳句
ruby poem_generator.rb technology haiku 5
```

### 方式三：作为库使用

```ruby
require_relative 'poem_generator'

# 创建生成器实例
generator = PoemGenerator.new

# 生成单首诗歌
poem = generator.generate(theme: :nature, style: :modern)
puts generator.format_poem(poem)

# 随机生成
random_poem = generator.random_generate
puts generator.format_poem(random_poem)

# 批量生成
poems = generator.generate_multiple(count: 5, theme: :love, style: :haiku)
poems.each { |poem| puts generator.format_poem(poem) }

# 查看统计
stats = generator.stats
puts "已生成: #{stats[:total_generated]} 首诗歌"
```

## 代码结构

```
poem_generator.rb
├── PoemVocabulary (模块)         # 词库管理
├── PoemStyle (基类)              # 诗歌风格抽象类
│   ├── WuyanStyle               # 五言绝句风格
│   ├── ModernStyle              # 现代自由诗风格
│   └── HaikuStyle               # 俳句风格
├── PoemGenerator (主类)          # 诗歌生成器核心
└── PoemCLI (CLI类)               # 命令行交互界面
```

## 示例输出

```
==================================================
  《静谧的月亮》
  风格：现代自由诗 | 主题：nature
  创作时间：2025-11-06 12:34:56
--------------------------------------------------
在静谧的月亮之中
我轻抚着流水
宁静如同花朵般
飘荡在温柔的的心田

山川啊，云彩
让我们一起闪烁
在这璀璨的的世界里
==================================================
```

## 扩展建议

想要扩展这个项目？可以尝试：

1. **添加新的诗歌风格**：继承`PoemStyle`类创建新风格
2. **扩充词库**：在`PoemVocabulary`模块中添加新词汇
3. **新增主题**：添加季节、城市、科幻等新主题
4. **导出功能**：保存诗歌到文件（TXT、JSON、PDF）
5. **AI增强**：集成AI模型提升诗歌质量
6. **Web界面**：创建网页版诗歌生成器
7. **多语言支持**：添加英文、日文等语言
8. **韵律检查**：添加押韵和节奏检测

## 学习要点

通过这个项目，你可以学习：

- 如何设计清晰的类层次结构
- 如何使用模块组织数据
- 如何实现继承和多态
- 如何处理用户输入和异常
- 如何编写可扩展的代码
- Ruby的语法和最佳实践

## 技术亮点

1. **策略模式**：不同的诗歌风格作为独立的策略类
2. **模板方法**：基类定义算法框架，子类实现细节
3. **单一职责**：每个类都有明确的职责
4. **开闭原则**：易于扩展新风格，无需修改现有代码
5. **依赖注入**：通过参数传递依赖关系

## 许可证

本示例代码可自由使用、修改和分发，用于学习和教育目的。

## 贡献

欢迎提交改进建议和新功能！

---

**Stay creative and keep coding!** 🚀
