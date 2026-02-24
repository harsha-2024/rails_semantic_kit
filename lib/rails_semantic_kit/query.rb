# frozen_string_literal: true
module RailsSemanticKit
  class Query
    OPS = { cosine: "embedding <=> $1", l2: "embedding <-> $1", ip: "embedding <#> $1" }.freeze

    def initialize(embedding:, limit: 10, metric: :cosine, where: nil)
      @embedding = embedding
      @limit     = limit
      @ops       = OPS.fetch(metric)
      @where     = where
    end

    def nearest
      base = RailsSemanticKit::Embedding.select("rsk_embeddings.*, #{@ops} AS distance")
      base = base.where(@where) if @where
      base.order("distance ASC").limit(@limit).to_a
    end
  end
end
