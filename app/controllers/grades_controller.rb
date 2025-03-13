class GradesController < ApplicationController
  protect_from_forgery with: :null_session

  def update
    grade = Grade.find_or_initialize_by(
      student_id: params[:student_id],
      discipline_id: params[:discipline_id]
    )
    grade.average = params[:average]

    if grade.save
      render json: { success: true, average: grade.average }
    else
      render json: { success: false, errors: grade.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
