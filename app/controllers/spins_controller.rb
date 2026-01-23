class SpinsController < ApplicationController
  def create
    @spin, session[:deposit] = Spin.create_with_deposit!(deposit: balance)
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.replace(
            "slots",
            partial: "spins/slots",
            locals: { spin: @spin }
          ),
          turbo_stream.update(
            "deposit",
            partial: "spins/deposit",
            locals: { deposit: balance }
          ),

          turbo_stream.update(
            "jackpot_flash",
            partial: "shared/flash",
            locals: { spin: @spin }
          )
        ]
      end
    end
  end

  def destroy
    session.delete(:deposit)

    render turbo_stream: turbo_stream.update(
      "deposit",
      partial: "spins/deposit",
      locals: { deposit: balance }
    )
  end
end
