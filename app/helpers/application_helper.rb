module ApplicationHelper
  def toggle_direction
    params[:direction] == "asc" ? "desc" : "asc"
  end
end
