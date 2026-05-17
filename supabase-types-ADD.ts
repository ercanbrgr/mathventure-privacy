// supabase.ts'e EKLENECEK TYPE TANIMLARI
// Mevcut dosyanın SONUNA ekleyin

export interface Recipe {
  id: string;
  product_id: string;
  name: string;
  portion_count: number;
  notes: string | null;
  user_id: string;
  created_at: string;
  updated_at: string;
}

export interface RecipeIngredient {
  id: string;
  recipe_id: string;
  ingredient_product_id: string;
  quantity: number;
  unit: string;
  created_at: string;
}

export interface ConsumptionLog {
  id: string;
  sale_id: string | null;
  product_id: string;
  ingredient_product_id: string;
  quantity_used: number;
  unit: string;
  user_id: string;
  created_at: string;
}
