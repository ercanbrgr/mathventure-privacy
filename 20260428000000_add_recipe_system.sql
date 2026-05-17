/*
  # Recipe System - Reçete Sistemi

  1. New Tables
    - `recipes`
      - `id` (uuid, primary key)
      - `product_id` (uuid) - Bitmiş ürün referansı
      - `name` (text) - Reçete adı
      - `portion_count` (integer) - Kaç porsiyon üretir (default 1)
      - `notes` (text) - Notlar
      - `user_id` (uuid) - Kullanıcı referansı
      - `created_at` (timestamptz)
      - `updated_at` (timestamptz)

    - `recipe_ingredients`
      - `id` (uuid, primary key)
      - `recipe_id` (uuid) - Reçete referansı
      - `ingredient_product_id` (uuid) - Ham madde ürün referansı
      - `quantity` (decimal) - Miktar
      - `unit` (text) - Birim (gr, kg, adet, ml, lt)
      - `created_at` (timestamptz)

    - `consumption_log`
      - `id` (uuid, primary key)
      - `sale_id` (uuid) - Satış referansı
      - `product_id` (uuid) - Bitmiş ürün
      - `ingredient_product_id` (uuid) - Kullanılan ham madde
      - `quantity_used` (decimal) - Kullanılan miktar
      - `unit` (text) - Birim
      - `user_id` (uuid)
      - `created_at` (timestamptz)

  2. Security
    - Enable RLS on all tables
    - Add policies for user-specific data access
*/

-- Recipes table
CREATE TABLE IF NOT EXISTS recipes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id uuid NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  name text NOT NULL,
  portion_count integer DEFAULT 1,
  notes text,
  user_id uuid REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  UNIQUE(product_id, user_id)
);

-- Recipe ingredients table
CREATE TABLE IF NOT EXISTS recipe_ingredients (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  recipe_id uuid NOT NULL REFERENCES recipes(id) ON DELETE CASCADE,
  ingredient_product_id uuid NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  quantity decimal(10,3) NOT NULL,
  unit text NOT NULL DEFAULT 'adet',
  created_at timestamptz DEFAULT now()
);

-- Consumption log table
CREATE TABLE IF NOT EXISTS consumption_log (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  sale_id uuid REFERENCES sales(id) ON DELETE SET NULL,
  product_id uuid NOT NULL REFERENCES products(id),
  ingredient_product_id uuid NOT NULL REFERENCES products(id),
  quantity_used decimal(10,3) NOT NULL,
  unit text NOT NULL,
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now()
);

-- Enable RLS
ALTER TABLE recipes ENABLE ROW LEVEL SECURITY;
ALTER TABLE recipe_ingredients ENABLE ROW LEVEL SECURITY;
ALTER TABLE consumption_log ENABLE ROW LEVEL SECURITY;

-- Recipes policies
CREATE POLICY "Users can view own recipes"
  ON recipes FOR SELECT
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL);

CREATE POLICY "Users can insert own recipes"
  ON recipes FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can update own recipes"
  ON recipes FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL)
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "Users can delete own recipes"
  ON recipes FOR DELETE
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL);

-- Recipe ingredients policies
CREATE POLICY "Users can view recipe ingredients"
  ON recipe_ingredients FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM recipes
      WHERE recipes.id = recipe_ingredients.recipe_id
      AND (recipes.user_id = auth.uid() OR recipes.user_id IS NULL)
    )
  );

CREATE POLICY "Users can insert recipe ingredients"
  ON recipe_ingredients FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM recipes
      WHERE recipes.id = recipe_ingredients.recipe_id
      AND (recipes.user_id = auth.uid() OR recipes.user_id IS NULL)
    )
  );

CREATE POLICY "Users can update recipe ingredients"
  ON recipe_ingredients FOR UPDATE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM recipes
      WHERE recipes.id = recipe_ingredients.recipe_id
      AND (recipes.user_id = auth.uid() OR recipes.user_id IS NULL)
    )
  );

CREATE POLICY "Users can delete recipe ingredients"
  ON recipe_ingredients FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM recipes
      WHERE recipes.id = recipe_ingredients.recipe_id
      AND (recipes.user_id = auth.uid() OR recipes.user_id IS NULL)
    )
  );

-- Consumption log policies
CREATE POLICY "Users can view own consumption log"
  ON consumption_log FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

CREATE POLICY "Users can insert own consumption log"
  ON consumption_log FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_recipes_product_id ON recipes(product_id);
CREATE INDEX IF NOT EXISTS idx_recipes_user_id ON recipes(user_id);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_recipe_id ON recipe_ingredients(recipe_id);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_ingredient_id ON recipe_ingredients(ingredient_product_id);
CREATE INDEX IF NOT EXISTS idx_consumption_log_sale_id ON consumption_log(sale_id);
CREATE INDEX IF NOT EXISTS idx_consumption_log_user_id ON consumption_log(user_id);
CREATE INDEX IF NOT EXISTS idx_consumption_log_created_at ON consumption_log(created_at);

-- Add is_raw_material flag to products table
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'products' AND column_name = 'is_raw_material'
  ) THEN
    ALTER TABLE products ADD COLUMN is_raw_material boolean DEFAULT false;
  END IF;
END $$;

-- Add unit column to products table
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'products' AND column_name = 'unit'
  ) THEN
    ALTER TABLE products ADD COLUMN unit text DEFAULT 'adet';
  END IF;
END $$;

COMMENT ON TABLE recipes IS 'Ürün reçeteleri - Her bitmiş ürün için ham madde listesi';
COMMENT ON TABLE recipe_ingredients IS 'Reçete malzemeleri - Reçetelerde kullanılan ham maddeler';
COMMENT ON TABLE consumption_log IS 'Sarf kayıtları - Satışlarda kullanılan ham madde miktarları';
COMMENT ON COLUMN products.is_raw_material IS 'Ham madde mi yoksa bitmiş ürün mü?';
COMMENT ON COLUMN products.unit IS 'Ölçü birimi: adet, kg, gr, lt, ml';
