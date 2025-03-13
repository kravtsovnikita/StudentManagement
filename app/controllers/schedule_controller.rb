class ScheduleController < ApplicationController
  def index
    start_date = Date.new(2025, 1, 13) # Первая неделя начинается с 13 января
    @lessons = Lesson.order(:date, :time_slot).group_by do |lesson|
      ((lesson.date - start_date).to_i / 7) + 1 # Считаем номер недели с 1
    end
  end

  def generate
    subjects = [
      "Инструментальные средства разработки программного обеспечения",
      "Физическая культура",
      "Математическое моделирование",
      "Программирование в 1С",
      "Технология разработки программного обеспечения",
      "Английский язык в профессиональной сфере",
      "Информационные технологии",
      "Безопасность жизнедеятельности",
      "Пакеты прикладных программ",
      "Экономика отрасли"
    ]

    # Физкультура и БЖД встречаются реже
    reduced_subjects = subjects + [ "Физическая культура", "Безопасность жизнедеятельности" ]

    start_date = Date.new(2025, 1, 13)
    end_date = Date.new(2025, 5, 17)
    time_slots = [ "08:30", "10:15", "12:20", "14:05", "15:40" ]

    (start_date..end_date).each_slice(7) do |week| # Разбивка по неделям
      working_days = week.reject(&:sunday?).sample(5) # Оставить 5 рабочих дней

      working_days.each do |date|
        lessons_per_day = rand(2..4) # В день от 2 до 4 пар
        available_slots = time_slots.shuffle.take(lessons_per_day)

        previous_subject = nil
        repeat_count = 0

        available_slots.each do |slot|
          possible_subjects = reduced_subjects - [ previous_subject ]
          subject = possible_subjects.sample

          if subject == previous_subject
            repeat_count += 1
          else
            repeat_count = 1
          end

          subject = (reduced_subjects - [ previous_subject ]).sample if repeat_count > 2

          Lesson.create(date: date, time_slot: slot, subject: subject)
          previous_subject = subject
        end
      end
    end

    redirect_to schedule_path, notice: "Расписание сгенерировано!"
  end
end
