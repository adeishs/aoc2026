#!/usr/bin/env ruby
# frozen_string_literal: true

def fits?(barcode, len)
  prog = '?' * len
  barcode.each_char.with_index do |c, i|
    next if c == '?'

    r = i % len
    prog[r] = c if prog[r] == '?'
    return false unless prog[r] == c
  end

  true
end

def solve(barcode)
  (1...barcode.size).each { |len| return len if fits?(barcode, len) }

  barcode.size
end

puts solve($stdin.readlines.map(&:chomp).join)
