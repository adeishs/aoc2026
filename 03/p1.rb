#!/usr/bin/env ruby
# frozen_string_literal: true

require 'set'

def square?(tree_locs, ref_tree, r_tree)
  d = r_tree.real - ref_tree.real
  [
    tree_locs.member?(Complex.new(ref_tree.real, ref_tree.imag + d)) &&
      tree_locs.member?(Complex.new(ref_tree.real + d, ref_tree.imag + d)),
    d
  ]
end

def find_squares(tree_locs)
  squares = Set.new

  tree_locs.each do |t|
    # find ones on the right
    tree_locs.select { |r| r.imag == t.imag && r.real > t.real }.each do |r|
      sq, d = square?(tree_locs, t, r)
      squares << [t, d] if sq
    end
  end

  squares
end

TREE = '#'
tree_locs = Set.new
$stdin.read
      .split("\n")
      .map.with_index do |s, i|
        s.each_char.with_index.filter_map do |c, j|
          tree_locs << Complex.new(j, i) if c == TREE
        end
      end
puts find_squares(tree_locs).size
