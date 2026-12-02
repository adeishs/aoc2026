#!/usr/bin/env ruby
# frozen_string_literal: true

clr = 'roygbv'.chars.map.with_index { |c, i| [c, i] }.to_h
pos = 0
puts(
  $stdin.gets.chomp.each_char.sum do |c|
    n = clr[c]
    d = (n - pos - 1) % clr.size + 1
    pos = n
    d
  end
)
