#!/usr/bin/env ruby
# frozen_string_literal: true

puts $stdin.readlines
           .map(&:chomp)
           .tally
           .sort_by { |_, v| v }
           .first(3)
           .reduce(1) { |a, e| a * e.first.to_i }
