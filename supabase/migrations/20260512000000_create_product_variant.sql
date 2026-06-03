-- Crear tabla de variantes de productos
-- Esta tabla se debe ejecutar antes de add_variant_to_cart.sql

CREATE TABLE IF NOT EXISTS "product_variant" (
  "IdVariant"       UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  "IdProduct"       UUID NOT NULL REFERENCES "product"("IdProduct") ON DELETE CASCADE,
  "Color"           TEXT,
  "Size"            TEXT,
  "Stock"           INTEGER NOT NULL DEFAULT 0,
  "Price"           NUMERIC(10,2),
  "sku"             TEXT UNIQUE,
  "created_at"      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  "updated_at"      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Habilitar RLS en la tabla de variantes
ALTER TABLE "product_variant" ENABLE ROW LEVEL SECURITY;

-- Crear índice para búsquedas rápidas
CREATE INDEX idx_product_variant_product_id ON "product_variant"("IdProduct");
