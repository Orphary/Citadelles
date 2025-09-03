class GamesController < ApplicationController
  def index
  end

  def show
    @game = Game.find(params[:id])
    if @game.phase == 'play_turn'
    @current_character = Character.find_by(order: @game.current_character_order)
    @current_player = @game.players.find_by(character: @current_character)
  end
  end

  def new
    @game = Game.new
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
  # app/controllers/games_controller.rb

  def start_turn
    @game = Game.find(params[:id])
    # On initialise l'ordre du personnage à 1 (l'Assassin)
    @game.update(phase: 'play_turn', current_character_order: 1)
    redirect_to game_path(@game), notice: "Le tour commence ! L'Assassin est appelé."
  end

end
