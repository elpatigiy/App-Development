import { create } from 'zustand';
import { persist } from 'zustand/middleware';

// --- Types ---

export type UserRole = 'FARMER' | 'BUYER' | 'DRIVER' | 'OPERATOR' | 'ADMIN';

export interface User {
  id: string;
  name: string;
  email: string;
  role: UserRole;
  status: 'ACTIVE' | 'PENDING' | 'SUSPENDED';
  joinedAt: string;
}

export interface Listing {
  id: string;
  title: string;
  category: string;
  price: number;
  offeredPrice?: number;
  quantity: number;
  unit: string;
  seller: string;
  status: 'PENDING' | 'NEGOTIATING' | 'APPROVED' | 'REJECTED';
  isApproved: boolean;
  timeoutAt?: string;
  createdAt: string;
}

export interface BuyerRequest {
  id: string;
  buyerId: string;
  commodityName: string;
  quantity: number;
  offeredPrice: number;
  status: 'PENDING' | 'COMPLETED';
  createdAt: string;
}

export interface LogisticsSetting {
  fuelPrice: number;
  baseRatePerKm: number;
}

export interface AdminState {
  users: User[];
  listings: Listing[];
  buyerRequests: BuyerRequest[];
  logisticsSettings: LogisticsSetting;
  isLoading: boolean;
  
  // Actions
  fetchData: () => Promise<void>;
  updateListingStatus: (id: string, status: Listing['status'], isApproved?: boolean) => Promise<void>;
  updateLogisticsSettings: (settings: LogisticsSetting) => Promise<void>;
}

import { insforge } from './insforge';

export const useAdminStore = create<AdminState>((set, get) => ({
  users: [],
  listings: [],
  buyerRequests: [],
  logisticsSettings: { fuelPrice: 200, baseRatePerKm: 50 },
  isLoading: false,

  fetchData: async () => {
    set({ isLoading: true });
    try {
      const [listingsRes, requestsRes, settingsRes, usersRes] = await Promise.all([
        insforge.db.from('listings').select('*'),
        insforge.db.from('buyer_requests').select('*'),
        insforge.db.from('settings').select('*'),
        insforge.db.from('profiles').select('*')
      ]);

      const settings = (settingsRes.data || []).reduce((acc: any, s: any) => {
        if (s.key === 'fuel_price') acc.fuelPrice = parseFloat(s.value);
        if (s.key === 'base_rate_per_km') acc.baseRatePerKm = parseFloat(s.value);
        return acc;
      }, { fuelPrice: 200, baseRatePerKm: 50 });

      set({
        listings: (listingsRes.data || []).map((l: any) => ({
          id: l.id,
          title: l.commodity,
          category: l.category || 'Grains',
          price: parseFloat(l.price),
          offeredPrice: l.offered_price ? parseFloat(l.offered_price) : undefined,
          quantity: parseFloat(l.quantity),
          unit: l.unit || 'MT',
          seller: l.farmer_id,
          status: l.admin_negotiation_status || 'PENDING',
          isApproved: l.is_approved || false,
          timeoutAt: l.timeout_at,
          createdAt: l.created_at
        })),
        buyerRequests: (requestsRes.data || []).map((r: any) => ({
          id: r.id,
          buyerId: r.buyer_id,
          commodityName: r.commodity_name,
          quantity: parseFloat(r.quantity),
          offeredPrice: parseFloat(r.offered_price),
          status: r.status,
          createdAt: r.created_at
        })),
        logisticsSettings: settings,
        users: (usersRes.data || []).map((u: any) => ({
          id: u.id,
          name: u.full_name || 'Anonymous',
          email: u.email || '',
          role: u.role as UserRole,
          status: 'ACTIVE',
          joinedAt: u.joined_date || u.updated_at
        })),
        isLoading: false
      });
    } catch (error) {
      console.error('Failed to fetch admin data:', error);
      set({ isLoading: false });
    }
  },

  updateListingStatus: async (id, status, isApproved = false) => {
    try {
      await insforge.db.from('listings').update({
        admin_negotiation_status: status,
        is_approved: isApproved
      }).eq('id', id);
      
      set((state) => ({
        listings: state.listings.map(l => l.id === id ? { ...l, status, isApproved } : l)
      }));
    } catch (error) {
      console.error('Failed to update listing:', error);
    }
  },

  updateLogisticsSettings: async (settings) => {
    try {
      await Promise.all([
        insforge.db.from('settings').upsert({ key: 'fuel_price', value: settings.fuelPrice.toString() }),
        insforge.db.from('settings').upsert({ key: 'base_rate_per_km', value: settings.baseRatePerKm.toString() })
      ]);
      set({ logisticsSettings: settings });
    } catch (error) {
      console.error('Failed to update settings:', error);
    }
  }
}));

