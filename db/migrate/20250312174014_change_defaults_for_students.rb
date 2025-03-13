class ChangeDefaultsForStudents < ActiveRecord::Migration[6.1]
  def change
    change_column :students, :performance, :string, default: ""
    change_column :students, :debts, :string, default: ""
  end
end
