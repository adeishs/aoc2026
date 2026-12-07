#!/usr/bin/env ruby
# frozen_string_literal: true

require 'set'

def parse_line(line)
  loc, inst = line.split(' is ')

  {
    loc => if inst.start_with?('at ')
             _, coord_str = inst.split(' ')
             Complex(*coord_str.split(','))
           elsif inst.start_with?('between ')
             _, l1, _, l2 = inst.split(' ')
             { between: [l1, l2] }
           else
             ofs, other_loc = inst.split(' from ')
             { from: other_loc, ofs: Complex(*ofs.split(',')) }
           end
  }
end

loc = $stdin.readlines.reduce({}) { |a, l| a.merge!(parse_line(l.chomp)) }
until loc['SHOVEL'].is_a?(Complex)
  loc.each do |l, v|
    next if v.is_a?(Complex)

    if v.key?(:between)
      2.times do |i|
        if !v[:between][i].is_a?(Complex) &&
           loc[v[:between][i]].is_a?(Complex)
          v[:between][i] = loc[v[:between][i]]
        end
      end

      loc[l] = v[:between].sum / 2 if v[:between].all? { |b| b.is_a?(Complex) }
    elsif !v[:from].is_a?(Complex) &&
          loc[v[:from]].is_a?(Complex)
      # from
      loc[l] = loc[v[:from]] + v[:ofs]
    end
  end
end
puts loc['SHOVEL'].rect.join(',')
