class RenameCommentLikesToCommentsUsers < ActiveRecord::Migration[8.1]
  def change
    rename_table :comment_likes, :comments_users
  end
end
