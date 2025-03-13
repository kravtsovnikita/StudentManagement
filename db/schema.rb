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

ActiveRecord::Schema[8.0].define(version: 2025_03_12_184632) do
  create_table "disciplines", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "grades", force: :cascade do |t|
    t.integer "student_id", null: false
    t.integer "discipline_id", null: false
    t.float "average"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["discipline_id"], name: "index_grades_on_discipline_id"
    t.index ["student_id"], name: "index_grades_on_student_id"
  end

  create_table "lessons", force: :cascade do |t|
    t.date "date"
    t.string "time_slot"
    t.string "subject"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "students", force: :cascade do |t|
    t.string "full_name"
    t.string "group"
    t.integer "attendance"
    t.integer "performance"
    t.integer "debts", default: 0
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "academic_performance", default: ""
    t.check_constraint "attendance >= 0 AND attendance <= 100", name: "attendance_range"
    t.check_constraint "debts >= 0 AND debts <= 10", name: "debts_range"
    t.check_constraint "performance >= 0 AND performance <= 100", name: "performance_range"
  end

  create_table "users", force: :cascade do |t|
    t.string "login"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "grades", "disciplines"
  add_foreign_key "grades", "students"
end
