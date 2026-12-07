#!/usr/bin/env ruby
# frozen_string_literal: true

require 'set'

def parse_from(inst)
  ofs, other_loc = inst.split(' from ')
  { from: other_loc, ofs: Complex(*ofs.split(',')) }
end

def parse_line(line)
  loc, inst = line.split(' is ')

  {
    loc => if inst.start_with?('at ')
             Complex(*inst.split(' ').last.split(','))
           elsif inst.start_with?('between ')
             { between: inst.split('between ').last.split(' and ') }
           else
             parse_from(inst)
           end
  }
end

def known?(loc)
  loc.is_a?(Complex)
end

loc = $stdin.readlines.reduce({}) { |a, l| a.merge!(parse_line(l.chomp)) }
until known?(loc['SHOVEL'])
  loc.each do |l, v|
    next if known?(v)

    if v.key?(:between)
      vb = v[:between]
      2.times do |i|
        vb[i] = loc[vb[i]] if !known?(vb[i]) && known?(loc[vb[i]])
      end

      loc[l] = vb.sum / 2 if vb.all? { |b| known?(b) }
    else
      vf = v[:from]
      loc[l] = loc[vf] + v[:ofs] if !known?(vf) && known?(loc[vf])
    end
  end
end
puts loc['SHOVEL'].rect.join(',')
