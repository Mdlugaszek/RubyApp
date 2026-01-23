class ForumThread < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy

  validates :title, :topic, presence: true
end
