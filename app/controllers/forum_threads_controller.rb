class ForumThreadsController < ApplicationController
before_action :require_login, only: [:new, :create]

  def index
    @forum_threads = ForumThread.order(created_at: :desc)
    @forum_thread = ForumThread.new
  end

  def show
    @forum_thread = ForumThread.find(params[:id])
    @comment = Comment.new
  end

  def create
    @forum_thread = current_user.forum_threads.build(thread_params)
    if @forum_thread.save
      redirect_to forum_threads_path
    else
      render :index
    end
  end

  private

  def thread_params
    params.require(:forum_thread).permit(:title, :topic)
  end
end
