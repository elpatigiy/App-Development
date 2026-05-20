"use client";

import React, { useEffect, useState } from 'react';
import { useAdminStore } from '@/lib/store';
import { Card } from '@/components/ui/Card';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Truck, MapPin, Navigation, Timer, Fuel, Ruler, Save } from 'lucide-react';

export default function LogisticsPage() {
  const { logisticsSettings, updateLogisticsSettings, fetchData, isLoading } = useAdminStore();
  const [fuelPrice, setFuelPrice] = useState(logisticsSettings.fuelPrice);
  const [baseRate, setBaseRate] = useState(logisticsSettings.baseRatePerKm);

  useEffect(() => {
    fetchData();
  }, [fetchData]);

  useEffect(() => {
    setFuelPrice(logisticsSettings.fuelPrice);
    setBaseRate(logisticsSettings.baseRatePerKm);
  }, [logisticsSettings]);

  const handleSaveSettings = () => {
    updateLogisticsSettings({
      fuelPrice: Number(fuelPrice),
      baseRatePerKm: Number(baseRate)
    });
  };

  const columns = [
    { header: 'ID', accessor: 'id' },
    { header: 'Order', accessor: 'order' },
    { 
      header: 'Route', 
      accessor: (s: any) => (
        <div className="flex items-center gap-2">
          <span className="text-foreground/40">{s.origin}</span>
          <Navigation className="h-3 w-3 text-primary" />
          <span>{s.destination}</span>
        </div>
      ) 
    },
    { header: 'Driver', accessor: 'driver' },
    { header: 'Status', accessor: (s: any) => <StatusBadge status={s.status} /> },
    { 
      header: 'Cost', 
      accessor: (s: any) => (
        <span className="font-bold text-primary">₦{(s.distance * logisticsSettings.baseRatePerKm * (logisticsSettings.fuelPrice / 200)).toLocaleString()}</span>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Logistics Fleet</h1>
          <p className="text-foreground/40 mt-1">Manage transport rates, fuel prices and monitor shipments.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <Card title="Global Rate Controls" className="lg:col-span-1">
          <div className="space-y-6">
            <div className="space-y-2">
              <label className="text-[10px] uppercase font-bold text-foreground/40 tracking-widest flex items-center gap-2">
                <Fuel className="h-3 w-3" />
                Current Fuel Price (₦/L)
              </label>
              <input 
                type="number" 
                value={fuelPrice}
                onChange={(e) => setFuelPrice(Number(e.target.value))}
                className="w-full bg-forest-light border-none rounded-xl py-3 px-4 text-sm focus:ring-1 focus:ring-primary/20"
              />
            </div>
            <div className="space-y-2">
              <label className="text-[10px] uppercase font-bold text-foreground/40 tracking-widest flex items-center gap-2">
                <Ruler className="h-3 w-3" />
                Base Rate (₦/KM)
              </label>
              <input 
                type="number" 
                value={baseRate}
                onChange={(e) => setBaseRate(Number(e.target.value))}
                className="w-full bg-forest-light border-none rounded-xl py-3 px-4 text-sm focus:ring-1 focus:ring-primary/20"
              />
            </div>
            <button 
              onClick={handleSaveSettings}
              className="w-full bg-primary text-forest py-3 rounded-xl font-bold flex items-center justify-center gap-2 hover:bg-primary/90 transition-colors"
            >
              <Save className="h-4 w-4" />
              Update Rates
            </button>
            <p className="text-[10px] text-foreground/40 italic">
              Note: Transport cost = Distance × Base Rate × (Fuel Price / Base Fuel)
            </p>
          </div>
        </Card>

        <Card className="lg:col-span-2 h-full flex items-center justify-center border-none overflow-hidden p-0 relative group">
           <div className="absolute inset-0 bg-forest-highest/50 flex items-center justify-center">
              <div className="text-center space-y-4">
                 <div className="relative">
                   <div className="absolute inset-0 bg-primary/20 animate-ping rounded-full" />
                   <div className="relative bg-primary p-4 rounded-full">
                     <Navigation className="h-8 w-8 text-forest animate-pulse" />
                   </div>
                 </div>
                 <div>
                   <p className="font-display font-bold text-xl">Uber-style Dispatch System</p>
                   <p className="text-sm text-foreground/40 max-w-xs mx-auto mt-2">
                     Automatically notifying nearest drivers based on current transport needs.
                   </p>
                 </div>
              </div>
           </div>
           <div className="grid grid-cols-12 grid-rows-12 w-full h-full opacity-10 pointer-events-none">
             {Array.from({ length: 144 }).map((_, i) => (
               <div key={i} className="border-[0.5px] border-primary/30" />
             ))}
           </div>
        </Card>
      </div>
    </div>
  );
}

