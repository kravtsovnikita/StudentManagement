class CreateLessons < ActiveRecord::Migration[7.0]
  def change
    create_table :lessons do |t|
      t.date :date, null: false
      t.string :time_slot, null: false
      t.string :subject, null: false

      t.timestamps
    end
  end
end
