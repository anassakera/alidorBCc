
import React, { useState, useCallback, useEffect } from 'react';
import SedariModule from './components/SedariModule';
import GabaritModule from './components/GabaritModule';
import MatelasModule from './components/MatelasModule';
import Summary from './components/Summary';
import { Order, OrderItem } from './types';
import { GoogleGenAI } from "@google/genai";

const App: React.FC = () => {
  const [order, setOrder] = useState<Order>({
    id: `CMD-${new Date().getFullYear()}-${Math.floor(Math.random() * 10000)}`,
    clientName: '',
    date: new Date().toISOString().split('T')[0],
    isUrgent: false,
    notes: '',
    items: []
  });

  const [activeTab, setActiveTab] = useState<'sedari' | 'gabarit' | 'matelas'>('sedari');

  const addItem = (item: OrderItem) => {
    setOrder(prev => ({ ...prev, items: [...prev.items, item] }));
  };

  const removeItem = (id: string) => {
    setOrder(prev => ({ ...prev, items: prev.items.filter(item => item.id !== id) }));
  };

  const handlePrint = () => {
    if (order.items.length === 0) {
      alert("La commande est vide.");
      return;
    }
    // Trigger the native print dialog
    window.print();
  };

  // AI Helper: Smart Notes (Example of Gemini Integration)
  const [aiAnalyzing, setAiAnalyzing] = useState(false);
  const analyzeWithAI = async () => {
    if (!order.notes) return;
    setAiAnalyzing(true);
    try {
      const ai = new GoogleGenAI({ apiKey: process.env.API_KEY });
      const response = await ai.models.generateContent({
        model: 'gemini-3-flash-preview',
        contents: `Analyses ces notes de production pour une usine de mousse marocaine: "${order.notes}".
                  Si tu vois des incohérences ou des instructions spéciales importantes (urgent, couleur, densité), résume-les en 3 points courts.`,
      });
      if (response.text) {
        alert("Analyse IA des Notes:\n" + response.text);
      }
    } catch (e) {
      console.error(e);
    } finally {
      setAiAnalyzing(false);
    }
  };

  return (
    <div className="min-h-screen flex flex-col lg:flex-row p-4 gap-6">
      {/* Main Input Area - HIDDEN DURING PRINTING via CSS */}
      <div className="no-print flex-1 max-w-4xl mx-auto w-full space-y-6">
        {/* Client Header Card */}
        <div className="bg-white p-6 rounded-2xl shadow-sm border border-slate-100 grid grid-cols-1 md:grid-cols-3 gap-6">
          <div className="space-y-2">
            <label className="block text-xs font-black text-slate-400 uppercase tracking-widest">Nom du Client</label>
            <input 
              type="text" 
              placeholder="e.g. Rachid Belghazi"
              value={order.clientName}
              onChange={e => setOrder({ ...order, clientName: e.target.value })}
              className="w-full text-xl font-bold p-3 border-2 border-slate-100 rounded-xl bg-slate-50 focus:bg-white transition-all"
            />
          </div>
          <div className="space-y-2">
            <label className="block text-xs font-black text-slate-400 uppercase tracking-widest">Notes Globales</label>
            <div className="relative">
              <input 
                type="text" 
                placeholder="e.g. Tissu Blanc Injah"
                value={order.notes}
                onChange={e => setOrder({ ...order, notes: e.target.value })}
                className="w-full text-xl font-bold p-3 border-2 border-slate-100 rounded-xl bg-slate-50 focus:bg-white transition-all pr-12"
              />
              <button 
                onClick={analyzeWithAI}
                className="absolute right-2 top-2 bottom-2 bg-blue-50 text-blue-600 px-3 rounded-lg hover:bg-blue-100 transition-colors"
                title="AI Analyze"
              >
                {aiAnalyzing ? '...' : '✨'}
              </button>
            </div>
          </div>
          <div className="flex items-end gap-4">
             <div className="flex-1 space-y-2">
                <label className="block text-xs font-black text-slate-400 uppercase tracking-widest">Date</label>
                <input 
                  type="date" 
                  value={order.date}
                  onChange={e => setOrder({ ...order, date: e.target.value })}
                  className="w-full text-lg font-bold p-3 border-2 border-slate-100 rounded-xl bg-slate-50"
                />
             </div>
             <button 
                onClick={() => setOrder({ ...order, isUrgent: !order.isUrgent })}
                className={`h-[56px] px-4 rounded-xl font-black transition-all ${order.isUrgent ? 'bg-red-500 text-white shadow-lg ring-4 ring-red-100' : 'bg-slate-100 text-slate-400'}`}
             >
                URGENT
             </button>
          </div>
        </div>

        {/* Tab Switching */}
        <div className="flex gap-2 p-1 bg-slate-200 rounded-2xl">
          {(['sedari', 'gabarit', 'matelas'] as const).map(tab => (
            <button
              key={tab}
              onClick={() => setActiveTab(tab)}
              className={`flex-1 py-4 rounded-xl font-black uppercase tracking-tight transition-all ${activeTab === tab ? 'bg-white text-blue-600 shadow-md' : 'text-slate-500 hover:bg-slate-300/50'}`}
            >
              {tab === 'sedari' ? 'Salon Sedari' : tab === 'gabarit' ? 'Gabarit Corner' : 'Matelas'}
            </button>
          ))}
        </div>

        {/* Active Module */}
        <div className="transition-all">
          {activeTab === 'sedari' && <SedariModule onAdd={addItem} />}
          {activeTab === 'gabarit' && <GabaritModule onAdd={addItem} />}
          {activeTab === 'matelas' && <MatelasModule onAdd={addItem} />}
        </div>
      </div>

      {/* Summary Sidebar - This becomes the FULL PRINT PAGE via CSS */}
      <div className="w-full lg:w-96 xl:w-[450px] print:w-full">
        <Summary 
          order={order} 
          onRemoveItem={removeItem} 
          onFinalize={handlePrint} 
        />
      </div>
    </div>
  );
};

export default App;
