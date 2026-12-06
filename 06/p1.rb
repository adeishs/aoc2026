#!/usr/bin/env ruby
# frozen_string_literal: true

require 'set'

def parse_line(line)
  src, dest_str = line.split('-')

  dest_str.split(',').flat_map { |d| [[src, d], [d, src]] }
end

edge = Hash.new { |h, k| h[k] = Set.new }
edges = $stdin.readlines.flat_map { |l| parse_line(l.chomp) }
edges.each do |src, dest|
  edge[src] << dest
end

mid_vertex = nil
while mid_vertex.nil?
  deleted_vs = Set.new(edge.select { |_, e| e.size < 3 }.keys)
  deleted_vs.each { |v| edge.delete(v) }
  edge.each { |v, _| edge[v].subtract(deleted_vs) }
  mid_vertex = edge.keys.first if edge.size == 1
end
puts(mid_vertex)
