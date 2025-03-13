class AddConstraintsToStudents < ActiveRecord::Migration[8.0]
  def change
    change_column :students, :attendance, :integer, null: false
    change_column :students, :performance, :integer, null: false
    change_column :students, :debts, :integer, null: false

    add_check_constraint :students, 'attendance >= 0 AND attendance <= 100', name: 'attendance_range'
    add_check_constraint :students, 'performance >= 0 AND performance <= 100', name: 'performance_range'
    add_check_constraint :students, 'debts >= 0 AND debts <= 10', name: 'debts_range'
  end
end
