# frozen_string_literal: true
module RailsSemanticKit
  class BuildEmbeddingJob < ApplicationJob
    queue_as :default

    def perform(klass, id)
      record = klass.constantize.find_by(id: id)
      return unless record

      text = record.respond_to?(:rsk_text_payload) ? record.rsk_text_payload : record.to_s
      client = RailsSemanticKit.config.embedding_client || RailsSemanticKit::Client::NullClient.new
      vector = client.embed(text)

      doc = record.rsk_document || record.build_rsk_document(content: text, dimension: vector.size)
      doc.save! unless doc.persisted?

      # upsert embedding
      emb = doc.embedding || doc.build_embedding
      # Assigning a Ruby array; pg gem will cast to vector if registered in host app
      emb.embedding = vector
      emb.save!
    end
  end
end
