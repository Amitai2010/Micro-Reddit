class Post < ApplicationRecord
  belongs_to :user
  has_many :comments

  validates :url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
                            message: "must be a valid URL" }
end
