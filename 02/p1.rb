#!/usr/bin/env ruby
# frozen_string_literal: true

clr = 'roygbv'.chars.map.with_index { |c, i| [c, i] }.to_h
pos = 0
puts(
  $stdin.gets.chomp.chars.sum do |c|
    n = clr[c]
    d = (clr.size + n - pos) % clr.size
    pos = n
    d.zero? ? clr.size : d
  end
)
