"use client";

import React from 'react';
import { useAdminStore, Negotiation } from '@/lib/store';
import { Card } from '@/components/ui/Card';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Handshake, Lock, RefreshCw, Eye } from 'lucide-react';

export default function NegotiationsPage() {
  const { negotiations } = useAdminStore();

  const columns = [
    { 
      header: 'Listing', 
      accessor: (n: Negotiation) => (
        <div className="flex items-center gap-3">
          <Handshake className="text-primary h-5 w-5" />
          <span className="font-semibold">{n.listingId}</span>
        </div>
      ) 
    },
    { header: 'Buyer', accessor: 'buyer' },
    { header: 'Seller', accessor: 'seller' },
    { 
      header: 'Offered Price', 
      accessor: (n: Negotiation) => (
        <span className="font-bold text-primary">₦{n.offeredPrice.toLocaleString()}</span>
      )
    },
    { header: 'Status', accessor: (n: Negotiation) => <StatusBadge status={n.status} /> },
    { 
      header: 'Actions', 
      accessor: (n: Negotiation) => (
        <div className="flex items-center gap-2">
          {n.status === 'ACCEPTED' && (
             <button className="p-2 hover:bg-primary/10 text-primary rounded-lg" title="Lock Price">
               <Lock className="h-4 w-4" />
             </button>
          )}
          <button className="p-2 hover:bg-forest-highest text-foreground/20 rounded-lg">
            <Eye className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Negotiation Windows</h1>
          <p className="text-foreground/40 mt-1">Monitor buyer-seller price locks and active negotiation windows.</p>
        </div>
        <button className="flex items-center gap-2 bg-forest-light px-4 py-2 rounded-xl text-xs font-bold border border-primary/20 hover:bg-forest-highest transition-colors">
          <RefreshCw className="h-4 w-4" />
          Sync All Windows
        </button>
      </div>

      <div className="grid grid-cols-1 gap-6">
        <Card title="Active Negotiations">
          <DataTable columns={columns} data={negotiations} />
        </Card>
      </div>
    </div>
  );
}
