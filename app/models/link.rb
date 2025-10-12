class Link < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true, format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) }
  validates :short_code, presence: true, uniqueness: true

  before_validation :generate_short_code, on: :create

  def short_url
    "#{Rails.application.routes.url_helpers.root_url}#{short_code}"
  end

  private

  def generate_short_code
    self.short_code = SecureRandom.alphanumeric(6) while short_code.blank? || Link.exists?(short_code: short_code)
  end
end
