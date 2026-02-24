# RailsSemanticKit

A mountable Rails engine for **semantic search on Postgres** using **pgvector**, with Hotwire/Turbo views and background embedding jobs. Targets Rails 7.1+ and Ruby 3.3+.

## Install (host app)

```ruby
# Gemfile
gem "rails_semantic_kit", path: "../rails_semantic_kit"
```

```bash
bin/rails rails_semantic_kit:install
bin/rails db:migrate
```

Mount the engine:

```ruby
# config/routes.rb
mount RailsSemanticKit::Engine => "/semantic"
```

Make a model vectorizable:

```ruby
class Article < ApplicationRecord
  include RailsSemanticKit::Vectorizable
  def rsk_text_payload = [title, body].join("

")
end
```

## Query programmatically

```ruby
emb = RailsSemanticKit.config.embedding_client.embed("quantum memory")
RailsSemanticKit::Query.new(embedding: emb, limit: 10).nearest
```

## Notes
- Requires Postgres with `CREATE EXTENSION vector` and HNSW index.
- Turbo Streams used for live updates; enable Action Cable in production as needed.
- Consider Solid Cache/Queue for infra-light scale.

## License
MIT
