class User < ApplicationRecord
  has_secure_password

  has_many :forum_threads, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :login, presence: true, uniqueness: true
  validates :display_name, presence: true

  has_many :active_relationships, class_name: "Relationship",
                                  foreign_key: "follower_id",
                                  dependent: :destroy
  has_many :following, through: :active_relationships, source: :followed

  has_and_belongs_to_many :liked_comments, class_name: "Comment", join_table: "comments_users"

  has_many :passive_relationships, class_name: "Relationship",
                                  foreign_key: "followed_id",
                                  dependent: :destroy
  has_many :followers, through: :passive_relationships, source: :follower

  def follow(other_user)
    following << other_user
  end

  def unfollow(other_user)
    following.delete(other_user)
  end

  def following?(other_user)
    following.include?(other_user)
  end

  def admin?
    login == "admin"
  end
end