# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2025_09_10_094408) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "bat_cards", force: :cascade do |t|
    t.string "name"
    t.integer "cost"
    t.string "card_type"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "characters", force: :cascade do |t|
    t.string "name"
    t.integer "order"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "games", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "current_character_order"
    t.string "phase"
    t.jsonb "deck"
  end

  create_table "player_bat_cards", force: :cascade do |t|
    t.integer "player_id", null: false
    t.integer "bat_card_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bat_card_id"], name: "index_player_bat_cards_on_bat_card_id"
    t.index ["player_id"], name: "index_player_bat_cards_on_player_id"
  end

  create_table "player_cities", force: :cascade do |t|
    t.bigint "player_id", null: false
    t.bigint "bat_card_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bat_card_id"], name: "index_player_cities_on_bat_card_id"
    t.index ["player_id"], name: "index_player_cities_on_player_id"
  end

  create_table "players", force: :cascade do |t|
    t.string "name"
    t.integer "gold"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "game_id", null: false
    t.index ["game_id"], name: "index_players_on_game_id"
  end

  add_foreign_key "player_bat_cards", "bat_cards"
  add_foreign_key "player_bat_cards", "players"
  add_foreign_key "player_cities", "bat_cards"
  add_foreign_key "player_cities", "players"
  add_foreign_key "players", "games"
end
