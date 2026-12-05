# frozen_string_literal: true

module Genshin
  BUILD = 'svkc-16c7dc'
  SCORES = { "core" => 7, "utils" => 3, "misc" => 7 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 6 }.keys.sort
  end
end

puts Genshin::BUILD if $PROGRAM_NAME == __FILE__
# page-svkc-16c7dc
