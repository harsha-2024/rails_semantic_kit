# frozen_string_literal: true
module RailsSemanticKit
  module Client
    # A placeholder embedding client; replace with OpenAI/local/etc.
    class NullClient
      def embed(text)
        # deterministic toy embedding (do NOT use in production)
        arr = text.to_s.bytes.first(16).map { |b| (b % 100) / 100.0 }
        # pad to default dimension
        dim = RailsSemanticKit.config.default_dimension || 1536
        (arr + Array.new([dim - arr.size,0].max, 0.0)).first(dim)
      end
    end
  end
end
