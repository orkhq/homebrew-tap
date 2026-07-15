#!/usr/bin/env ruby
# frozen_string_literal: true

tag = ARGV.fetch(0)
arm64_sha = ARGV.fetch(1)
x86_64_sha = ARGV.fetch(2)
version = tag.delete_prefix("v")

formula_path = File.expand_path("../Formula/ork.rb", __dir__)
formula = File.read(formula_path)

formula.gsub!(/version ".*"/, %(version "#{version}"))

formula.gsub!(
  %r{url "https://github\.com/orkhq/ork/releases/download/[^"]+/ork_[^"]+_Darwin_arm64\.tar\.gz"\n\s+sha256 "[^"]+"},
  %(url "https://github.com/orkhq/ork/releases/download/#{tag}/ork_#{tag}_Darwin_arm64.tar.gz"\n      sha256 "#{arm64_sha}")
)

formula.gsub!(
  %r{url "https://github\.com/orkhq/ork/releases/download/[^"]+/ork_[^"]+_Darwin_x86_64\.tar\.gz"\n\s+sha256 "[^"]+"},
  %(url "https://github.com/orkhq/ork/releases/download/#{tag}/ork_#{tag}_Darwin_x86_64.tar.gz"\n      sha256 "#{x86_64_sha}")
)

File.write(formula_path, formula)
