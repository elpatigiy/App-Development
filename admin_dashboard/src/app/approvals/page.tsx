"use client";

import React from 'react';
import { Card } from '@/components/ui/Card';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { ClipboardCheck, Truck, UserCheck, ShieldPlus, Check, X } from 'lucide-react';

const MOCK_APPROVALS = [
  { id: 'A1', type: 'Logistic Booking', source: 'Kano-Lagos Route', requester: 'FastTrack Logistics', date: '2024-05-09' },
  { id: 'A2', type: 'User Verification', source: 'Profile Upgrade', requester: 'Ibrahim Farmer', date: '2024-05-08' },
];

export default function ApprovalsPage() {
  const columns = [
    { 
      header: 'Request Type', 
      accessor: (a: any) => (
        <div className="flex items-center gap-3">
          <div className="w-8 h-8 rounded-lg bg-forest-highest flex items-center justify-center">
            {a.type.includes('Logistic') ? <Truck className="h-4 w-4 text-primary" /> : <UserCheck className="h-4 w-4 text-secondary" />}
          </div>
          <span className="font-semibold">{a.type}</span>
        </div>
      ) 
    },
    { header: 'Requester', accessor: 'requester' },
    { header: 'Source', accessor: 'source' },
    { header: 'Date', accessor: 'date' },
    { 
      header: 'Actions', 
      accessor: (a: any) => (
        <div className="flex items-center gap-2">
          <button className="p-2 hover:bg-secondary/10 text-secondary rounded-lg">
            <Check className="h-4 w-4" />
          </button>
          <button className="p-2 hover:bg-error/10 text-error rounded-lg">
            <X className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center gap-4">
        <div className="w-12 h-12 bg-primary rounded-2xl flex items-center justify-center shadow-lg shadow-primary/20">
          <ClipboardCheck className="text-forest h-7 w-7" />
        </div>
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Global Approvals</h1>
          <p className="text-foreground/40 mt-1">Centralized review queue for logistics, listings, and verification requests.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 gap-6">
        <Card>
          <DataTable columns={columns} data={MOCK_APPROVALS} />
        </Card>
      </div>
      
      <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
         <Card className="text-center p-8 space-y-2">
            <h4 className="text-4xl font-display font-bold text-primary">14</h4>
            <p className="text-xs uppercase tracking-widest text-foreground/40">Pending Logistics</p>
         </Card>
         <Card className="text-center p-8 space-y-2">
            <h4 className="text-4xl font-display font-bold text-secondary">08</h4>
            <p className="text-xs uppercase tracking-widest text-foreground/40">New User KYC</p>
         </Card>
         <Card className="text-center p-8 space-y-2">
            <h4 className="text-4xl font-display font-bold">03</h4>
            <p className="text-xs uppercase tracking-widest text-foreground/40">Dispute Review</p>
         </Card>
      </div>
    </div>
  );
}
