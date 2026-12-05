#!/usr/bin/env ruby
# frozen_string_literal: true

def process_button(val, btn)
  return val / 10 if btn == 'bksp'
  return val.to_s(8).to_i(10) if btn == 'oct'
  return val.send(btn[0], btn[1..].to_i) if ['*', '/'].any? { |o| btn[0] == o }
  return val.to_s.gsub(*btn.split('->')).to_i if btn[1..2] == '->'

  10 * val + btn.to_i
end

puts $stdin.gets
           .chomp
           .split(' ')
           .map { |b| b[1...-1] }
           .repeated_permutation(3)
           .map { |buttons| buttons.reduce(0) { |m, b| process_button(m, b) } }
           .uniq
           .sum
