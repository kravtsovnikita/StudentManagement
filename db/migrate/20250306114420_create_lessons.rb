class CreateLessons < ActiveRecord::Migration[8.0]
  def change
    create_table :lessons do |t|
      t.date :date
      t.string :time_slot
      t.string :subject

      t.timestamps
    end
  end
end
