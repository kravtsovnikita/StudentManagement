class ChangePerformanceAndDebtsNullable < ActiveRecord::Migration[6.1]
  def change
    change_column_null :students, :performance, true
    change_column_null :students, :debts, true
  end
end
