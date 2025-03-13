class SessionsController < ApplicationController
  ADMIN_CREDENTIALS = { username: "123", password: "123" }

  def new
  end

  def create
    if params[:username] == ADMIN_CREDENTIALS[:username] && params[:password] == ADMIN_CREDENTIALS[:password]
      session[:user_id] = "admin"
      redirect_to students_path, notice: "Вы вошли в систему"
    else
      flash[:alert] = "Неправильный email или пароль"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Вы вышли из системы"
  end
end
