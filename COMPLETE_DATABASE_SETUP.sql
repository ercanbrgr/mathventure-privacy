/*
  ========================================
  BRGR - COMPLETE DATABASE SETUP
  Tüm Sistem Tabloları + Reçete Sistemi
  ========================================
  
  Bu dosya tüm veritabanı yapısını sıfırdan oluşturur:
  1. Temel POS tabloları (ürünler, satışlar, müşteriler)
  2. Kullanıcı yönetimi ve ek özellikler
  3. Reçete ve sarf takip sistemi
  
  Kullanım: Supabase SQL Editor'de çalıştırın
*/

-- ========================================
-- PART 1: TEMEL POS SİSTEMİ
-- ========================================

-- Products table
CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  barcode text UNIQUE,
  price decimal(10,2) NOT NULL DEFAULT 0,
  stock integer NOT NULL DEFAULT 0,
  critical_stock_level integer NOT NULL DEFAULT 5,
  photo_url text,
  category text DEFAULT 'Genel',
  cost_price decimal(10,2) DEFAULT 0,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Sales table
CREATE TABLE IF NOT EXISTS sales (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  total_amount decimal(10,2) NOT NULL,
  payment_method text NOT NULL DEFAULT 'cash',
  customer_id uuid,
  notes text,
  created_at timestamptz DEFAULT now()
);

-- Sale items table
CREATE TABLE IF NOT EXISTS sale_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  sale_id uuid NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
  product_id uuid NOT NULL REFERENCES products(id),
  quantity integer NOT NULL,
  unit_price decimal(10,2) NOT NULL,
  subtotal decimal(10,2) NOT NULL
);

-- Customers table
CREATE TABLE IF NOT EXISTS customers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  phone text,
  address text,
  total_debt decimal(10,2) NOT NULL DEFAULT 0,
  created_at timestamptz DEFAULT now()
);

-- Credit ledger table
CREATE TABLE IF NOT EXISTS credit_ledger (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  customer_id uuid NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  type text NOT NULL,
  amount decimal(10,2) NOT NULL,
  description text,
  sale_id uuid REFERENCES sales(id),
  created_at timestamptz DEFAULT now()
);

-- AI alerts table
CREATE TABLE IF NOT EXISTS ai_alerts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  message text NOT NULL,
  type text NOT NULL,
  product_id uuid REFERENCES products(id),
  is_read boolean NOT NULL DEFAULT false,
  created_at timestamptz DEFAULT now()
);

-- Add foreign key for customer in sales
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.table_constraints
    WHERE constraint_name = 'sales_customer_id_fkey'
    AND table_name = 'sales'
  ) THEN
    ALTER TABLE sales ADD CONSTRAINT sales_customer_id_fkey
    FOREIGN KEY (customer_id) REFERENCES customers(id);
  END IF;
END $$;

-- ========================================
-- PART 2: KULLANICI YÖNETİMİ VE EK ÖZELLİKLER
-- ========================================

-- User profiles table
CREATE TABLE IF NOT EXISTS user_profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  shop_name text NOT NULL,
  email text NOT NULL,
  phone text,
  dark_mode boolean DEFAULT false,
  created_at timestamptz DEFAULT now()
);

-- Add user_id to existing tables
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'products' AND column_name = 'user_id'
  ) THEN
    ALTER TABLE products ADD COLUMN user_id uuid REFERENCES auth.users(id);
  END IF;
END $$;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'sales' AND column_name = 'user_id'
  ) THEN
    ALTER TABLE sales ADD COLUMN user_id uuid REFERENCES auth.users(id);
  END IF;
END $$;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'customers' AND column_name = 'user_id'
  ) THEN
    ALTER TABLE customers ADD COLUMN user_id uuid REFERENCES auth.users(id);
  END IF;
END $$;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'ai_alerts' AND column_name = 'user_id'
  ) THEN
    ALTER TABLE ai_alerts ADD COLUMN user_id uuid REFERENCES auth.users(id);
  END IF;
END $$;

-- Expenses table
CREATE TABLE IF NOT EXISTS expenses (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  category text NOT NULL,
  amount decimal(10,2) NOT NULL,
  description text,
  date date NOT NULL DEFAULT CURRENT_DATE,
  created_at timestamptz DEFAULT now()
);

-- Suppliers table
CREATE TABLE IF NOT EXISTS suppliers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  name text NOT NULL,
  contact text,
  phone text,
  address text,
  created_at timestamptz DEFAULT now()
);

-- Product suppliers junction table
CREATE TABLE IF NOT EXISTS product_suppliers (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id uuid NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  supplier_id uuid NOT NULL REFERENCES suppliers(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now(),
  UNIQUE(product_id, supplier_id)
);

-- Sale cancellations table
CREATE TABLE IF NOT EXISTS sale_cancellations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  sale_id uuid NOT NULL REFERENCES sales(id) ON DELETE CASCADE,
  user_id uuid NOT NULL REFERENCES auth.users(id),
  reason text,
  created_at timestamptz DEFAULT now()
);

-- Product returns table
CREATE TABLE IF NOT EXISTS product_returns (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  sale_id uuid NOT NULL REFERENCES sales(id),
  product_id uuid NOT NULL REFERENCES products(id),
  quantity integer NOT NULL,
  amount decimal(10,2) NOT NULL,
  reason text,
  created_at timestamptz DEFAULT now()
);

-- Favorite products table
CREATE TABLE IF NOT EXISTS favorite_products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  product_id uuid NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  created_at timestamptz DEFAULT now(),
  UNIQUE(user_id, product_id)
);

-- Add is_cancelled flag to sales
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'sales' AND column_name = 'is_cancelled'
  ) THEN
    ALTER TABLE sales ADD COLUMN is_cancelled boolean DEFAULT false;
  END IF;
END $$;

-- ========================================
-- PART 3: REÇETE VE SARF TAKİP SİSTEMİ
-- ========================================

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

-- ========================================
-- ROW LEVEL SECURITY (RLS)
-- ========================================

ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE sales ENABLE ROW LEVEL SECURITY;
ALTER TABLE sale_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE credit_ledger ENABLE ROW LEVEL SECURITY;
ALTER TABLE ai_alerts ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE expenses ENABLE ROW LEVEL SECURITY;
ALTER TABLE suppliers ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_suppliers ENABLE ROW LEVEL SECURITY;
ALTER TABLE sale_cancellations ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_returns ENABLE ROW LEVEL SECURITY;
ALTER TABLE favorite_products ENABLE ROW LEVEL SECURITY;
ALTER TABLE recipes ENABLE ROW LEVEL SECURITY;
ALTER TABLE recipe_ingredients ENABLE ROW LEVEL SECURITY;
ALTER TABLE consumption_log ENABLE ROW LEVEL SECURITY;

-- ========================================
-- POLICIES - Güvenlik Politikaları
-- ========================================

-- Products policies
DROP POLICY IF EXISTS "Users can view all products" ON products;
DROP POLICY IF EXISTS "Users can view own products" ON products;
CREATE POLICY "Users can view own products"
  ON products FOR SELECT
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL);

DROP POLICY IF EXISTS "Users can insert products" ON products;
DROP POLICY IF EXISTS "Users can insert own products" ON products;
CREATE POLICY "Users can insert own products"
  ON products FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can update products" ON products;
DROP POLICY IF EXISTS "Users can update own products" ON products;
CREATE POLICY "Users can update own products"
  ON products FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL)
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can delete products" ON products;
DROP POLICY IF EXISTS "Users can delete own products" ON products;
CREATE POLICY "Users can delete own products"
  ON products FOR DELETE
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL);

-- Sales policies
DROP POLICY IF EXISTS "Users can view all sales" ON sales;
CREATE POLICY "Users can view all sales"
  ON sales FOR SELECT
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can insert sales" ON sales;
CREATE POLICY "Users can insert sales"
  ON sales FOR INSERT
  TO authenticated
  WITH CHECK (true);

DROP POLICY IF EXISTS "Users can update sales" ON sales;
CREATE POLICY "Users can update sales"
  ON sales FOR UPDATE
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can delete sales" ON sales;
CREATE POLICY "Users can delete sales"
  ON sales FOR DELETE
  TO authenticated
  USING (true);

-- Sale items policies
DROP POLICY IF EXISTS "Users can view all sale_items" ON sale_items;
CREATE POLICY "Users can view all sale_items"
  ON sale_items FOR SELECT
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can insert sale_items" ON sale_items;
CREATE POLICY "Users can insert sale_items"
  ON sale_items FOR INSERT
  TO authenticated
  WITH CHECK (true);

DROP POLICY IF EXISTS "Users can update sale_items" ON sale_items;
CREATE POLICY "Users can update sale_items"
  ON sale_items FOR UPDATE
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can delete sale_items" ON sale_items;
CREATE POLICY "Users can delete sale_items"
  ON sale_items FOR DELETE
  TO authenticated
  USING (true);

-- Customers policies
DROP POLICY IF EXISTS "Users can view all customers" ON customers;
CREATE POLICY "Users can view all customers"
  ON customers FOR SELECT
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can insert customers" ON customers;
CREATE POLICY "Users can insert customers"
  ON customers FOR INSERT
  TO authenticated
  WITH CHECK (true);

DROP POLICY IF EXISTS "Users can update customers" ON customers;
CREATE POLICY "Users can update customers"
  ON customers FOR UPDATE
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can delete customers" ON customers;
CREATE POLICY "Users can delete customers"
  ON customers FOR DELETE
  TO authenticated
  USING (true);

-- Credit ledger policies
DROP POLICY IF EXISTS "Users can view all credit_ledger" ON credit_ledger;
CREATE POLICY "Users can view all credit_ledger"
  ON credit_ledger FOR SELECT
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can insert credit_ledger" ON credit_ledger;
CREATE POLICY "Users can insert credit_ledger"
  ON credit_ledger FOR INSERT
  TO authenticated
  WITH CHECK (true);

DROP POLICY IF EXISTS "Users can update credit_ledger" ON credit_ledger;
CREATE POLICY "Users can update credit_ledger"
  ON credit_ledger FOR UPDATE
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can delete credit_ledger" ON credit_ledger;
CREATE POLICY "Users can delete credit_ledger"
  ON credit_ledger FOR DELETE
  TO authenticated
  USING (true);

-- AI alerts policies
DROP POLICY IF EXISTS "Users can view all ai_alerts" ON ai_alerts;
CREATE POLICY "Users can view all ai_alerts"
  ON ai_alerts FOR SELECT
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can insert ai_alerts" ON ai_alerts;
CREATE POLICY "Users can insert ai_alerts"
  ON ai_alerts FOR INSERT
  TO authenticated
  WITH CHECK (true);

DROP POLICY IF EXISTS "Users can update ai_alerts" ON ai_alerts;
CREATE POLICY "Users can update ai_alerts"
  ON ai_alerts FOR UPDATE
  TO authenticated
  USING (true);

DROP POLICY IF EXISTS "Users can delete ai_alerts" ON ai_alerts;
CREATE POLICY "Users can delete ai_alerts"
  ON ai_alerts FOR DELETE
  TO authenticated
  USING (true);

-- User profiles policies
DROP POLICY IF EXISTS "Users can view own profile" ON user_profiles;
CREATE POLICY "Users can view own profile"
  ON user_profiles FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

DROP POLICY IF EXISTS "Users can insert own profile" ON user_profiles;
CREATE POLICY "Users can insert own profile"
  ON user_profiles FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = id);

DROP POLICY IF EXISTS "Users can update own profile" ON user_profiles;
CREATE POLICY "Users can update own profile"
  ON user_profiles FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Expenses policies
DROP POLICY IF EXISTS "Users can view own expenses" ON expenses;
CREATE POLICY "Users can view own expenses"
  ON expenses FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can insert own expenses" ON expenses;
CREATE POLICY "Users can insert own expenses"
  ON expenses FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can update own expenses" ON expenses;
CREATE POLICY "Users can update own expenses"
  ON expenses FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can delete own expenses" ON expenses;
CREATE POLICY "Users can delete own expenses"
  ON expenses FOR DELETE
  TO authenticated
  USING (user_id = auth.uid());

-- Suppliers policies
DROP POLICY IF EXISTS "Users can view own suppliers" ON suppliers;
CREATE POLICY "Users can view own suppliers"
  ON suppliers FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can insert own suppliers" ON suppliers;
CREATE POLICY "Users can insert own suppliers"
  ON suppliers FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can update own suppliers" ON suppliers;
CREATE POLICY "Users can update own suppliers"
  ON suppliers FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can delete own suppliers" ON suppliers;
CREATE POLICY "Users can delete own suppliers"
  ON suppliers FOR DELETE
  TO authenticated
  USING (user_id = auth.uid());

-- Product suppliers policies
DROP POLICY IF EXISTS "Users can view product suppliers" ON product_suppliers;
CREATE POLICY "Users can view product suppliers"
  ON product_suppliers FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM products
      WHERE products.id = product_suppliers.product_id
      AND (products.user_id = auth.uid() OR products.user_id IS NULL)
    )
  );

DROP POLICY IF EXISTS "Users can insert product suppliers" ON product_suppliers;
CREATE POLICY "Users can insert product suppliers"
  ON product_suppliers FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM products
      WHERE products.id = product_suppliers.product_id
      AND (products.user_id = auth.uid() OR products.user_id IS NULL)
    )
  );

DROP POLICY IF EXISTS "Users can delete product suppliers" ON product_suppliers;
CREATE POLICY "Users can delete product suppliers"
  ON product_suppliers FOR DELETE
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM products
      WHERE products.id = product_suppliers.product_id
      AND (products.user_id = auth.uid() OR products.user_id IS NULL)
    )
  );

-- Sale cancellations policies
DROP POLICY IF EXISTS "Users can view own sale cancellations" ON sale_cancellations;
CREATE POLICY "Users can view own sale cancellations"
  ON sale_cancellations FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can insert own sale cancellations" ON sale_cancellations;
CREATE POLICY "Users can insert own sale cancellations"
  ON sale_cancellations FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

-- Product returns policies
DROP POLICY IF EXISTS "Users can view product returns" ON product_returns;
CREATE POLICY "Users can view product returns"
  ON product_returns FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM sales
      WHERE sales.id = product_returns.sale_id
      AND (sales.user_id = auth.uid() OR sales.user_id IS NULL)
    )
  );

DROP POLICY IF EXISTS "Users can insert product returns" ON product_returns;
CREATE POLICY "Users can insert product returns"
  ON product_returns FOR INSERT
  TO authenticated
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM sales
      WHERE sales.id = product_returns.sale_id
      AND (sales.user_id = auth.uid() OR sales.user_id IS NULL)
    )
  );

-- Favorite products policies
DROP POLICY IF EXISTS "Users can view own favorites" ON favorite_products;
CREATE POLICY "Users can view own favorites"
  ON favorite_products FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can insert own favorites" ON favorite_products;
CREATE POLICY "Users can insert own favorites"
  ON favorite_products FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can delete own favorites" ON favorite_products;
CREATE POLICY "Users can delete own favorites"
  ON favorite_products FOR DELETE
  TO authenticated
  USING (user_id = auth.uid());

-- Recipes policies
DROP POLICY IF EXISTS "Users can view own recipes" ON recipes;
CREATE POLICY "Users can view own recipes"
  ON recipes FOR SELECT
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL);

DROP POLICY IF EXISTS "Users can insert own recipes" ON recipes;
CREATE POLICY "Users can insert own recipes"
  ON recipes FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can update own recipes" ON recipes;
CREATE POLICY "Users can update own recipes"
  ON recipes FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL)
  WITH CHECK (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can delete own recipes" ON recipes;
CREATE POLICY "Users can delete own recipes"
  ON recipes FOR DELETE
  TO authenticated
  USING (user_id = auth.uid() OR user_id IS NULL);

-- Recipe ingredients policies
DROP POLICY IF EXISTS "Users can view recipe ingredients" ON recipe_ingredients;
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

DROP POLICY IF EXISTS "Users can insert recipe ingredients" ON recipe_ingredients;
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

DROP POLICY IF EXISTS "Users can update recipe ingredients" ON recipe_ingredients;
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

DROP POLICY IF EXISTS "Users can delete recipe ingredients" ON recipe_ingredients;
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
DROP POLICY IF EXISTS "Users can view own consumption log" ON consumption_log;
CREATE POLICY "Users can view own consumption log"
  ON consumption_log FOR SELECT
  TO authenticated
  USING (user_id = auth.uid());

DROP POLICY IF EXISTS "Users can insert own consumption log" ON consumption_log;
CREATE POLICY "Users can insert own consumption log"
  ON consumption_log FOR INSERT
  TO authenticated
  WITH CHECK (user_id = auth.uid());

-- ========================================
-- INDEXES - Performans İyileştirme
-- ========================================

CREATE INDEX IF NOT EXISTS idx_products_barcode ON products(barcode);
CREATE INDEX IF NOT EXISTS idx_products_stock ON products(stock);
CREATE INDEX IF NOT EXISTS idx_products_user_id ON products(user_id);
CREATE INDEX IF NOT EXISTS idx_sales_created_at ON sales(created_at);
CREATE INDEX IF NOT EXISTS idx_sales_user_id ON sales(user_id);
CREATE INDEX IF NOT EXISTS idx_sales_is_cancelled ON sales(is_cancelled);
CREATE INDEX IF NOT EXISTS idx_sale_items_sale_id ON sale_items(sale_id);
CREATE INDEX IF NOT EXISTS idx_sale_items_product_id ON sale_items(product_id);
CREATE INDEX IF NOT EXISTS idx_customers_phone ON customers(phone);
CREATE INDEX IF NOT EXISTS idx_customers_user_id ON customers(user_id);
CREATE INDEX IF NOT EXISTS idx_credit_ledger_customer_id ON credit_ledger(customer_id);
CREATE INDEX IF NOT EXISTS idx_ai_alerts_is_read ON ai_alerts(is_read);
CREATE INDEX IF NOT EXISTS idx_ai_alerts_user_id ON ai_alerts(user_id);
CREATE INDEX IF NOT EXISTS idx_expenses_user_id ON expenses(user_id);
CREATE INDEX IF NOT EXISTS idx_expenses_date ON expenses(date);
CREATE INDEX IF NOT EXISTS idx_suppliers_user_id ON suppliers(user_id);
CREATE INDEX IF NOT EXISTS idx_product_suppliers_product_id ON product_suppliers(product_id);
CREATE INDEX IF NOT EXISTS idx_product_suppliers_supplier_id ON product_suppliers(supplier_id);
CREATE INDEX IF NOT EXISTS idx_favorite_products_user_id ON favorite_products(user_id);
CREATE INDEX IF NOT EXISTS idx_recipes_product_id ON recipes(product_id);
CREATE INDEX IF NOT EXISTS idx_recipes_user_id ON recipes(user_id);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_recipe_id ON recipe_ingredients(recipe_id);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_ingredient_id ON recipe_ingredients(ingredient_product_id);
CREATE INDEX IF NOT EXISTS idx_consumption_log_sale_id ON consumption_log(sale_id);
CREATE INDEX IF NOT EXISTS idx_consumption_log_user_id ON consumption_log(user_id);
CREATE INDEX IF NOT EXISTS idx_consumption_log_created_at ON consumption_log(created_at);

-- ========================================
-- TABLE COMMENTS - Açıklamalar
-- ========================================

COMMENT ON TABLE recipes IS 'Ürün reçeteleri - Her bitmiş ürün için ham madde listesi';
COMMENT ON TABLE recipe_ingredients IS 'Reçete malzemeleri - Reçetelerde kullanılan ham maddeler';
COMMENT ON TABLE consumption_log IS 'Sarf kayıtları - Satışlarda kullanılan ham madde miktarları';
COMMENT ON COLUMN products.is_raw_material IS 'Ham madde mi yoksa bitmiş ürün mü?';
COMMENT ON COLUMN products.unit IS 'Ölçü birimi: adet, kg, gr, lt, ml';
