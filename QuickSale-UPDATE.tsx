// QuickSale.tsx İÇİN GÜNCELLEMELER
// Bu fonksiyonu ekleyin (handleSale fonksiyonundan ÖNCE)

const processRecipeConsumption = async (saleId: string, productId: string, quantity: number) => {
  try {
    // Ürünün reçetesini bul
    const { data: recipe } = await supabase
      .from('recipes')
      .select(`
        *,
        recipe_ingredients (
          ingredient_product_id,
          quantity,
          unit
        )
      `)
      .eq('product_id', productId)
      .eq('user_id', user?.id)
      .single();

    if (!recipe || !recipe.recipe_ingredients) {
      console.log('Bu ürün için reçete tanımlı değil:', productId);
      return;
    }

    // Her malzeme için sarf kaydı oluştur ve stoğu düş
    for (const ingredient of recipe.recipe_ingredients) {
      const totalQuantity = ingredient.quantity * quantity;

      // Sarf kaydı oluştur
      await supabase.from('consumption_log').insert({
        sale_id: saleId,
        product_id: productId,
        ingredient_product_id: ingredient.ingredient_product_id,
        quantity_used: totalQuantity,
        unit: ingredient.unit,
        user_id: user?.id,
      });

      // Ham madde stoğunu düş
      const { data: rawMaterial } = await supabase
        .from('products')
        .select('stock')
        .eq('id', ingredient.ingredient_product_id)
        .single();

      if (rawMaterial) {
        await supabase
          .from('products')
          .update({ stock: rawMaterial.stock - totalQuantity })
          .eq('id', ingredient.ingredient_product_id);
      }
    }

    console.log('Reçete işlendi, stoklar güncellendi');
  } catch (error) {
    console.error('Reçete işleme hatası:', error);
  }
};

// ======================================
// handleSale fonksiyonunu GÜNCELLEYIN:
// ======================================

const handleSale = async () => {
  if (cart.length === 0) {
    showToast('Sepetiniz boş!', 'error');
    return;
  }

  const totalAmount = cart.reduce((sum, item) => sum + item.price * item.quantity, 0);

  try {
    // Satış kaydı oluştur
    const { data: sale, error: saleError } = await supabase
      .from('sales')
      .insert({
        total_amount: totalAmount,
        payment_method: paymentMethod,
        customer_id: paymentMethod === 'credit' ? customerId : null,
        notes,
        user_id: user?.id,
      })
      .select()
      .single();

    if (saleError) throw saleError;

    // Satış kalemleri ve stok güncellemeleri
    for (const item of cart) {
      // Sale item ekle
      await supabase.from('sale_items').insert({
        sale_id: sale.id,
        product_id: item.id,
        quantity: item.quantity,
        unit_price: item.price,
        subtotal: item.price * item.quantity,
      });

      // Bitmiş ürün stoğunu düş
      await supabase
        .from('products')
        .update({ stock: item.stock - item.quantity })
        .eq('id', item.id);

      // 🔥 YENİ: Reçete varsa ham maddeleri düş
      await processRecipeConsumption(sale.id, item.id, item.quantity);
    }

    // Veresiye ise müşteri borcunu güncelle
    if (paymentMethod === 'credit' && customerId) {
      await supabase.from('credit_ledger').insert({
        customer_id: customerId,
        type: 'debt',
        amount: totalAmount,
        description: 'Satış',
        sale_id: sale.id,
      });

      const { data: customer } = await supabase
        .from('customers')
        .select('total_debt')
        .eq('id', customerId)
        .single();

      if (customer) {
        await supabase
          .from('customers')
          .update({ total_debt: customer.total_debt + totalAmount })
          .eq('id', customerId);
      }
    }

    showToast('Satış tamamlandı!', 'success');
    setCart([]);
    setPaymentMethod('cash');
    setCustomerId('');
    setNotes('');
    fetchProducts();
  } catch (error) {
    console.error('Satış hatası:', error);
    showToast('Satış tamamlanamadı!', 'error');
  }
};
