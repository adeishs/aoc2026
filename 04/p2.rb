#!/usr/bin/env ruby
# frozen_string_literal: true

def fits?(barcode, len)
  syms = '?' * len
  (0...barcode.size).each do |i|
    c = barcode[i]
    next if barcode[i] == '?'

    r = i % len
    if syms[r] == '?'
      syms[r] = c
    else
      return false unless syms[r] == c
    end
  end

  true
end

def solve(barcode)
  (1...barcode.size).each { |len| return len if fits?(barcode, len) }

  barcode.size
end

barcode = $stdin.readlines.map(&:chomp).join
puts solve(barcode)
