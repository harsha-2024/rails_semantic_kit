# frozen_string_literal: true
module RailsSemanticKit
  class SearchController < ApplicationController
    def show
      q = params[:q].to_s
      return unless q.present?

      client   = RailsSemanticKit.config.embedding_client || RailsSemanticKit::Client::NullClient.new
      vector   = client.embed(q)
      @results = RailsSemanticKit::Query.new(embedding: vector, limit: 10, metric: :cosine).nearest

      respond_to do |f|
        f.turbo_stream
        f.html
      end
    end
  end
end
