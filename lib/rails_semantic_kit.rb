# frozen_string_literal: true
require "rails"
require "rails_semantic_kit/version"
require "rails_semantic_kit/engine"

module RailsSemanticKit
  # global configuration
  class << self
    attr_accessor :config
  end

  self.config = Struct.new(:embedding_client, :default_dimension, keyword_init: true)
                    .new(default_dimension: 1536)
end
