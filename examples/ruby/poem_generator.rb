#!/usr/bin/env ruby
# encoding: utf-8

# 智能诗歌生成器 - Smart Poem Generator
# 展示Ruby的面向对象编程、模块化设计和字符串处理能力

# 诗歌词库模块
module PoemVocabulary
  THEMES = {
    nature: {
      nouns: ['月亮', '星辰', '山川', '流水', '花朵', '树木', '云彩', '微风'],
      adjectives: ['静谧的', '温柔的', '璀璨的', '清澈的', '芬芳的', '摇曳的'],
      verbs: ['轻抚', '流淌', '闪烁', '绽放', '飘荡', '低语'],
      emotions: ['宁静', '安详', '喜悦', '温馨']
    },
    love: {
      nouns: ['心灵', '誓言', '温暖', '思念', '拥抱', '眼眸', '笑容', '承诺'],
      adjectives: ['深情的', '永恒的', '柔软的', '炽热的', '甜蜜的', '真挚的'],
      verbs: ['守候', '牵挂', '凝望', '陪伴', '珍惜', '倾听'],
      emotions: ['爱恋', '憧憬', '幸福', '感动']
    },
    technology: {
      nouns: ['代码', '算法', '数据', '网络', '未来', '创新', '智能', '梦想'],
      adjectives: ['神奇的', '先进的', '高效的', '创新的', '智能的', '优雅的'],
      verbs: ['编织', '连接', '创造', '演化', '突破', '探索'],
      emotions: ['激情', '好奇', '震撼', '期待']
    }
  }
end

# 诗歌风格基类
class PoemStyle
  attr_reader :name, :pattern

  def initialize(name)
    @name = name
  end

  def generate(theme)
    raise NotImplementedError, "子类必须实现generate方法"
  end

  protected

  def random_pick(array)
    array.sample
  end

  def get_vocab(theme)
    PoemVocabulary::THEMES[theme] || PoemVocabulary::THEMES[:nature]
  end
end

# 五言绝句风格
class WuyanStyle < PoemStyle
  def initialize
    super("五言绝句")
    @pattern = [5, 5, 5, 5]  # 四句，每句五字
  end

  def generate(theme)
    vocab = get_vocab(theme)

    lines = [
      "#{random_pick(vocab[:adjectives])}#{random_pick(vocab[:nouns])}间",
      "#{random_pick(vocab[:verbs])}#{random_pick(vocab[:nouns])}边",
      "#{random_pick(vocab[:emotions])}#{random_pick(vocab[:verbs])}时",
      "#{random_pick(vocab[:nouns])}#{random_pick(vocab[:adjectives])}现"
    ]

    lines.join("\n")
  end
end

# 现代自由诗风格
class ModernStyle < PoemStyle
  def initialize
    super("现代自由诗")
  end

  def generate(theme)
    vocab = get_vocab(theme)

    lines = [
      "在#{random_pick(vocab[:adjectives])}#{random_pick(vocab[:nouns])}之中",
      "我#{random_pick(vocab[:verbs])}着#{random_pick(vocab[:nouns])}",
      "#{random_pick(vocab[:emotions])}如同#{random_pick(vocab[:nouns])}般",
      "#{random_pick(vocab[:verbs])}在#{random_pick(vocab[:adjectives])}的心田",
      "",
      "#{random_pick(vocab[:nouns])}啊，#{random_pick(vocab[:nouns])}",
      "让我们一起#{random_pick(vocab[:verbs])}",
      "在这#{random_pick(vocab[:adjectives])}的世界里"
    ]

    lines.join("\n")
  end
end

# 俳句风格（简化版）
class HaikuStyle < PoemStyle
  def initialize
    super("俳句")
    @pattern = [5, 7, 5]  # 三句：5-7-5音节
  end

  def generate(theme)
    vocab = get_vocab(theme)

    lines = [
      "#{random_pick(vocab[:nouns])}#{random_pick(vocab[:verbs])}",
      "#{random_pick(vocab[:adjectives])}#{random_pick(vocab[:nouns])}的世界",
      "#{random_pick(vocab[:emotions])}盈怀"
    ]

    lines.join("\n")
  end
end

# 诗歌生成器主类
class PoemGenerator
  attr_reader :styles, :themes

  def initialize
    @styles = {
      wuyan: WuyanStyle.new,
      modern: ModernStyle.new,
      haiku: HaikuStyle.new
    }
    @themes = PoemVocabulary::THEMES.keys
    @generation_count = 0
  end

  # 生成诗歌
  def generate(theme: :nature, style: :modern)
    unless @themes.include?(theme)
      raise ArgumentError, "未知的主题: #{theme}。可用主题: #{@themes.join(', ')}"
    end

    unless @styles.key?(style)
      raise ArgumentError, "未知的风格: #{style}。可用风格: #{@styles.keys.join(', ')}"
    end

    @generation_count += 1
    poem_style = @styles[style]

    {
      title: generate_title(theme),
      content: poem_style.generate(theme),
      style: poem_style.name,
      theme: theme.to_s,
      generation_number: @generation_count,
      created_at: Time.now
    }
  end

  # 批量生成诗歌
  def generate_multiple(count: 3, theme: :nature, style: :modern)
    Array.new(count) { generate(theme: theme, style: style) }
  end

  # 随机生成诗歌
  def random_generate
    theme = @themes.sample
    style = @styles.keys.sample
    generate(theme: theme, style: style)
  end

  # 格式化输出诗歌
  def format_poem(poem)
    output = []
    output << "=" * 50
    output << "  《#{poem[:title]}》"
    output << "  风格：#{poem[:style]} | 主题：#{poem[:theme]}"
    output << "  创作时间：#{poem[:created_at].strftime('%Y-%m-%d %H:%M:%S')}"
    output << "-" * 50
    output << poem[:content]
    output << "=" * 50
    output.join("\n")
  end

  # 显示统计信息
  def stats
    {
      total_generated: @generation_count,
      available_styles: @styles.keys,
      available_themes: @themes,
      vocabulary_size: PoemVocabulary::THEMES.values.map { |v| v.values.flatten.size }.sum
    }
  end

  private

  def generate_title(theme)
    vocab = PoemVocabulary::THEMES[theme]
    titles = [
      "#{vocab[:nouns].sample}之歌",
      "#{vocab[:adjectives].sample}#{vocab[:nouns].sample}",
      "致#{vocab[:nouns].sample}",
      "#{vocab[:emotions].sample}时刻",
      "当#{vocab[:nouns].sample}#{vocab[:verbs].sample}"
    ]
    titles.sample
  end
end

# 交互式命令行界面
class PoemCLI
  def initialize
    @generator = PoemGenerator.new
    @running = true
  end

  def run
    display_welcome

    while @running
      display_menu
      handle_choice(get_user_input)
    end

    display_goodbye
  end

  private

  def display_welcome
    puts "\n" + "=" * 60
    puts "  🌸 智能诗歌生成器 - Smart Poem Generator 🌸"
    puts "  展示Ruby面向对象编程的强大功能"
    puts "=" * 60
  end

  def display_menu
    puts "\n请选择操作："
    puts "1. 生成诗歌（指定主题和风格）"
    puts "2. 随机生成诗歌"
    puts "3. 批量生成诗歌"
    puts "4. 查看统计信息"
    puts "5. 查看帮助"
    puts "0. 退出"
    print "\n请输入选项 (0-5): "
  end

  def get_user_input
    gets.chomp.to_i
  end

  def handle_choice(choice)
    case choice
    when 1
      generate_custom_poem
    when 2
      generate_random_poem
    when 3
      generate_batch_poems
    when 4
      show_stats
    when 5
      show_help
    when 0
      @running = false
    else
      puts "❌ 无效的选项，请重试"
    end
  end

  def generate_custom_poem
    puts "\n可用主题: #{@generator.themes.join(', ')}"
    print "请输入主题 (默认: nature): "
    theme = gets.chomp
    theme = theme.empty? ? :nature : theme.to_sym

    puts "\n可用风格: #{@generator.styles.keys.join(', ')}"
    print "请输入风格 (默认: modern): "
    style = gets.chomp
    style = style.empty? ? :modern : style.to_sym

    begin
      poem = @generator.generate(theme: theme, style: style)
      puts "\n✨ 诗歌已生成："
      puts @generator.format_poem(poem)
    rescue ArgumentError => e
      puts "\n❌ 错误: #{e.message}"
    end
  end

  def generate_random_poem
    poem = @generator.random_generate
    puts "\n✨ 随机诗歌已生成："
    puts @generator.format_poem(poem)
  end

  def generate_batch_poems
    print "\n请输入生成数量 (默认: 3): "
    count = gets.chomp.to_i
    count = 3 if count <= 0

    poems = @generator.generate_multiple(count: count)
    puts "\n✨ 已生成 #{count} 首诗歌："
    poems.each_with_index do |poem, index|
      puts "\n第 #{index + 1} 首："
      puts @generator.format_poem(poem)
    end
  end

  def show_stats
    stats = @generator.stats
    puts "\n📊 统计信息："
    puts "-" * 50
    puts "已生成诗歌总数: #{stats[:total_generated]}"
    puts "可用风格: #{stats[:available_styles].join(', ')}"
    puts "可用主题: #{stats[:available_themes].join(', ')}"
    puts "词库大小: #{stats[:vocabulary_size]} 个词汇"
    puts "-" * 50
  end

  def show_help
    puts "\n📖 帮助信息："
    puts "-" * 50
    puts "本程序展示了Ruby的以下特性："
    puts "• 类和继承 (PoemStyle 基类及其子类)"
    puts "• 模块 (PoemVocabulary 模块)"
    puts "• 属性访问器 (attr_reader, attr_accessor)"
    puts "• 异常处理 (raise, rescue)"
    puts "• 数组和哈希操作"
    puts "• 字符串插值和处理"
    puts "• 时间处理 (Time 类)"
    puts "• 面向对象设计模式"
    puts "-" * 50
    puts "\n主题说明："
    puts "• nature - 自然主题（山川、流水、花鸟）"
    puts "• love - 爱情主题（思念、温暖、誓言）"
    puts "• technology - 科技主题（代码、创新、未来）"
    puts "\n风格说明："
    puts "• wuyan - 五言绝句（传统诗歌形式）"
    puts "• modern - 现代自由诗（自由奔放）"
    puts "• haiku - 俳句（简洁凝练）"
    puts "-" * 50
  end

  def display_goodbye
    puts "\n👋 感谢使用智能诗歌生成器！"
    puts "Stay creative and keep coding! 🚀\n\n"
  end
end

# 主程序入口
if __FILE__ == $PROGRAM_NAME
  # 如果有命令行参数，执行快速生成模式
  if ARGV.length > 0
    generator = PoemGenerator.new

    theme = (ARGV[0] || 'nature').to_sym
    style = (ARGV[1] || 'modern').to_sym
    count = (ARGV[2] || '1').to_i

    puts "\n🎨 快速生成模式"
    puts "主题: #{theme}, 风格: #{style}, 数量: #{count}\n"

    begin
      poems = generator.generate_multiple(count: count, theme: theme, style: style)
      poems.each do |poem|
        puts generator.format_poem(poem)
        puts "\n"
      end

      puts "\n📊 统计: #{generator.stats[:total_generated]} 首诗歌已生成"
    rescue ArgumentError => e
      puts "❌ 错误: #{e.message}"
      puts "\n用法: ruby poem_generator.rb [theme] [style] [count]"
      puts "主题: nature, love, technology"
      puts "风格: wuyan, modern, haiku"
      puts "数量: 正整数"
    end
  else
    # 交互式模式
    cli = PoemCLI.new
    cli.run
  end
end
