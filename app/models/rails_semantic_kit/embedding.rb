# frozen_string_literal: true
module RailsSemanticKit
  class Embedding < ApplicationRecord
    self.table_name = "rsk_embeddings"
    belongs_to :rsk_document, class_name: "RailsSemanticKit::Document"
  end
end
