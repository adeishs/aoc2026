#!/usr/bin/env ruby
# frozen_string_literal: true

passwd = $stdin.gets.chomp.split(': ').last
passwd_start = $stdin.gets.chomp.split(': ').last.to_i
passwd_len = $stdin.gets.chomp.split(': ').last.to_i

i = 0
while passwd.size < passwd_start + passwd_len
  passwd << passwd[i...2 * i + 1].reverse
  i += 1
end
puts passwd[passwd_start - 1...passwd_start - 1 + passwd_len]
