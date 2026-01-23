class Admin::CommentsController < Admin::BaseController
  def index
    @comments = Comment.order(created_at: :desc)
  end

  def destroy
    @comment = Comment.find(params[:id])
    @comment.destroy
    redirect_to admin_comments_path, notice: "Komentarz został usunięty."
  end
end
