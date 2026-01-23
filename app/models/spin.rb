class Spin < ApplicationRecord
  SYMBOLS = %w[seven cherries ruby].freeze

  serialize :values, type: Array, coder: JSON

  SPIN_COST = 25

  PAYOUTS = {
    %w[ruby ruby ruby] => 500, # super jackpot
    %w[seven seven seven] => 200,
    %w[cherries cherries cherries] => 100
  }.freeze

  def jackpot?
    jackpot_info.present?
  end

  def jackpot_symbol
    jackpot_info&.first
  end

  def jackpot_amount
    jackpot_info&.last
  end

  def payout
    jackpot_info&.last || 0
  end

  def self.create_with_deposit!(deposit:)
    spin_values = Array.new(3) { SYMBOLS.sample }
    spin = Spin.create(values: spin_values)

    new_deposit = [ deposit - SPIN_COST, 0 ].max + spin.payout
    [ spin, new_deposit ]
  end

  private

  def jackpot_info
    PAYOUTS.each do |pattern, amount|
      return [ pattern.first, amount ] if values == pattern
    end
    nil
  end
end
