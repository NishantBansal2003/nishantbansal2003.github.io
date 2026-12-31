#!/usr/bin/env ruby
#
# Liquid filter that turns a rendered post into plain, portable HTML for
# feed.xml. Feed readers drop the site's CSS and JavaScript, so markup that
# relies on them (line-number tables, the disclosure box) is simplified here.

require 'nokogiri'
require 'uri'

module FeedContent
  # Readers show tabs 8 columns wide, which pushes code off phone screens.
  TAB_WIDTH = 4

  # `post_url` is the absolute URL that relative links are resolved against.
  def feed_content(html, post_url)
    doc = Nokogiri::HTML5.fragment(html.to_s)

    simplify_code_blocks(doc)
    simplify_disclosure(doc)
    doc.css('script, style, button').each(&:remove)
    doc.xpath('.//comment()').each(&:remove)

    doc.css('*').each do |node|
      %w[href src].each { |name| node[name] = URI.join(post_url, node[name]).to_s if node[name] }

      node.attribute_nodes.each do |attr|
        next if attr.name == 'class' && node.name == 'code' && node.parent.name == 'pre'

        attr.unlink if attr.name.match?(/\A(class|style|loading|data-.*)\z/)
      end
    end

    doc.to_html.strip
  end

  private

  # Highlighted, line-numbered table -> <pre><code class="language-x">.
  def simplify_code_blocks(doc)
    doc.css('div.highlighter-rouge').each do |block|
      source = block.at_css('.rouge-code pre') || block.at_css('pre')
      next unless source

      pre = Nokogiri::XML::Node.new('pre', doc.document)
      code = Nokogiri::XML::Node.new('code', doc.document)
      language = block['class'][/language-\S+/]
      code['class'] = language if language
      code.content = expand_tabs(source.text.chomp)
      pre.add_child(code)
      block.replace(pre)
    end

    doc.css('code.highlighter-rouge').each { |code| code.content = code.text }
  end

  # Replace each tab with spaces up to the next multiple of TAB_WIDTH.
  def expand_tabs(text)
    text.each_line.map do |line|
      line = line.sub("\t") { ' ' * (TAB_WIDTH - $`.length % TAB_WIDTH) } while line.include?("\t")
      line
    end.join
  end

  # Disclosure box -> a list of "Label: value" items.
  def simplify_disclosure(doc)
    doc.css('div.disclosure').each do |box|
      box.name = 'ul'
      box.element_children.each do |row|
        row.name = 'li'
        label, value = row.element_children
        label.name = 'strong'
        label.content = "#{label.text.strip}:"
        row.inner_html = "#{label.to_html} #{value.inner_html.strip}"
      end
    end
  end
end

Liquid::Template.register_filter(FeedContent)
