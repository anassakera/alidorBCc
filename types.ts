
export enum Density {
  D33 = 'D33',
  D30 = 'D30',
  D20 = 'D20',
  PH7 = 'PH7',
  HR35 = 'HR35'
}

export enum AddOn {
  ABS = 'ABS',
  Ouate = 'Ouate',
  Piquage = 'Piquage',
  Plastique = 'Plastique'
}

export interface SedariPiece {
  id: string;
  length: number;
  qty: number;
}

export interface SedariGroup {
  type: 'sedari_group';
  id: string;
  width: number;
  thickness: number;
  density: Density;
  options: AddOn[];
  pieces: SedariPiece[];
}

export interface GabaritCorner {
  type: 'gabarit_corner';
  id: string;
  shapeType: 'L-shape' | 'Pentagon-cut';
  sides: {
    a: number;
    b: number;
    c: number;
    d: number;
    e?: number;
    f?: number;
  };
  thickness: number;
  density: Density;
}

export interface Matelas {
  type: 'matelas';
  id: string;
  length: number;
  width: number;
  density: Density;
  quality: 'Ressort' | 'Mousse';
  color: 'White' | 'Beige' | 'Gray';
}

export type OrderItem = SedariGroup | GabaritCorner | Matelas;

export interface Order {
  id: string;
  clientName: string;
  date: string;
  isUrgent: boolean;
  notes: string;
  items: OrderItem[];
}
