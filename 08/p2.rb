#!/usr/bin/env ruby
# frozen_string_literal: true

def triang(num)
  num * (num + 1) / 2
end

def find(pos, seed)
  while pos > seed.size
    d = pos - seed.size
    n = (-1 + Math.sqrt(8 * d + 1).floor) / 2
    n += 1 if triang(n) < d
    pos = seed.size + triang(n) + n - pos
  end

  seed[pos - 1]
end

seed = $stdin.gets.chomp.split(': ').last
passwd_start = $stdin.gets.chomp.split(': ').last.to_i + 100_000_000_000_000
passwd_len = $stdin.gets.chomp.split(': ').last.to_i

puts (passwd_start...passwd_start + passwd_len).map { |pos| find(pos, seed) }
                                               .join('')
