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
      @game.players.create(name: "Joueur 1", gold: 2)
      @game.players.create(name: "Joueur 2", gold: 2)

      redirect_to game_path(@game)
    else
      render :new, alert: "La création de partie a échoué."
    end
  end

  def select_character_phase
    @game = Game.find(params[:id])
    # Les personnages disponibles sont ceux qui n'ont pas encore été choisis dans cette manche
    # Pour l'instant, on prend tous les personnages
    @available_characters = Character.all
    @current_player = @game.players.first # Logique simplifiée
  end


  def select_character
    @game = Game.find(params[:id])
    @current_player = @game.players.first # Logique simplifiée
    character = Character.find(params[:character_id])

    # Logique pour attribuer le personnage au joueur et passer au suivant
    # Pour l'instant, nous affichons juste un message
    # Cette logique sera plus complexe plus tard
    redirect_to game_path(@game), notice: "#{@current_player.name} a choisi le #{character.name}."
  end
end
