class CommentsController < ApplicationController
  before_action :require_login

  def create
    thread = ForumThread.find(params[:forum_thread_id])
    comment = thread.comments.build(comment_params.merge(user: current_user))
    redirect_to forum_thread_path(thread) if comment.save
  end

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end
