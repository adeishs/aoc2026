#!/usr/bin/env ruby
# frozen_string_literal: true

clr = 'roygbv'.chars.map.with_index { |c, i| [c, i] }.to_h
clr['r'] += clr.size

pos = clr.size
puts(
  $stdin.gets.chomp.each_char.map { |c| clr[c] }.sort_by(&:-@).sum do |n|
    d = (n - pos - 1) % clr.size + 1
    pos = n
    d
  end
)
