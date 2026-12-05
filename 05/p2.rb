#!/usr/bin/env ruby
# frozen_string_literal: true

require 'set'

def process_button(val, btn)
  return val / 10 if btn == 'bksp'
  return val.to_s(8).to_i(10) if btn == 'oct'
  return val.send(btn[0], btn[1..].to_i) if ['*', '/'].any? { |o| btn[0] == o }
  return val.to_s.gsub(*btn.split('->')).to_i if btn[1..2] == '->'

  10 * val + btn.to_i
end

buttons = $stdin.gets.chomp.split(' ').map { |b| b[1...-1] }

vals = Set[0]
queue = [0]

until queue.empty?
  curr = queue.shift
  buttons.each do |b|
    val = process_button(curr, b)
    next if val > 9999 || vals.member?(val)

    vals << val
    queue << val
  end
end
puts vals.sum
