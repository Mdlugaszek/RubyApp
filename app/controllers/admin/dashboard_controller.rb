class Admin::DashboardController < Admin::BaseController
  def index
    @users_count = User.count
    @threads_count = ForumThread.count
    @comments_count = Comment.count
    
    @latest_users = User.order(created_at: :desc).limit(5)
    @latest_threads = ForumThread.order(created_at: :desc).limit(5)
    @latest_comments = Comment.order(created_at: :desc).limit(5)
  end
end
