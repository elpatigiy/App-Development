"use client";

import React from 'react';
import { useAdminStore, Order } from '@/lib/store';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Card } from '@/components/ui/Card';
import { Search, CreditCard, AlertTriangle, RefreshCcw } from 'lucide-react';

export default function OrdersPage() {
  const { orders } = useAdminStore();

  const columns = [
    { header: 'Order ID', accessor: 'id' },
    { header: 'Buyer', accessor: 'buyer' },
    { 
      header: 'Amount', 
      accessor: (o: Order) => (
        <span className="font-bold text-primary">₦{o.amount.toLocaleString()}</span>
      )
    },
    { header: 'Status', accessor: (o: Order) => <StatusBadge status={o.status} /> },
    { header: 'Date', accessor: 'createdAt' },
    { 
      header: 'Actions', 
      accessor: (o: Order) => (
        <div className="flex items-center gap-2">
          {o.status === 'DISPUTED' && (
             <button className="p-2 hover:bg-error/10 text-error rounded-lg transition-colors" title="Resolve Dispute">
               <AlertTriangle className="h-4 w-4" />
             </button>
          )}
          <button className="p-2 hover:bg-forest-highest text-foreground/20 hover:text-foreground rounded-lg transition-colors">
            <CreditCard className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Transactions & Orders</h1>
          <p className="text-foreground/40 mt-1">Monitor payments, negotiations, and resolve disputes.</p>
        </div>
        <button className="flex items-center gap-2 bg-forest-light px-5 py-2.5 rounded-full font-bold text-sm border border-primary/20 hover:bg-forest-highest transition-colors">
          <RefreshCcw className="h-4 w-4" />
          Sync Transactions
        </button>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <Card className="lg:col-span-2 p-0 border-none bg-transparent">
           <DataTable columns={columns} data={orders} />
        </Card>

        <Card title="Financial Summary">
           <div className="space-y-6">
              <div className="p-6 rounded-3xl bg-forest-highest border border-primary/10">
                <p className="text-[10px] uppercase font-bold text-primary tracking-widest">Total Commission</p>
                <p className="text-3xl font-display font-bold mt-1">₦1,245,000</p>
              </div>
              <div className="space-y-4">
                 <div className="flex justify-between items-center text-sm">
                    <span className="text-foreground/40">Gross Volume</span>
                    <span className="font-medium">₦42.5M</span>
                 </div>
                 <div className="flex justify-between items-center text-sm">
                    <span className="text-foreground/40">Active Disputes</span>
                    <span className="font-medium text-error">3</span>
                 </div>
                 <div className="flex justify-between items-center text-sm">
                    <span className="text-foreground/40">Payouts Pending</span>
                    <span className="font-medium">₦8.2M</span>
                 </div>
              </div>
              <button className="w-full bg-primary text-forest py-3 rounded-2xl font-bold hover:bg-primary-dark transition-colors">
                Generate Financial Audit
              </button>
           </div>
        </Card>
      </div>
    </div>
  );
}
