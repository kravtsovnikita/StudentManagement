class CreateStudents < ActiveRecord::Migration[8.0]
  def change
    create_table :students do |t|
      t.string :full_name
      t.string :group
      t.integer :attendance
      t.integer :performance
      t.integer :debts

      t.timestamps
    end
  end
end
