class Admin::UsersController < Admin::BaseController
  def index
    @users = User.order(created_at: :desc)
  end

  def destroy
    @user = User.find(params[:id])
    if @user.forum_threads.any?
      redirect_to admin_users_path, alert: "Nie można usunąć użytkownika, który posiada utworzone wątki."
    elsif @user == current_user
      redirect_to admin_users_path, alert: "Nie możesz usunąć samego siebie."
    else
      @user.destroy
      redirect_to admin_users_path, notice: "Użytkownik został usunięty."
    end
  end
end
