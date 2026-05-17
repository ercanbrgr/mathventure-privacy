import { useState, useEffect } from 'react';
import { supabase } from '../lib/supabase';
import { ChefHat, Plus, Edit2, Trash2, Save, X, AlertCircle } from 'lucide-react';
import { useAuth } from '../contexts/AuthContext';
import { useToast } from '../contexts/ToastContext';

interface Product {
  id: string;
  name: string;
  unit: string;
  is_raw_material: boolean;
}

interface Recipe {
  id: string;
  product_id: string;
  name: string;
  portion_count: number;
  notes: string;
  product?: Product;
}

interface RecipeIngredient {
  id: string;
  recipe_id: string;
  ingredient_product_id: string;
  quantity: number;
  unit: string;
  ingredient?: Product;
}

export default function RecipeManager() {
  const [products, setProducts] = useState<Product[]>([]);
  const [rawMaterials, setRawMaterials] = useState<Product[]>([]);
  const [recipes, setRecipes] = useState<Recipe[]>([]);
  const [selectedRecipe, setSelectedRecipe] = useState<Recipe | null>(null);
  const [ingredients, setIngredients] = useState<RecipeIngredient[]>([]);
  const [showModal, setShowModal] = useState(false);
  const { user } = useAuth();
  const { showToast } = useToast();

  const [formData, setFormData] = useState({
    product_id: '',
    name: '',
    portion_count: 1,
    notes: '',
  });

  const [ingredientForm, setIngredientForm] = useState({
    ingredient_product_id: '',
    quantity: '',
    unit: 'gr',
  });

  useEffect(() => {
    if (user) {
      fetchProducts();
      fetchRecipes();
    }
  }, [user]);

  const fetchProducts = async () => {
    const { data } = await supabase
      .from('products')
      .select('*')
      .order('name');
    
    if (data) {
      // Ana ürünler için tüm ürünleri göster
      setProducts(data);
      // Malzeme için de tüm ürünleri göster (menü yapısı için)
      setRawMaterials(data);
    }
  };

  const fetchRecipes = async () => {
    const { data } = await supabase
      .from('recipes')
      .select(`
        *,
        product:products(id, name, unit)
      `)
      .order('name');
    
    if (data) setRecipes(data);
  };

  const fetchIngredients = async (recipeId: string) => {
    const { data } = await supabase
      .from('recipe_ingredients')
      .select(`
        *,
        ingredient:products!recipe_ingredients_ingredient_product_id_fkey(id, name, unit)
      `)
      .eq('recipe_id', recipeId);
    
    if (data) setIngredients(data);
  };

  const openModal = (recipe?: Recipe) => {
    if (recipe) {
      setSelectedRecipe(recipe);
      setFormData({
        product_id: recipe.product_id,
        name: recipe.name,
        portion_count: recipe.portion_count,
        notes: recipe.notes || '',
      });
      fetchIngredients(recipe.id);
    } else {
      setSelectedRecipe(null);
      setFormData({
        product_id: '',
        name: '',
        portion_count: 1,
        notes: '',
      });
      setIngredients([]);
    }
    setShowModal(true);
  };

  const closeModal = () => {
    setShowModal(false);
    setSelectedRecipe(null);
    setIngredients([]);
  };

  const handleSaveRecipe = async () => {
    if (!formData.product_id || !formData.name) {
      showToast('Ürün ve reçete adı zorunludur!', 'error');
      return;
    }

    const recipeData = {
      ...formData,
      user_id: user?.id,
      updated_at: new Date().toISOString(),
    };

    try {
      if (selectedRecipe) {
        await supabase
          .from('recipes')
          .update(recipeData)
          .eq('id', selectedRecipe.id);
        showToast('Reçete güncellendi!', 'success');
      } else {
        const { data } = await supabase
          .from('recipes')
          .insert(recipeData)
          .select()
          .single();
        
        if (data) {
          setSelectedRecipe(data);
          showToast('Reçete oluşturuldu! Şimdi malzeme ekleyin.', 'success');
        }
      }
      fetchRecipes();
    } catch (error) {
      console.error('Reçete kayıt hatası:', error);
      showToast('Reçete kaydedilemedi!', 'error');
    }
  };

  const handleAddIngredient = async () => {
    if (!selectedRecipe) {
      showToast('Önce reçeteyi kaydedin!', 'error');
      return;
    }

    if (!ingredientForm.ingredient_product_id || !ingredientForm.quantity) {
      showToast('Malzeme ve miktar zorunludur!', 'error');
      return;
    }

    try {
      await supabase.from('recipe_ingredients').insert({
        recipe_id: selectedRecipe.id,
        ...ingredientForm,
        quantity: parseFloat(ingredientForm.quantity),
      });

      showToast('Malzeme eklendi!', 'success');
      setIngredientForm({
        ingredient_product_id: '',
        quantity: '',
        unit: 'gr',
      });
      fetchIngredients(selectedRecipe.id);
    } catch (error) {
      console.error('Malzeme ekleme hatası:', error);
      showToast('Malzeme eklenemedi!', 'error');
    }
  };

  const deleteIngredient = async (id: string) => {
    if (confirm('Bu malzemeyi silmek istediğinizden emin misiniz?')) {
      await supabase.from('recipe_ingredients').delete().eq('id', id);
      showToast('Malzeme silindi!', 'success');
      fetchIngredients(selectedRecipe!.id);
    }
  };

  const deleteRecipe = async (id: string) => {
    if (confirm('Bu reçeteyi silmek istediğinizden emin misiniz?')) {
      await supabase.from('recipes').delete().eq('id', id);
      showToast('Reçete silindi!', 'success');
      fetchRecipes();
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h2 className="text-2xl font-bold text-gray-800 flex items-center gap-2">
            <ChefHat className="w-8 h-8 text-orange-600" />
            Reçete Yönetimi
          </h2>
          <p className="text-gray-600 mt-1">Ürün reçetelerini tanımlayın ve yönetin</p>
        </div>
        <button
          onClick={() => openModal()}
          className="px-6 py-3 bg-gradient-to-r from-orange-500 to-orange-600 text-white rounded-xl font-semibold hover:from-orange-600 hover:to-orange-700 flex items-center gap-2"
        >
          <Plus className="w-5 h-5" />
          Yeni Reçete
        </button>
      </div>

      {products.length === 0 && (
        <div className="bg-yellow-50 border-2 border-yellow-400 rounded-xl p-4 flex items-start gap-3">
          <AlertCircle className="w-6 h-6 text-yellow-600 flex-shrink-0 mt-0.5" />
          <div>
            <h3 className="font-bold text-yellow-800">Ürün Tanımlayın</h3>
            <p className="text-yellow-700 text-sm mt-1">
              Reçete oluşturmadan önce Stok Yönetimi'nden ürünleri ekleyin.
            </p>
          </div>
        </div>
      )}

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        {recipes.map((recipe) => (
          <div key={recipe.id} className="bg-white rounded-xl shadow-lg border-2 border-gray-100 p-4">
            <div className="flex justify-between items-start mb-3">
              <div>
                <h3 className="font-bold text-gray-800 text-lg">{recipe.name}</h3>
                <p className="text-sm text-gray-600">{recipe.product?.name}</p>
                <p className="text-xs text-gray-500 mt-1">{recipe.portion_count} porsiyon</p>
              </div>
              <ChefHat className="w-6 h-6 text-orange-500" />
            </div>
            {recipe.notes && (
              <p className="text-sm text-gray-600 mb-3 italic">{recipe.notes}</p>
            )}
            <div className="flex gap-2">
              <button
                onClick={() => openModal(recipe)}
                className="flex-1 py-2 bg-blue-500 text-white rounded-lg font-semibold hover:bg-blue-600 flex items-center justify-center gap-1"
              >
                <Edit2 className="w-4 h-4" />
                Düzenle
              </button>
              <button
                onClick={() => deleteRecipe(recipe.id)}
                className="px-3 py-2 bg-red-500 text-white rounded-lg font-semibold hover:bg-red-600"
              >
                <Trash2 className="w-4 h-4" />
              </button>
            </div>
          </div>
        ))}
      </div>

      {showModal && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center p-4 z-50">
          <div className="bg-white rounded-2xl p-6 max-w-4xl w-full max-h-[90vh] overflow-y-auto">
            <div className="flex justify-between items-center mb-6">
              <h3 className="text-2xl font-bold text-gray-800 flex items-center gap-2">
                <ChefHat className="w-7 h-7 text-orange-600" />
                {selectedRecipe ? 'Reçete Düzenle' : 'Yeni Reçete'}
              </h3>
              <button onClick={closeModal} className="text-gray-500 hover:text-gray-700">
                <X className="w-6 h-6" />
              </button>
            </div>

            <div className="space-y-6">
              <div className="bg-orange-50 border-2 border-orange-200 rounded-xl p-4">
                <h4 className="font-bold text-orange-800 mb-4">Reçete Bilgileri</h4>
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Bitmiş Ürün *
                    </label>
                    <select
                      value={formData.product_id}
                      onChange={(e) => setFormData({ ...formData, product_id: e.target.value })}
                      className="w-full p-3 border-2 border-gray-200 rounded-xl focus:border-orange-500 focus:outline-none"
                    >
                      <option value="">Ürün Seçin</option>
                      {products.map((p) => (
                        <option key={p.id} value={p.id}>{p.name}</option>
                      ))}
                    </select>
                  </div>

                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Reçete Adı *
                    </label>
                    <input
                      type="text"
                      value={formData.name}
                      onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                      className="w-full p-3 border-2 border-gray-200 rounded-xl focus:border-orange-500 focus:outline-none"
                      placeholder="Örn: Klasik Mini Burger"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Porsiyon Sayısı
                    </label>
                    <input
                      type="number"
                      min="1"
                      value={formData.portion_count}
                      onChange={(e) => setFormData({ ...formData, portion_count: parseInt(e.target.value) })}
                      className="w-full p-3 border-2 border-gray-200 rounded-xl focus:border-orange-500 focus:outline-none"
                    />
                  </div>

                  <div>
                    <label className="block text-sm font-semibold text-gray-700 mb-2">
                      Notlar
                    </label>
                    <input
                      type="text"
                      value={formData.notes}
                      onChange={(e) => setFormData({ ...formData, notes: e.target.value })}
                      className="w-full p-3 border-2 border-gray-200 rounded-xl focus:border-orange-500 focus:outline-none"
                      placeholder="İsteğe bağlı notlar..."
                    />
                  </div>
                </div>

                <button
                  onClick={handleSaveRecipe}
                  className="mt-4 w-full py-3 bg-gradient-to-r from-orange-500 to-orange-600 text-white rounded-xl font-semibold hover:from-orange-600 hover:to-orange-700 flex items-center justify-center gap-2"
                >
                  <Save className="w-5 h-5" />
                  Reçeteyi Kaydet
                </button>
              </div>

              {selectedRecipe && (
                <div className="bg-blue-50 border-2 border-blue-200 rounded-xl p-4">
                  <h4 className="font-bold text-blue-800 mb-4">Malzemeler</h4>
                  
                  <div className="grid grid-cols-1 md:grid-cols-3 gap-3 mb-4">
                    <select
                      value={ingredientForm.ingredient_product_id}
                      onChange={(e) => setIngredientForm({ ...ingredientForm, ingredient_product_id: e.target.value })}
                      className="p-3 border-2 border-gray-200 rounded-xl focus:border-blue-500 focus:outline-none"
                    >
                      <option value="">Malzeme Seçin</option>
                      {rawMaterials
                        .filter(rm => rm.id !== selectedRecipe?.product_id)
                        .map((rm) => (
                          <option key={rm.id} value={rm.id}>
                            {rm.name} {rm.is_raw_material ? '(Ham Madde)' : '(Ürün)'}
                          </option>
                        ))}
                    </select>

                    <input
                      type="number"
                      step="0.001"
                      placeholder="Miktar"
                      value={ingredientForm.quantity}
                      onChange={(e) => setIngredientForm({ ...ingredientForm, quantity: e.target.value })}
                      className="p-3 border-2 border-gray-200 rounded-xl focus:border-blue-500 focus:outline-none"
                    />

                    <select
                      value={ingredientForm.unit}
                      onChange={(e) => setIngredientForm({ ...ingredientForm, unit: e.target.value })}
                      className="p-3 border-2 border-gray-200 rounded-xl focus:border-blue-500 focus:outline-none"
                    >
                      <option value="gr">Gram (gr)</option>
                      <option value="kg">Kilogram (kg)</option>
                      <option value="ml">Mililitre (ml)</option>
                      <option value="lt">Litre (lt)</option>
                      <option value="adet">Adet</option>
                    </select>
                  </div>

                  <button
                    onClick={handleAddIngredient}
                    className="w-full py-3 bg-gradient-to-r from-blue-500 to-blue-600 text-white rounded-xl font-semibold hover:from-blue-600 hover:to-blue-700 flex items-center justify-center gap-2"
                  >
                    <Plus className="w-5 h-5" />
                    Malzeme Ekle
                  </button>

                  {ingredients.length > 0 && (
                    <div className="mt-4 space-y-2">
                      {ingredients.map((ing) => (
                        <div key={ing.id} className="bg-white p-3 rounded-lg flex justify-between items-center">
                          <div>
                            <p className="font-semibold text-gray-800">{ing.ingredient?.name}</p>
                            <p className="text-sm text-gray-600">{ing.quantity} {ing.unit}</p>
                          </div>
                          <button
                            onClick={() => deleteIngredient(ing.id)}
                            className="px-3 py-2 bg-red-500 text-white rounded-lg hover:bg-red-600"
                          >
                            <Trash2 className="w-4 h-4" />
                          </button>
                        </div>
                      ))}
                    </div>
                  )}
                </div>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
