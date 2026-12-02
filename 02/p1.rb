#!/usr/bin/env ruby
# frozen_string_literal: true

clr = 'roygbv'.chars.map.with_index { |c, i| [c, i] }.to_h
pos = 0
dist = $stdin.gets&.chomp&.chars&.map { |c| clr[c] }&.reduce(0) do |a, n|
  if pos == n
    d = clr.size
  else
    d = ((n + clr.size) - pos) % clr.size
    pos = n
  end
  a + d
end

puts dist
