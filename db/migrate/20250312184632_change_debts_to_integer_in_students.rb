class ChangeDebtsToIntegerInStudents < ActiveRecord::Migration[6.0]
  def change
    change_column :students, :debts, :integer, default: 0, using: 'debts::integer'
  end
end
