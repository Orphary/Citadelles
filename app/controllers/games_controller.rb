class GamesController < ApplicationController
  def index
  end

# app/controllers/games_controller.rb

  def show
    @game = Game.find(params[:id])

    if @game.phase == 'play_turn'
      @current_character = Character.find_by(order: @game.current_character_order)
      if @current_character
        @current_player = @game.players.find_by(character: @current_character)
      end
    end
  end

  def new
    @game = Game.new
  end

  # app/controllers/games_controller.rb

  def create
    deck = BatCard.pluck(:id).shuffle
    @game = Game.new(phase: 'character_selection', current_character_order: nil)
    if @game.save
      @game.players.create(name: "Joueur 1", gold: 2)
      @game.players.create(name: "Joueur 2", gold: 2)

      # Piocher les cartes de départ pour chaque joueur
      player_one.bat_cards << BatCard.where(id: @game.deck.pop(4))
      player_two.bat_cards << BatCard.where(id: @game.deck.pop(4))
      @game.save

      redirect_to game_path(@game), notice: 'La partie a été créée avec succès !'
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

  # app/controllers/games_controller.rb

  def take_gold
    @game = Game.find(params[:id])
    @current_player = @game.players.find_by(character: Character.find_by(order: @game.current_character_order))

    @current_player.update(gold: @current_player.gold + 2)

    redirect_to game_path(@game), notice: "Vous avez pris 2 pièces d'or."
  end

  def draw_cards
    @game = Game.find(params[:id])
    @current_player = @game.players.find_by(character: Character.find_by(order: @game.current_character_order))

    # Le joueur pioche 2 cartes du deck
    drawn_cards_ids = @game.deck.pop(2)
    # Stocker les cartes piochées pour la vue
    session[:drawn_cards] = drawn_cards_ids
     # Mettre à jour le deck dans la base de données
    @game.update(deck: @game.deck)
    redirect_to select_card_to_keep_game_path(@game)

    redirect_to game_path(@game), notice: "Vous avez pioché des cartes."
  end
  # app/controllers/games_controller.rb

  def end_turn
    @game = Game.find(params[:id])
    next_order = @game.current_character_order + 1

    if next_order > 8
      # Fin de la manche
      @game.update(phase: 'character_selection', current_character_order: nil)
      redirect_to game_path(@game), notice: "La manche est terminée. Nouvelle sélection de personnages !"
    else
      # On passe au personnage suivant
      @game.update(current_character_order: next_order)
      redirect_to game_path(@game), notice: "C'est au tour du personnage suivant."
    end
  end
end
