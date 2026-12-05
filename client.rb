# frozen_string_literal: true

module Genshin
  BUILD = 'svkc-16c7dc'
  SCORES = { "core" => 4, "utils" => 8, "misc" => 5 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 6 }.keys.sort
  end
end

puts Genshin::BUILD if $PROGRAM_NAME == __FILE__
# page-svkc-16c7dc
