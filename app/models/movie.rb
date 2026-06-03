class Movie < ApplicationRecord
  enum :status, {
    want_to_watch: 0,
    watching: 1,
    watched: 2
  }
  scope :want_to_watch, -> { where(status: "want_to_watch") }
scope :watched, -> { where(status: "watched") }

scope :high_rating, -> { where("rating >= ?", 8) }

scope :released_this_year, -> {
  where("extract(year from release_date) = ?", Date.today.year)
}
end