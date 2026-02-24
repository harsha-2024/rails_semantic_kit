class CreateRskEmbeddings < ActiveRecord::Migration[7.1]
  def up
    execute "CREATE EXTENSION IF NOT EXISTS vector"

    create_table :rsk_documents do |t|
      t.references :source, polymorphic: true, index: true
      t.text :content, null: false
      t.integer :dimension, null: false
      t.timestamps
    end

    create_table :rsk_embeddings do |t|
      t.references :rsk_document, null: false, foreign_key: true
      t.column :embedding, "vector(1536)", null: false
      t.timestamps
    end

    execute "CREATE INDEX idx_rsk_embeddings_hnsw ON rsk_embeddings USING hnsw (embedding vector_cosine_ops)"
  end

  def down
    drop_table :rsk_embeddings
    drop_table :rsk_documents
  end
end
