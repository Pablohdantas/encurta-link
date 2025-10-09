class Link < ApplicationRecord
  belongs_to :user

  validates :original_url, presence: true, format: URI.regexp(%w[http https])
  validates :short_code, presence: true, uniqueness: true

  before_validation :generate_short_code, on: :create
  before_validation :normalize_url

  private

  def generate_short_code
    return if self.short_code.present?
    self.short_code = SecureRandom.urlsafe_base64(6)
    while Link.exists?(short_code: self.short_code)
      self.short_code = SecureRandom.urlsafe_base64(6)
    end
  end

  def normalize_url
    return if original_url.blank?

    unless original_url.starts_with?("http://") || original_url.starts_with?("https://")
      self.original_url = "http://#{original_url}"
    end
  end
end
