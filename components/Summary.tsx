
import React from 'react';
import { Order, OrderItem } from '../types';
import { ICONS } from '../constants';

interface Props {
  order: Order;
  onRemoveItem: (id: string) => void;
  onFinalize: () => void;
}

const Summary: React.FC<Props> = ({ order, onRemoveItem, onFinalize }) => {
  const renderItem = (item: OrderItem, index: number) => {
    switch (item.type) {
      case 'sedari_group':
        return (
          <div key={item.id} className="bg-white border-2 border-slate-200 p-4 rounded-xl mb-4 shadow-sm relative group print-shadow-none">
            <button onClick={() => onRemoveItem(item.id)} className="no-print absolute top-4 right-4 text-slate-300 hover:text-red-500 opacity-0 group-hover:opacity-100 transition-opacity"><ICONS.Trash /></button>
            <div className="flex items-center gap-3 mb-2">
              <span className="bg-blue-600 text-white text-[10px] font-black px-2 py-0.5 rounded uppercase">Sedari #{index + 1}</span>
              <span className="font-black text-slate-800">Largur {item.width} x Epaisseur {item.thickness} • {item.density}</span>
            </div>
            <div className="flex flex-wrap gap-2">
              {item.pieces.map(p => (
                <div key={p.id} className="bg-slate-50 border border-slate-200 px-3 py-1 rounded-md print:bg-white">
                   <span className="font-bold">{p.length} cm</span> <span className="text-slate-400 text-xs">x{p.qty}</span>
                </div>
              ))}
            </div>
            {item.options.length > 0 && (
              <div className="mt-2 flex gap-1">
                {item.options.map(opt => <span key={opt} className="text-[10px] bg-slate-100 text-slate-500 px-2 rounded font-bold uppercase">{opt}</span>)}
              </div>
            )}
          </div>
        );
      case 'gabarit_corner':
        return (
          <div key={item.id} className="bg-white border-2 border-slate-200 p-4 rounded-xl mb-4 shadow-sm relative group print-shadow-none">
            <button onClick={() => onRemoveItem(item.id)} className="no-print absolute top-4 right-4 text-slate-300 hover:text-red-500 opacity-0 group-hover:opacity-100 transition-opacity"><ICONS.Trash /></button>
            <div className="flex items-center gap-3">
               <span className="bg-purple-600 text-white text-[10px] font-black px-2 py-0.5 rounded uppercase">Gabarit #{index + 1}</span>
               <span className="font-black text-slate-800">{item.shapeType} ({item.density}) - H:{item.thickness}</span>
            </div>
            <div className="mt-2 text-xs font-bold text-slate-500">
               Côtés: {Object.entries(item.sides).filter(([_,v]) => v > 0).map(([k,v]) => `${k.toUpperCase()}:${v}`).join(', ')}
            </div>
          </div>
        );
      case 'matelas':
        return (
          <div key={item.id} className="bg-white border-2 border-slate-200 p-4 rounded-xl mb-4 shadow-sm relative group print-shadow-none">
            <button onClick={() => onRemoveItem(item.id)} className="no-print absolute top-4 right-4 text-slate-300 hover:text-red-500 opacity-0 group-hover:opacity-100 transition-opacity"><ICONS.Trash /></button>
            <div className="flex items-center gap-3">
               <span className="bg-green-600 text-white text-[10px] font-black px-2 py-0.5 rounded uppercase">Matelas #{index + 1}</span>
               <span className="font-black text-slate-800">{item.width}x{item.length} • {item.quality} • {item.density} • {item.color}</span>
            </div>
          </div>
        );
      default:
        return null;
    }
  };

  return (
    <div className="print-container bg-slate-50 p-6 rounded-2xl border-4 border-slate-200 sticky top-4 max-h-[calc(100vh-2rem)] flex flex-col overflow-hidden print:border-none print:bg-white print:p-0 print:static print:max-h-none">
      
      {/* Print-Only Header */}
      <div className="print-only mb-8">
        <div className="flex justify-between items-start border-b-2 border-slate-900 pb-4">
           <div>
              <h1 className="text-3xl font-black text-slate-900 uppercase">Usine de Mousse & Literie</h1>
              <p className="text-sm font-bold text-slate-500">Zone Industrielle, Maroc</p>
           </div>
           <div className="text-right">
              <h2 className="text-xl font-black text-slate-900">BON DE COMMANDE</h2>
              <p className="text-lg font-bold text-blue-600">#{order.id}</p>
           </div>
        </div>
      </div>

      {/* Standard Header (for screen) */}
      <div className="flex justify-between items-center mb-6 no-print">
        <h2 className="text-2xl font-black text-slate-900 tracking-tight">VOTRE COMMANDE</h2>
        {order.isUrgent && <span className="bg-red-500 text-white px-3 py-1 rounded-full text-xs font-black animate-pulse">URGENT</span>}
      </div>

      <div className="mb-6 grid grid-cols-2 gap-4 border-b border-slate-200 pb-4">
        <div>
          <p className="text-[10px] font-black text-slate-400 uppercase">Client</p>
          <p className="text-lg font-black text-slate-900 leading-tight uppercase">{order.clientName || 'CLIENT SANS NOM'}</p>
        </div>
        <div className="text-right">
          <p className="text-[10px] font-black text-slate-400 uppercase">Date de Commande</p>
          <p className="text-lg font-bold text-slate-900 leading-tight">{order.date}</p>
        </div>
      </div>

      <div className="flex-1 overflow-y-auto no-scrollbar mb-6 print:overflow-visible">
        {order.items.length === 0 ? (
          <div className="h-48 flex items-center justify-center border-2 border-dashed border-slate-300 rounded-2xl no-print">
            <p className="text-slate-400 font-bold uppercase tracking-widest text-sm">Aucun article ajouté</p>
          </div>
        ) : (
          order.items.map((item, idx) => renderItem(item, idx))
        )}
      </div>

      {order.items.length > 0 && (
        <div className="space-y-4 pt-4 border-t-2 border-slate-200">
           {order.notes && (
             <div className="bg-yellow-50 p-3 rounded-lg border border-yellow-200 text-xs font-medium text-yellow-800 italic print:bg-white print:border-slate-300">
               <strong>Remarques Production:</strong> {order.notes}
             </div>
           )}

           {/* Print Signature Section */}
           <div className="print-only grid grid-cols-2 gap-12 pt-12 pb-8">
              <div className="border-t border-slate-400 pt-2">
                <p className="text-xs font-bold text-slate-500 uppercase">Signature Client</p>
              </div>
              <div className="border-t border-slate-400 pt-2">
                <p className="text-xs font-bold text-slate-500 uppercase text-right">Cachet Usine</p>
              </div>
           </div>

           <button 
             onClick={onFinalize}
             className="no-print w-full bg-blue-600 text-white py-5 rounded-xl font-black text-xl shadow-xl hover:bg-blue-700 active:scale-95 transition-all flex items-center justify-center gap-3"
           >
             <ICONS.Check /> IMPRIMER LE BON (PDF)
           </button>
        </div>
      )}
    </div>
  );
};

export default Summary;
