# frozen_string_literal: true
require "rails/generators"
module RailsSemanticKit
  module Generators
    class InstallGenerator < Rails::Generators::Base
      source_root File.expand_path("templates", __dir__)

      def copy_initializer
        template "rails_semantic_kit.rb", "config/initializers/rails_semantic_kit.rb"
      end

      def create_migration
        migration_template = "create_embeddings.rb"
        timestamp = Time.now.utc.strftime("%Y%m%d%H%M%S")
        copy_file migration_template, "db/migrate/#{timestamp}_create_rsk_embeddings.rb"
      end
    end
  end
end
