class CommentLikesController < ApplicationController
  before_action :require_login

  def create
    @comment = Comment.find(params[:comment_id])
    current_user.liked_comments << @comment
    redirect_back fallback_location: root_path
  end

  def destroy
    @comment = Comment.find(params[:id])
    current_user.liked_comments.delete(@comment)
    redirect_back fallback_location: root_path
  end
end
