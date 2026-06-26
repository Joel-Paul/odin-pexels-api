
class PexelsAPI
  include HTTParty
  base_uri "https://api.pexels.com/v1"

  def initialize(api_key)
    @auth = { Authorization: api_key }
  end

  def collection(collection_id, type = "", sort = "asc", page = 1, per_page = 15)
    self.class.get("/collections/#{collection_id}?type=#{type}?sort=#{sort}?page=#{page}?per_page=#{per_page}", headers: @auth)["media"]
  end
end
