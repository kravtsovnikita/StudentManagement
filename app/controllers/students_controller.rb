class StudentsController < ApplicationController
  before_action :require_login

  def index
    # 1. Изначально без сортировки или по умолчанию
    @q = Student.ransack(params[:q])
    # Берём результат без сортировки (или по вашему sorting_param для реальных столбцов)
    @students = @q.result

    # 2. Проверяем, просит ли пользователь сортировать по виртуальным полям
    case params[:sort]
    when "average_score"
      sort_in_ruby!(:average_score)
    when "debts"
      sort_in_ruby!(:calculated_debts)
    else
      # Если это не виртуальное поле, используем старый order(sorting_param)
      @students = @students.order(sorting_param)
    end
  end

  def new
    @student = Student.new
  end

  def edit
    @student = Student.find(params[:id])
  end

  def show
    @student = Student.find(params[:id])
  end

  def create
    @student = Student.new(student_params)
    if @student.save
      redirect_to @student, notice: "Студент успешно добавлен."
    else
      render :new
    end
  end

  def update
    @student = Student.find(params[:id])
    if @student.update(student_params)
      redirect_to @student
    else
      render :edit
    end
  end

  def destroy
    @student = Student.find(params[:id])
    @student.grades.destroy_all
    @student.destroy
    redirect_to students_path
  end

  private

  def require_login
    unless session[:user_id] == "admin"
      redirect_to login_path, alert: "Сначала войдите в систему"
    end
  end

  def student_params
    params.require(:student).permit(:full_name, :group, :attendance)
  end

  # Старый метод для реальных столбцов
  def sorting_param
    allowed_columns = {
      "full_name" => "full_name",
      "group" => "\"group\"",
      "attendance" => "attendance",
      "performance" => "performance",
      "debts" => "debts"
    }

    sort_column = allowed_columns[params[:sort]] || "full_name"
    sort_direction = params[:direction] == "desc" ? "DESC" : "ASC"
    "#{sort_column} #{sort_direction}"
  end

  # Новый метод для in-memory сортировки по виртуальным полям
  def sort_in_ruby!(field)
    sort_direction = (params[:direction] == "desc") ? :desc : :asc
    @students = @students.to_a.sort_by { |st| st.send(field) }
    @students.reverse! if sort_direction == :desc
  end
end
