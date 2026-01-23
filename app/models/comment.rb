class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :forum_thread
  has_and_belongs_to_many :liking_users, class_name: "User", join_table: "comments_users"

  validates :body, presence: true
end
