#!/usr/bin/env ruby
# encoding: utf-8

# 快速演示脚本
# 展示诗歌生成器的各种功能

require_relative 'poem_generator'

puts "\n" + "=" * 70
puts "  🎭 智能诗歌生成器 - 功能演示"
puts "=" * 70

# 创建生成器实例
generator = PoemGenerator.new

# 演示1: 生成不同主题的诗歌
puts "\n📚 演示1: 不同主题的诗歌生成\n"
puts "\n--- 自然主题 ---"
nature_poem = generator.generate(theme: :nature, style: :modern)
puts generator.format_poem(nature_poem)

puts "\n--- 爱情主题 ---"
love_poem = generator.generate(theme: :love, style: :modern)
puts generator.format_poem(love_poem)

puts "\n--- 科技主题 ---"
tech_poem = generator.generate(theme: :technology, style: :modern)
puts generator.format_poem(tech_poem)

# 演示2: 不同风格的诗歌
puts "\n📚 演示2: 不同风格的诗歌生成\n"
puts "\n--- 五言绝句 ---"
wuyan_poem = generator.generate(theme: :nature, style: :wuyan)
puts generator.format_poem(wuyan_poem)

puts "\n--- 俳句 ---"
haiku_poem = generator.generate(theme: :nature, style: :haiku)
puts generator.format_poem(haiku_poem)

# 演示3: 随机生成
puts "\n📚 演示3: 随机生成诗歌\n"
3.times do |i|
  puts "\n--- 随机诗歌 #{i + 1} ---"
  random_poem = generator.random_generate
  puts generator.format_poem(random_poem)
end

# 演示4: 批量生成
puts "\n📚 演示4: 批量生成 (爱情主题俳句)\n"
batch_poems = generator.generate_multiple(count: 3, theme: :love, style: :haiku)
batch_poems.each_with_index do |poem, index|
  puts "\n--- 第 #{index + 1} 首 ---"
  puts generator.format_poem(poem)
end

# 演示5: 统计信息
puts "\n📚 演示5: 统计信息\n"
stats = generator.stats
puts "-" * 70
puts "✓ 总共生成诗歌数量: #{stats[:total_generated]} 首"
puts "✓ 可用风格: #{stats[:available_styles].join(', ')}"
puts "✓ 可用主题: #{stats[:available_themes].join(', ')}"
puts "✓ 词库总大小: #{stats[:vocabulary_size]} 个词汇"
puts "-" * 70

# 演示6: 展示Ruby特性
puts "\n📚 演示6: Ruby语言特性展示\n"
puts "-" * 70
puts "本程序展示的Ruby特性："
puts ""
puts "1. 类和对象 (Class & Objects)"
puts "   - PoemGenerator, PoemStyle 等类的定义和使用"
puts ""
puts "2. 继承 (Inheritance)"
puts "   - WuyanStyle, ModernStyle, HaikuStyle 继承自 PoemStyle"
puts ""
puts "3. 模块 (Modules)"
puts "   - PoemVocabulary 模块用于组织词库数据"
puts ""
puts "4. 属性访问器 (Attributes)"
puts "   - attr_reader 用于定义只读属性"
puts ""
puts "5. 符号 (Symbols)"
puts "   - :nature, :love, :technology 等符号的使用"
puts ""
puts "6. 哈希和数组 (Hash & Array)"
puts "   - THEMES 哈希存储词库"
puts "   - 数组的 sample, map, join 等方法"
puts ""
puts "7. 字符串插值 (String Interpolation)"
puts "   - 使用 \#{} 在字符串中嵌入表达式"
puts ""
puts "8. 异常处理 (Exception Handling)"
puts "   - raise 抛出异常，rescue 捕获异常"
puts ""
puts "9. 时间处理 (Time)"
puts "   - Time.now 和 strftime 格式化"
puts ""
puts "10. 代码块和迭代器 (Blocks & Iterators)"
puts "    - Array.new, each, map, times 等迭代方法"
puts "-" * 70

puts "\n✨ 演示完成！\n"
puts "提示：运行 'ruby poem_generator.rb' 进入交互式模式体验更多功能"
puts "提示：运行 'ruby poem_generator.rb nature modern 5' 快速生成5首诗\n"
