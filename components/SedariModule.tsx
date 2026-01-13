
import React, { useState } from 'react';
import { SedariPiece, Density, AddOn, SedariGroup } from '../types';
import { DENSITIES, ADD_ONS, ICONS } from '../constants';

interface Props {
  onAdd: (group: SedariGroup) => void;
}

const SedariModule: React.FC<Props> = ({ onAdd }) => {
  const [width, setWidth] = useState<number>(70);
  const [thickness, setThickness] = useState<number>(30);
  const [density, setDensity] = useState<Density>(Density.D33);
  const [options, setOptions] = useState<AddOn[]>([]);
  const [currentPieces, setCurrentPieces] = useState<SedariPiece[]>([]);
  
  const [pendingLength, setPendingLength] = useState<string>('');
  const [pendingQty, setPendingQty] = useState<string>('1');

  const addPiece = () => {
    const len = parseFloat(pendingLength);
    const qty = parseInt(pendingQty);
    if (isNaN(len) || len <= 0) return;
    
    setCurrentPieces([...currentPieces, { 
      id: crypto.randomUUID(), 
      length: len, 
      qty: isNaN(qty) ? 1 : qty 
    }]);
    setPendingLength('');
  };

  const toggleOption = (opt: AddOn) => {
    setOptions(prev => prev.includes(opt) ? prev.filter(o => o !== opt) : [...prev, opt]);
  };

  const handleFinalize = () => {
    if (currentPieces.length === 0) return;
    onAdd({
      type: 'sedari_group',
      id: crypto.randomUUID(),
      width,
      thickness,
      density,
      options,
      pieces: currentPieces
    });
    // Reset local piece list only
    setCurrentPieces([]);
  };

  const removePiece = (id: string) => {
    setCurrentPieces(prev => prev.filter(p => p.id !== id));
  };

  return (
    <div className="bg-white p-6 rounded-xl shadow-lg border-2 border-slate-100 mb-6">
      <h2 className="text-2xl font-black text-slate-800 mb-6 border-b pb-2 uppercase tracking-tight">
        Module Sedari (Salon Marocain)
      </h2>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
        {/* Shared Specs */}
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase tracking-widest">Largeur (cm)</label>
          <input 
            type="number" 
            value={width} 
            onChange={e => setWidth(Number(e.target.value))}
            className="w-full text-3xl font-bold p-3 bg-slate-50 border-2 border-slate-200 rounded-lg text-blue-600 text-center"
          />
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase tracking-widest">Hauteur (cm)</label>
          <input 
            type="number" 
            value={thickness} 
            onChange={e => setThickness(Number(e.target.value))}
            className="w-full text-3xl font-bold p-3 bg-slate-50 border-2 border-slate-200 rounded-lg text-blue-600 text-center"
          />
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase tracking-widest">Densité (D)</label>
          <select 
            value={density} 
            onChange={e => setDensity(e.target.value as Density)}
            className="w-full text-xl font-bold p-3 bg-slate-50 border-2 border-slate-200 rounded-lg appearance-none text-center"
          >
            {DENSITIES.map(d => <option key={d} value={d}>{d}</option>)}
          </select>
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase tracking-widest">Options (Add-ons)</label>
          <div className="flex flex-wrap gap-2">
            {ADD_ONS.map(opt => (
              <button
                key={opt}
                onClick={() => toggleOption(opt)}
                className={`px-3 py-2 rounded-md text-xs font-bold transition-all ${options.includes(opt) ? 'bg-blue-600 text-white ring-2 ring-blue-300' : 'bg-slate-100 text-slate-600 border border-slate-300'}`}
              >
                {opt}
              </button>
            ))}
          </div>
        </div>
      </div>

      <div className="bg-blue-50 p-4 rounded-xl border border-blue-100">
        <div className="flex items-end gap-4 mb-4">
          <div className="flex-1 space-y-2">
            <label className="block text-sm font-bold text-blue-800 uppercase">Longueur de pièce (L)</label>
            <input 
              type="number" 
              inputMode="numeric"
              value={pendingLength}
              placeholder="e.g. 166"
              onChange={e => setPendingLength(e.target.value)}
              onKeyDown={e => e.key === 'Enter' && addPiece()}
              className="w-full text-4xl font-black p-4 bg-white border-2 border-blue-300 rounded-xl focus:ring-4 focus:ring-blue-100 outline-none"
            />
          </div>
          <div className="w-24 space-y-2">
            <label className="block text-sm font-bold text-blue-800 uppercase text-center">Qté</label>
            <input 
              type="number" 
              value={pendingQty}
              onChange={e => setPendingQty(e.target.value)}
              className="w-full text-4xl font-black p-4 bg-white border-2 border-blue-300 rounded-xl text-center focus:ring-4 focus:ring-blue-100 outline-none"
            />
          </div>
          <button 
            onClick={addPiece}
            className="bg-blue-600 text-white h-[76px] px-8 rounded-xl font-black text-xl hover:bg-blue-700 active:scale-95 transition-all shadow-lg flex items-center gap-2"
          >
            <ICONS.Plus /> AJOUTER
          </button>
        </div>

        {currentPieces.length > 0 && (
          <div className="mt-4 border-t border-blue-200 pt-4">
            <div className="flex flex-wrap gap-3">
              {currentPieces.map(p => (
                <div key={p.id} className="bg-white px-4 py-2 rounded-lg border-2 border-blue-200 flex items-center gap-3 shadow-sm group">
                  <span className="text-xl font-black text-blue-900">{p.length} cm</span>
                  <span className="text-sm font-bold bg-blue-100 text-blue-700 px-2 rounded">x{p.qty}</span>
                  <button 
                    onClick={() => removePiece(p.id)}
                    className="text-slate-300 hover:text-red-500 transition-colors"
                  >
                    <ICONS.Trash />
                  </button>
                </div>
              ))}
            </div>
            
            <button 
              onClick={handleFinalize}
              className="w-full mt-6 bg-slate-800 text-white py-4 rounded-xl font-bold uppercase tracking-widest hover:bg-slate-900 transition-all flex justify-center items-center gap-2"
            >
              <ICONS.Check /> Confirmer le groupe Sedari
            </button>
          </div>
        )}
      </div>
    </div>
  );
};

export default SedariModule;
