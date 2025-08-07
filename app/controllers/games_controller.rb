class GamesController < ApplicationController
  def index
  end

  def show
    @game = Game.find(params[:id])
  end

  def new
  end

  def create
    @game = Game.new
    if @game.save
      redirect_to game_path(@game)
    else
      render :new, alert: "La création de partie a échoué."
    end
  end

  def pick_character
    @game = Game.find(params[:id])
  end
end
