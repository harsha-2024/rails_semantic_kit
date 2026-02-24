# frozen_string_literal: true
require_relative "lib/rails_semantic_kit/version"

Gem::Specification.new do |spec|
  spec.name          = "rails_semantic_kit"
  spec.version       = RailsSemanticKit::VERSION
  spec.authors       = ["rails_semantic_kit Authors"]
  spec.email         = ["you@example.com"]

  spec.summary       = "Rails engine for pgvector-powered semantic search (RAG-friendly)."
  spec.description   = "Mountable engine providing vectorizable concerns, embeddings, query APIs, and Turbo UI for semantic search on Postgres via pgvector."
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 3.1"

  spec.files = Dir["app/**/*", "lib/**/*", "config/**/*", "README.md", "LICENSE.txt", "CHANGELOG.md"]
  spec.metadata = {
    "homepage_uri" => "https://github.com/harsha-2024/rails_semantic_kit",
    "source_code_uri" => "https://github.com/harsha-2024/rails_semantic_kit",
    "changelog_uri" => "https://github.com/harsha-2024/rails_semantic_kit/blob/main/CHANGELOG.md",
    "rubygems_mfa_required" => "true"
  }

  spec.add_runtime_dependency "rails", ">= 7.1"
  spec.add_runtime_dependency "pg"
  spec.add_runtime_dependency "pgvector"
  spec.add_runtime_dependency "turbo-rails"
  # Optional infra-light scale primitives (uncomment in host app):
  # spec.add_runtime_dependency "solid_queue"
  # spec.add_runtime_dependency "solid_cache"
end
