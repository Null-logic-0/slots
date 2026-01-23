class HomeController < ApplicationController
  def index
    @deposit = balance
    @value = Spin::SPIN_COST
    @spin = Spin.new(values: %w[seven ruby cherries])
  end
end
