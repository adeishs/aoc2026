#!/usr/bin/env ruby
# frozen_string_literal: true

def solve(barcode)
  known_clrs = barcode.each_char.reject { |c| c == '?' }
  return 1 if known_clrs.uniq.size <= 1

  barcode_re = Regexp.new("^#{barcode.gsub(/\?/m, '.')}")
  (2..barcode.size).each do |n|
    return n if known_clrs.repeated_permutation(n).lazy.any? do |syms|
      barcode_re.match((syms * (1 + barcode.size / n)).join)
    end
  end

  0
end

puts($stdin.readlines.sum { |barcode| solve(barcode.chomp) })
