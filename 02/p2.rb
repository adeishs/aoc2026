#!/usr/bin/env ruby
# frozen_string_literal: true

clr = 'roygbv'.chars.map.with_index { |c, i| [c, i] }.to_h
clr['r'] += clr.size
prog = $stdin.gets&.chomp&.chars&.map { |c| clr[c] }&.sort { |a, b| b <=> a }

pos = clr.size
dist = prog.reduce(0) do |a, n|
  if pos == n
    d = clr.size
  else
    d = ((n + clr.size) - pos) % clr.size
    pos = n
  end
  a + d
end

puts dist
