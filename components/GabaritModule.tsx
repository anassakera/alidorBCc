
import React, { useState, useMemo } from 'react';
import { GabaritCorner, Density } from '../types';
import { DENSITIES, ICONS } from '../constants';

interface Props {
  onAdd: (corner: GabaritCorner) => void;
}

const GabaritModule: React.FC<Props> = ({ onAdd }) => {
  const [shape, setShape] = useState<'L-shape' | 'Pentagon-cut'>('L-shape');
  const [thickness, setThickness] = useState(30);
  const [density, setDensity] = useState<Density>(Density.D33);
  const [sides, setSides] = useState<Record<string, number>>({
    a: 70, b: 70, c: 35, d: 35, e: 35, f: 35
  });

  const updateSide = (k: string, v: number) => {
    setSides(prev => ({ ...prev, [k]: v }));
  };

  const handleAdd = () => {
    onAdd({
      type: 'gabarit_corner',
      id: crypto.randomUUID(),
      shapeType: shape,
      sides: sides as any,
      thickness,
      density
    });
  };

  // Simplified SVG preview logic
  const renderPreview = () => {
    if (shape === 'L-shape') {
      const a = sides.a;
      const b = sides.b;
      const c = sides.c;
      const d = sides.d;
      const e = sides.e;
      const f = sides.f;

      return (
        <svg viewBox="0 0 100 100" className="w-full h-full text-blue-600" fill="currentColor" stroke="currentColor" strokeWidth="0.5">
          <path d={`M 10 10 L 90 10 L 90 50 L 50 50 L 50 90 L 10 90 Z`} fillOpacity="0.1" />
          <text x="50" y="8" fontSize="6" className="font-bold fill-slate-500">A ({a})</text>
          <text x="92" y="30" fontSize="6" className="font-bold fill-slate-500">B ({b})</text>
          <text x="70" y="48" fontSize="6" className="font-bold fill-slate-500">C ({c})</text>
          <text x="52" y="70" fontSize="6" className="font-bold fill-slate-500">D ({d})</text>
        </svg>
      );
    }
    return (
      <svg viewBox="0 0 100 100" className="w-full h-full text-blue-600" fill="currentColor" stroke="currentColor" strokeWidth="0.5">
        <path d={`M 20 20 L 80 20 L 80 60 L 50 80 L 20 80 Z`} fillOpacity="0.1" />
        <text x="50" y="15" fontSize="6" className="font-bold fill-slate-500">Top</text>
      </svg>
    );
  };

  return (
    <div className="bg-white p-6 rounded-xl shadow-lg border-2 border-slate-100 mb-6">
      <h2 className="text-2xl font-black text-slate-800 mb-6 border-b pb-2 uppercase tracking-tight flex items-center gap-2">
        Module Gabarit (Coins & Angles)
      </h2>

      <div className="flex flex-col lg:flex-row gap-8">
        <div className="flex-1 space-y-6">
          <div className="grid grid-cols-2 gap-4">
             <div>
                <label className="block text-xs font-bold text-slate-500 uppercase mb-1">Forme</label>
                <select 
                  value={shape}
                  onChange={e => setShape(e.target.value as any)}
                  className="w-full p-3 border-2 border-slate-200 rounded-lg font-bold"
                >
                  <option value="L-shape">Forme L</option>
                  <option value="Pentagon-cut">Pentagone / Biseauté</option>
                </select>
             </div>
             <div>
                <label className="block text-xs font-bold text-slate-500 uppercase mb-1">Densité</label>
                <select 
                  value={density}
                  onChange={e => setDensity(e.target.value as Density)}
                  className="w-full p-3 border-2 border-slate-200 rounded-lg font-bold"
                >
                  {DENSITIES.map(d => <option key={d} value={d}>{d}</option>)}
                </select>
             </div>
          </div>

          <div className="grid grid-cols-2 sm:grid-cols-3 gap-4">
            {['a', 'b', 'c', 'd', 'e'].map((side) => (
              <div key={side} className="space-y-1">
                <label className="block text-xs font-bold text-slate-500 uppercase">Côté {side.toUpperCase()} (cm)</label>
                <input 
                  type="number"
                  value={sides[side]}
                  onChange={e => updateSide(side, Number(e.target.value))}
                  className="w-full p-3 bg-slate-50 border-2 border-slate-200 rounded-lg text-lg font-black text-center"
                />
              </div>
            ))}
            <div className="space-y-1">
                <label className="block text-xs font-bold text-slate-500 uppercase">Hauteur (cm)</label>
                <input 
                  type="number"
                  value={thickness}
                  onChange={e => setThickness(Number(e.target.value))}
                  className="w-full p-3 bg-slate-50 border-2 border-slate-200 rounded-lg text-lg font-black text-center"
                />
            </div>
          </div>

          <button 
            onClick={handleAdd}
            className="w-full bg-blue-600 text-white py-4 rounded-xl font-bold uppercase hover:bg-blue-700 transition-all shadow-lg"
          >
            Enregistrer le Gabarit
          </button>
        </div>

        <div className="w-full lg:w-72 aspect-square bg-slate-100 rounded-2xl border-4 border-slate-200 flex flex-col items-center justify-center p-4">
          <p className="text-[10px] font-bold text-slate-400 uppercase mb-4">Aperçu Schématique</p>
          <div className="w-48 h-48">
            {renderPreview()}
          </div>
        </div>
      </div>
    </div>
  );
};

export default GabaritModule;
