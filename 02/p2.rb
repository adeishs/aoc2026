#!/usr/bin/env ruby
# frozen_string_literal: true

clr = 'roygbv'.chars.map.with_index { |c, i| [c, i] }.to_h
clr['r'] += clr.size

pos = clr.size
puts(
  $stdin.gets.chomp.chars.map { |c| clr[c] }.sort_by(&:-@).sum do |n|
    d = (clr.size + n - pos) % clr.size
    pos = n
    d.zero? ? clr.size : d
  end
)
