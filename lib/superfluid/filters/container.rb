# frozen_string_literal: true

require "containable"
require "core"
require "json"
require "refinements/string"

module Superfluid
  module Filters
    # A container of filter dependencies.
    module Container
      extend Containable[register: Containable::Registers::Overrider]

      using Refinements::String

      register :jsonify do |value|
        content = JSON.generate value

        content.gsub! "<", '\u003c'
        content.gsub! ">", '\u003e'
        content.gsub! "&", '\u0026'
        content.gsub! "\u2028", '\u2028'
        content.gsub! "\u2029", '\u2029'

        content
      end

      register(:parse_json) { |value| JSON.parse value }

      register :pluralize do |value, count = 0, suffix = "s", replace = /$/|
        "#{count} #{value.pluralize count, suffix:, replace:}"
      end

      register :singularize do |value, count = 0, suffix = "s", replace = Core::EMPTY_STRING|
        "#{count} #{value.singularize count, suffix:, replace:}"
      end

      register :trim_end do |value, maximum, trailer = "..."|
        value.trim_end maximum, nil, trailer:
      end

      register(:trim_middle) { |value, maximum, gap = "..."| value.trim_middle maximum, gap: }
    end
  end
end
