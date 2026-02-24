# frozen_string_literal: true
module RailsSemanticKit
  class Document < ApplicationRecord
    self.table_name = "rsk_documents"
    belongs_to :source, polymorphic: true, optional: true
    has_one :embedding, class_name: "RailsSemanticKit::Embedding", dependent: :destroy
  end
end
