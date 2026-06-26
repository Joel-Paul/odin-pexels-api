require "#{Rails.root}/app/services/pexels_api.rb"

class StaticPagesController < ApplicationController
  def home
    collection_id = params[:collection_id]
    unless collection_id.nil? or collection_id.empty? then
      pexels_api = PexelsAPI.new ENV["pexels_api_key"]
      @media = pexels_api.collection(collection_id)
    end
  end
end
