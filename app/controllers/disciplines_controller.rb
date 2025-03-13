class DisciplinesController < ApplicationController
  def index
    @students = Student.all
    @disciplines = Discipline.all
  end
end
