class UsersController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :user_not_found
  def index
    @users = User.all

    render json: @users
  end

  def show
    @user = User.find(params[:id])

    render json: @user
  end

  def create
    @user = User.new(user_params)

    if @user.save
      render json: @user, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end


  def update
    @user = User.find(params[:id])

    if @user.update(user_params)
      render json: @user, status: :ok
    else
      render json: { errors: @user.errors.full_messages },
      status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])

    @user.destroy

    head :no_content
  end

  private

  def user_params
    params.require(:user).permit(:name, :email)
  end

  def user_not_found
  render json: { error: "User not found" }, status: :not_found
  end
end
