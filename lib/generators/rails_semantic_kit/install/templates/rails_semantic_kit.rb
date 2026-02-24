# Configure RailsSemanticKit in the host app
RailsSemanticKit.config.embedding_client ||= RailsSemanticKit::Client::NullClient.new
RailsSemanticKit.config.default_dimension ||= 1536
