
import React, { useState } from 'react';
import { Matelas, Density } from '../types';
import { DENSITIES } from '../constants';

interface Props {
  onAdd: (m: Matelas) => void;
}

const MatelasModule: React.FC<Props> = ({ onAdd }) => {
  const [length, setLength] = useState(190);
  const [width, setWidth] = useState(140);
  const [density, setDensity] = useState<Density>(Density.D33);
  const [quality, setQuality] = useState<'Ressort' | 'Mousse'>('Mousse');
  const [color, setColor] = useState<'White' | 'Beige' | 'Gray'>('White');

  const handleAdd = () => {
    onAdd({
      type: 'matelas',
      id: crypto.randomUUID(),
      length,
      width,
      density,
      quality,
      color
    });
  };

  return (
    <div className="bg-white p-6 rounded-xl shadow-lg border-2 border-slate-100 mb-6">
      <h2 className="text-2xl font-black text-slate-800 mb-6 border-b pb-2 uppercase tracking-tight">
        Module Matelas Standard
      </h2>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-6 mb-6">
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase">Largeur (cm)</label>
          <input 
            type="number" 
            value={width} 
            onChange={e => setWidth(Number(e.target.value))}
            className="w-full text-2xl font-bold p-3 bg-slate-50 border-2 border-slate-200 rounded-lg text-center"
          />
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase">Longueur (cm)</label>
          <input 
            type="number" 
            value={length} 
            onChange={e => setLength(Number(e.target.value))}
            className="w-full text-2xl font-bold p-3 bg-slate-50 border-2 border-slate-200 rounded-lg text-center"
          />
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase">Type</label>
          <select 
            value={quality}
            onChange={e => setQuality(e.target.value as any)}
            className="w-full p-4 border-2 border-slate-200 rounded-lg font-bold"
          >
            <option value="Mousse">Mousse (Foam)</option>
            <option value="Ressort">Ressort (Spring)</option>
          </select>
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase">Densité</label>
          <select 
            value={density}
            onChange={e => setDensity(e.target.value as Density)}
            className="w-full p-4 border-2 border-slate-200 rounded-lg font-bold"
          >
            {DENSITIES.map(d => <option key={d} value={d}>{d}</option>)}
          </select>
        </div>
        <div className="space-y-2">
          <label className="block text-sm font-bold text-slate-500 uppercase">Tissu</label>
          <select 
            value={color}
            onChange={e => setColor(e.target.value as any)}
            className="w-full p-4 border-2 border-slate-200 rounded-lg font-bold"
          >
            <option value="White">Blanc (White)</option>
            <option value="Beige">Beige</option>
            <option value="Gray">Gris</option>
          </select>
        </div>
      </div>

      <button 
        onClick={handleAdd}
        className="w-full bg-slate-800 text-white py-4 rounded-xl font-bold uppercase hover:bg-slate-900 transition-all shadow-lg"
      >
        Ajouter le Matelas
      </button>
    </div>
  );
};

export default MatelasModule;
