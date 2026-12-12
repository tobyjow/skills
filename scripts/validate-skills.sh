#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if ! command -v ruby >/dev/null; then
  echo "ERROR: Ruby is required for YAML frontmatter validation." >&2
  exit 1
fi

ruby - "$ROOT_DIR" <<'RUBY'
require "yaml"

root = ARGV.fetch(0)
dirs = Dir.glob(File.join(root, "*")).select { |dir| File.directory?(dir) && File.basename(dir) != "scripts" }
abort "ERROR: No skill directories found under #{root}" if dirs.empty?

errors = []
dirs.each do |dir|
  before = errors.length
  name = File.basename(dir)
  begin
    text = File.read(File.join(dir, "SKILL.md"), encoding: "UTF-8")
    parts = text.match(/\A---[ \t]*\r?\n(.*?)\r?\n---[ \t]*(?:\r?\n|\z)(.*)\z/m)
    unless parts
      errors << "#{name}: missing YAML frontmatter"
      next
    end

    head = YAML.safe_load(parts[1])
    if !head.is_a?(Hash)
      errors << "#{name}: frontmatter must be a YAML mapping"
    else
      unless head["name"].is_a?(String) && head["name"].match?(/\A[a-z0-9]+(?:-[a-z0-9]+)*\z/) && head["name"] == name && name.length <= 64
        errors << "#{name}: name must match the skill directory and be valid hyphen-case (64 characters max)"
      end
      desc = head["description"]
      unless desc.is_a?(String) && !desc.strip.empty? && desc.length <= 1024
        errors << "#{name}: description must be a nonempty YAML string (1024 characters max)"
      end
    end

    parts[2].scan(/\]\(([^)]+)\)/).flatten.each do |target|
      next if target.start_with?("https://", "http://", "mailto:", "#")
      relative = target.split("#", 2).first
      errors << "#{name}: broken relative link '#{target}'" unless File.exist?(File.join(dir, relative))
    end
    puts "OK: #{name}/SKILL.md" if errors.length == before
  rescue Psych::Exception, Errno::ENOENT => e
    errors << "#{name}: #{e.message}"
  end
end

abort(errors.map { |e| "ERROR: #{e}" }.join("\n")) unless errors.empty?
puts "All #{dirs.length} skills validated successfully."
RUBY
