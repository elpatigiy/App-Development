"use client";

import React, { useEffect } from 'react';
import { useAdminStore, BuyerRequest } from '@/lib/store';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Card } from '@/components/ui/Card';
import { ShoppingBag, Search, CheckCircle, Clock } from 'lucide-react';

export default function BuyerRequestsPage() {
  const { buyerRequests, fetchData, isLoading } = useAdminStore();

  useEffect(() => {
    fetchData();
  }, [fetchData]);

  const columns = [
    { 
      header: 'Commodity', 
      accessor: (r: BuyerRequest) => (
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-forest-highest flex items-center justify-center border border-primary/10">
            <ShoppingBag className="text-primary h-5 w-5" />
          </div>
          <div className="flex flex-col">
            <span className="font-semibold">{r.commodityName}</span>
            <span className="text-[10px] text-foreground/40">ID: {r.id.slice(0, 8)}</span>
          </div>
        </div>
      )
    },
    { header: 'Buyer', accessor: 'buyerId' },
    { 
      header: 'Request Details', 
      accessor: (r: BuyerRequest) => (
        <div className="flex flex-col">
          <span className="font-bold text-primary">₦{r.offeredPrice.toLocaleString()}</span>
          <span className="text-[10px] text-foreground/40">{r.quantity} requested</span>
        </div>
      )
    },
    { 
      header: 'Date', 
      accessor: (r: BuyerRequest) => (
        <div className="flex items-center gap-1 text-[10px] text-foreground/40">
          <Clock className="h-3 w-3" />
          {new Date(r.createdAt).toLocaleDateString()}
        </div>
      )
    },
    { header: 'Status', accessor: (r: BuyerRequest) => <StatusBadge status={r.status} /> },
    { 
      header: 'Actions', 
      accessor: (r: BuyerRequest) => (
        <div className="flex items-center gap-2">
          <button className="p-2 hover:bg-primary/10 text-foreground/20 hover:text-primary rounded-lg transition-colors">
            <CheckCircle className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Buyer Requests</h1>
          <p className="text-foreground/40 mt-1">Manage offers for commodities not yet available on the market.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 gap-6">
        <Card title="Incoming Requests">
          <DataTable columns={columns} data={buyerRequests} />
        </Card>
      </div>
    </div>
  );
}
