# frozen_string_literal: true
module RailsSemanticKit
  module Vectorizable
    extend ActiveSupport::Concern

    included do
      has_one :rsk_document, class_name: "RailsSemanticKit::Document", as: :source, dependent: :destroy
      after_commit :rsk_enqueue_embedding, on: [:create, :update]
    end

    # override in host model to customize the text used for embeddings
    def rsk_text_payload
      respond_to?(:to_plain_text) ? to_plain_text : to_s
    end

    private

    def rsk_enqueue_embedding
      RailsSemanticKit::BuildEmbeddingJob.perform_later(self.class.name, id)
    end
  end
end
