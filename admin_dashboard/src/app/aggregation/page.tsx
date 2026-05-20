"use client";

import React from 'react';
import { Card } from '@/components/ui/Card';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Warehouse, MapPin, Thermometer, ShieldCheck } from 'lucide-react';

const MOCK_CENTERS = [
  { id: 'C1', name: 'Kano North Hub', manager: 'Alice Okafor', capacity: '85%', qualityScore: '98%', status: 'ACTIVE' },
  { id: 'C2', name: 'Kaduna Central', manager: 'Bello Sani', capacity: '40%', qualityScore: '95%', status: 'ACTIVE' },
  { id: 'C3', name: 'Oyo South Hub', manager: 'Funke Ade', capacity: '10%', qualityScore: 'N/A', status: 'PENDING' },
];

export default function AggregationPage() {
  const columns = [
    { 
      header: 'Hub Name', 
      accessor: (c: any) => (
        <div className="flex items-center gap-3">
          <Warehouse className="h-5 w-5 text-primary" />
          <span className="font-semibold">{c.name}</span>
        </div>
      ) 
    },
    { header: 'Manager', accessor: 'manager' },
    { 
      header: 'Capacity', 
      accessor: (c: any) => (
        <div className="w-32 h-2 bg-forest-highest rounded-full overflow-hidden">
          <div 
            className="h-full bg-primary" 
            style={{ width: c.capacity }}
          />
        </div>
      ) 
    },
    { header: 'Quality', accessor: 'qualityScore' },
    { header: 'Status', accessor: (c: any) => <StatusBadge status={c.status} /> },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Aggregation Centers</h1>
          <p className="text-foreground/40 mt-1">Manage physical storage hubs, inventory quality, and inflow/outflow.</p>
        </div>
        <button className="bg-primary text-forest px-6 py-2.5 rounded-full font-bold text-sm hover:bg-primary-dark transition-colors">
          Register New Center
        </button>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <Card title="Live Hub Metrics" className="lg:col-span-2">
           <DataTable columns={columns} data={MOCK_CENTERS} />
        </Card>

        <div className="space-y-6">
           <Card title="Storage Environment">
              <div className="space-y-4">
                 <div className="flex items-center gap-4 p-4 rounded-2xl bg-forest-highest/50">
                    <Thermometer className="text-primary h-6 w-6" />
                    <div>
                      <p className="text-[10px] uppercase font-bold text-foreground/40">Avg. Temperature</p>
                      <p className="text-lg font-bold">24.5°C</p>
                    </div>
                 </div>
                 <div className="flex items-center gap-4 p-4 rounded-2xl bg-forest-highest/50">
                    <ShieldCheck className="text-secondary h-6 w-6" />
                    <div>
                      <p className="text-[10px] uppercase font-bold text-foreground/40">Quality Compliance</p>
                      <p className="text-lg font-bold">96% Pass Rate</p>
                    </div>
                 </div>
              </div>
           </Card>

           <Card title="Hub Locations">
              <div className="h-48 bg-forest-highest rounded-2xl border border-primary/10 flex items-center justify-center">
                 <MapPin className="text-primary h-8 w-8 animate-bounce" />
                 <span className="text-xs font-bold ml-2">Map View Active</span>
              </div>
           </Card>
        </div>
      </div>
    </div>
  );
}
