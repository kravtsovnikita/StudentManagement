class CreateGrades < ActiveRecord::Migration[8.0]
  def change
    create_table :grades do |t|
      t.references :student, null: false, foreign_key: true
      t.references :discipline, null: false, foreign_key: true
      t.float :average

      t.timestamps
    end
  end
end
