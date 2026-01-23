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

ActiveRecord::Schema[8.1].define(version: 2026_01_23_151603) do
  create_table "comments", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.integer "forum_thread_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["forum_thread_id"], name: "index_comments_on_forum_thread_id"
    t.index ["user_id"], name: "index_comments_on_user_id"
  end

  create_table "comments_users", force: :cascade do |t|
    t.integer "comment_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["comment_id"], name: "index_comments_users_on_comment_id"
    t.index ["user_id", "comment_id"], name: "index_comments_users_on_user_id_and_comment_id", unique: true
    t.index ["user_id"], name: "index_comments_users_on_user_id"
  end

  create_table "forum_threads", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "title"
    t.string "topic"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_forum_threads_on_user_id"
  end

  create_table "relationships", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "followed_id"
    t.integer "follower_id"
    t.datetime "updated_at", null: false
    t.index ["followed_id"], name: "index_relationships_on_followed_id"
    t.index ["follower_id", "followed_id"], name: "index_relationships_on_follower_id_and_followed_id", unique: true
    t.index ["follower_id"], name: "index_relationships_on_follower_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "display_name"
    t.string "login"
    t.string "password_digest"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "comments", "forum_threads"
  add_foreign_key "comments", "users"
  add_foreign_key "comments_users", "comments"
  add_foreign_key "comments_users", "users"
  add_foreign_key "forum_threads", "users"
end
