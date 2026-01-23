class UsersController < ApplicationController
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to root_path, notice: "Konto utworzone"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = if params[:id]
      User.find(params[:id])
    else
      current_user
    end

    redirect_to login_path, alert: "Proszę się zalogować" unless @user
  end

  def following
    @title = "Obserwowani"
    @user  = User.find(params[:id])
    @users = @user.following
    render 'show_follow'
  end

  def followers
    @title = "Obserwujący"
    @user  = User.find(params[:id])
    @users = @user.followers
    render 'show_follow'
  end

  private

  def user_params
    params.require(:user).permit(:login, :display_name, :password, :password_confirmation)
  end
end
