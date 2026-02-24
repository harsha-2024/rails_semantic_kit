# frozen_string_literal: true
module RailsSemanticKit
  class Engine < ::Rails::Engine
    isolate_namespace RailsSemanticKit

    initializer "rails_semantic_kit.autoload", before: :set_autoload_paths do |app|
      # nothing special here; Rails handles engine autoloading
    end
  end
end
