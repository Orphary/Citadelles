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
Cards.destroy_all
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

puts "Les cartes bâtiments ont été créées."
