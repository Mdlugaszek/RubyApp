class Admin::ForumThreadsController < Admin::BaseController
  def index
    @forum_threads = ForumThread.order(created_at: :desc)
  end

  def destroy
    @forum_thread = ForumThread.find(params[:id])
    @forum_thread.destroy
    redirect_to admin_forum_threads_path, notice: "Wątek został usunięty."
  end
end
