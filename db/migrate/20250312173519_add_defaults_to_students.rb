class AddDefaultsToStudents < ActiveRecord::Migration[6.1]
  def change
    change_column_default :students, :performance, ""
    change_column_default :students, :debts, ""
  end
end
