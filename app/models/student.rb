class Student < ApplicationRecord
  # Связь с моделями Grade и Discipline
  has_many :grades
  has_many :disciplines, through: :grades

  # Валидации
  validates :attendance,
            numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 100 }

  validates :full_name,
            presence: true,
            format: { with: /\A[А-Яа-яЁё\s-]+\z/, message: "должно содержать только русские буквы, пробелы и дефисы" }

  # Разрешённые атрибуты для Ransack
  def self.ransackable_attributes(auth_object = nil)
    [
      "full_name",
      "group",
      "attendance",
      "performance",
      "debts",
      "calculated_debts",
      "created_at",
      "updated_at"
    ]
  end

  # Разрешённые ассоциации для Ransack
  def self.ransackable_associations(auth_object = nil)
    [ "grades", "disciplines" ]
  end

  # Ransacker для calculated_debts
  ransacker :calculated_debts do
    disciplines_count = Discipline.count
    subquery = Grade
      .select("COUNT(*)")
      .where(Grade.arel_table[:student_id].eq(arel_table[:id]))
      .where.not(average: nil)
      .to_sql

    Arel.sql("(#{disciplines_count} - (#{subquery}))")
  end

  # Средний балл
  def average_score
    return 0 if grades.empty?
    grades.average(:average).to_f.round(2)
  end

  # Кол-во дисциплин без оценки
  def calculated_debts
    # Всего дисциплин в базе
    total = Discipline.count
    # Сколько дисциплин имеют оценку >= 2.5
    passed = grades.where("average >= 2.5").count
    # Остальные считаются «задолженностями»
    total - passed
  end
end
