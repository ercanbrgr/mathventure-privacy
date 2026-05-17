// Reports.tsx'E EKLENECBölüm - Günlük Sarf Raporu

import { useState } from 'react';

// Component içine eklenecek state:
const [consumptionDate, setConsumptionDate] = useState(new Date().toISOString().split('T')[0]);
const [consumptionData, setConsumptionData] = useState<any[]>([]);

// Fonksiyon ekleyin:
const fetchConsumptionReport = async () => {
  const startDate = `${consumptionDate}T00:00:00`;
  const endDate = `${consumptionDate}T23:59:59`;

  const { data } = await supabase
    .from('consumption_log')
    .select(`
      *,
      product:products!consumption_log_product_id_fkey(name),
      ingredient:products!consumption_log_ingredient_product_id_fkey(name, unit, stock, cost_price)
    `)
    .gte('created_at', startDate)
    .lte('created_at', endDate)
    .order('created_at', { ascending: false });

  if (data) {
    // Malzeme bazında gruplama
    const grouped = data.reduce((acc: any, item: any) => {
      const key = item.ingredient_product_id;
      if (!acc[key]) {
        acc[key] = {
          ingredient_name: item.ingredient?.name,
          unit: item.unit,
          total_used: 0,
          cost_price: item.ingredient?.cost_price || 0,
          current_stock: item.ingredient?.stock || 0,
          items: [],
        };
      }
      acc[key].total_used += item.quantity_used;
      acc[key].items.push(item);
      return acc;
    }, {});

    setConsumptionData(Object.values(grouped));
  }
};

// useEffect'e ekleyin:
useEffect(() => {
  if (user) {
    // ... mevcut fetchler
    fetchConsumptionReport();
  }
}, [user, consumptionDate]);

// JSX'e eklenecek tab:
<div className="flex gap-2 mb-6 overflow-x-auto">
  {/* ... mevcut tab butonları */}
  <button
    onClick={() => setActiveTab('consumption')}
    className={`px-4 py-2 rounded-lg font-semibold whitespace-nowrap ${
      activeTab === 'consumption'
        ? 'bg-blue-600 text-white'
        : 'bg-gray-200 text-gray-700'
    }`}
  >
    📦 Günlük Sarf
  </button>
</div>

// Tab içeriği ekleyin:
{activeTab === 'consumption' && (
  <div className="bg-white rounded-xl shadow-lg p-6">
    <div className="flex justify-between items-center mb-6">
      <h3 className="text-xl font-bold text-gray-800">Günlük Ham Madde Sarfiyatı</h3>
      <input
        type="date"
        value={consumptionDate}
        onChange={(e) => setConsumptionDate(e.target.value)}
        className="p-2 border-2 border-gray-200 rounded-lg"
      />
    </div>

    {consumptionData.length === 0 ? (
      <div className="text-center py-8 text-gray-500">
        <p className="font-semibold">Bu tarihte sarf kaydı bulunamadı</p>
        <p className="text-sm mt-2">Reçeteli satış yaptığınızda buraya otomatik gelecek</p>
      </div>
    ) : (
      <div className="overflow-x-auto">
        <table className="w-full">
          <thead className="bg-gray-50">
            <tr>
              <th className="px-4 py-3 text-left text-sm font-bold text-gray-700">Ham Madde</th>
              <th className="px-4 py-3 text-right text-sm font-bold text-gray-700">Toplam Kullanım</th>
              <th className="px-4 py-3 text-right text-sm font-bold text-gray-700">Maliyet</th>
              <th className="px-4 py-3 text-right text-sm font-bold text-gray-700">Kalan Stok</th>
              <th className="px-4 py-3 text-right text-sm font-bold text-gray-700">Fire %</th>
            </tr>
          </thead>
          <tbody>
            {consumptionData.map((item: any, index: number) => {
              const totalCost = item.total_used * item.cost_price;
              const firePercent = item.current_stock > 0 
                ? ((item.total_used / (item.current_stock + item.total_used)) * 100).toFixed(1)
                : '0';
              
              return (
                <tr key={index} className="border-b hover:bg-gray-50">
                  <td className="px-4 py-3 font-semibold text-gray-800">
                    {item.ingredient_name}
                  </td>
                  <td className="px-4 py-3 text-right text-gray-700">
                    {item.total_used.toFixed(3)} {item.unit}
                  </td>
                  <td className="px-4 py-3 text-right font-semibold text-red-600">
                    ₺{totalCost.toFixed(2)}
                  </td>
                  <td className="px-4 py-3 text-right">
                    <span className={`font-semibold ${item.current_stock < 50 ? 'text-red-600' : 'text-green-600'}`}>
                      {item.current_stock.toFixed(0)} {item.unit}
                    </span>
                  </td>
                  <td className="px-4 py-3 text-right">
                    <span className={`font-bold ${parseFloat(firePercent) > 20 ? 'text-red-600' : 'text-green-600'}`}>
                      {firePercent}%
                    </span>
                  </td>
                </tr>
              );
            })}
          </tbody>
          <tfoot className="bg-gray-50 font-bold">
            <tr>
              <td className="px-4 py-3 text-gray-800">TOPLAM</td>
              <td className="px-4 py-3 text-right text-gray-700">-</td>
              <td className="px-4 py-3 text-right text-red-600">
                ₺{consumptionData.reduce((sum: number, item: any) => 
                  sum + (item.total_used * item.cost_price), 0
                ).toFixed(2)}
              </td>
              <td className="px-4 py-3"></td>
              <td className="px-4 py-3"></td>
            </tr>
          </tfoot>
        </table>
      </div>
    )}
  </div>
)}
