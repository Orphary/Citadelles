# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

#Nettoyage de la base de données
puts "Cleaning Database..."
Character.destroy_all
BatCard.destroy_all
puts "Database cleaned"


#Création des 8 personnages de base
puts "Création des cartes personnages..."
Character.create(name: 'Assassin', order: 1)
Character.create(name: 'Voleur', order: 2)
Character.create(name: 'Magicien', order: 3)
Character.create(name: 'Roi', order: 4)
Character.create(name: 'Evêque', order: 5)
Character.create(name: 'Marchand', order: 6)
Character.create(name: 'Architecte', order: 7)
Character.create(name: 'Condottière', order: 8)

puts "Les 8 personnages de base ont été créés."

puts "Création des cartes bâtiments..."


BatCard.create([
  #bâtiments noble
  { name: 'Manoir', cost: 3, card_type: 'noble' },
  { name: 'Château', cost: 5, card_type: 'noble' },
  { name: 'Palais', cost: 5, card_type: 'noble' },

  #bâtiments commerce
  { name: 'Taverne', cost: 1, card_type: 'commerce' },
  { name: 'Echoppe', cost: 2, card_type: 'commerce' },
  { name: 'Marché', cost: 2, card_type: 'commerce' },
  { name: 'Comptoir', cost: 3, card_type: 'commerce' },
  { name: 'Port', cost: 4, card_type: 'commerce' },
  { name: 'Hôtel de ville', cost: 5, card_type: 'commerce' },

  #bâtiments militaire
  {name: 'Tour de guet', cost: 1, card_type: 'militaire' },
  {name: 'Prison', cost: 2, card_type: 'militaire' },
  {name: 'Caserne', cost: 3, card_type: 'militaire' },
  {name: 'Forteresse', cost: 5, card_type: 'militaire' },

  #bâtiments religieux
  {name: 'Temple', cost: 1, card_type: 'religieux' },
  {name: 'Eglise', cost: 2, card_type: 'religieux' },
  {name: 'Monastère', cost: 3, card_type: 'religieux' },
  {name: 'Cathédrale', cost: 5, card_type: 'religieux' },

  #Merveilles
  {name: 'Cour des miracles', cost: 2, card_type: 'merveille' },
  {name: 'Donjon', cost: 3, card_type: 'merveille' },
  {name: 'Observatoire', cost: 4, card_type: 'merveille' },
  {name: 'Salle des cartes', cost: 5, card_type: 'merveille' },
  {name: 'Forge', cost: 5, card_type: 'merveille'  },
  {name: 'Cimetière', cost: 5, card_type: 'merveille' },
  {name: 'Laboratoire', cost: 5, card_type: 'merveille' },
  {name: 'Trésor impérial', cost: 5, card_type: 'merveille' },
  {name: 'Grande muraille', cost: 6, card_type: 'merveille' },
  {name: 'Bibliothèque', cost: 6, card_type: 'merveille' },
  {name: 'Ecole de magie', cost: 6, card_type: 'merveille' },
  {name: 'Dracoport', cost: 6, card_type: 'merveille' },
  {name: 'Université', cost: 6, card_type: 'merveille' }
])

puts "Les cartes bâtiments ont été créées."
