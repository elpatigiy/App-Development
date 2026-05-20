"use client";

import React, { useEffect, useState } from 'react';
import { useAdminStore, Listing } from '@/lib/store';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Card } from '@/components/ui/Card';
import { Search, CheckCircle, XCircle, Eye, Tag, MessageSquare, Clock } from 'lucide-react';

export default function ListingsPage() {
  const { listings, fetchData, updateListingStatus, isLoading } = useAdminStore();
  const [searchQuery, setSearchQuery] = useState('');

  useEffect(() => {
    fetchData();
  }, [fetchData]);

  const underNegotiation = listings.filter(l => !l.isApproved && l.status !== 'REJECTED');
  const onGround = listings.filter(l => l.isApproved);

  const columns = [
    { 
      header: 'Commodity', 
      accessor: (l: Listing) => (
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-forest-highest flex items-center justify-center border border-primary/10">
            <Tag className="text-primary h-5 w-5" />
          </div>
          <div className="flex flex-col">
            <span className="font-semibold">{l.title}</span>
            <span className="text-[10px] text-foreground/40 uppercase tracking-widest">{l.category}</span>
          </div>
        </div>
      )
    },
    { header: 'Seller', accessor: 'seller' },
    { 
      header: 'Price / Qty', 
      accessor: (l: Listing) => (
        <div className="flex flex-col">
          <span className="font-bold text-primary">₦{l.price.toLocaleString()}</span>
          {l.offeredPrice && (
            <span className="text-[10px] text-secondary font-bold italic">Offer: ₦{l.offeredPrice.toLocaleString()}</span>
          )}
          <span className="text-[10px] text-foreground/40">{l.quantity} {l.unit} available</span>
        </div>
      )
    },
    { 
      header: 'Timeout', 
      accessor: (l: Listing) => {
        if (!l.timeoutAt) return '-';
        const timeout = new Date(l.timeoutAt);
        const isTimedOut = timeout < new Date();
        return (
          <div className={`flex items-center gap-1 text-[10px] ${isTimedOut ? 'text-error font-bold' : 'text-foreground/40'}`}>
            <Clock className="h-3 w-3" />
            {isTimedOut ? 'EXPIRED' : timeout.toLocaleDateString()}
          </div>
        );
      }
    },
    { header: 'Status', accessor: (l: Listing) => <StatusBadge status={l.status} /> },
    { 
      header: 'Actions', 
      accessor: (l: Listing) => (
        <div className="flex items-center gap-2">
          {!l.isApproved && (
            <>
              <button 
                onClick={(e) => { e.stopPropagation(); updateListingStatus(l.id, 'NEGOTIATING'); }}
                className="p-2 hover:bg-secondary/10 text-foreground/20 hover:text-secondary rounded-lg transition-colors"
                title="Start Negotiation"
              >
                <MessageSquare className="h-4 w-4" />
              </button>
              <button 
                onClick={(e) => { e.stopPropagation(); updateListingStatus(l.id, 'APPROVED', true); }}
                className="p-2 hover:bg-primary/10 text-foreground/20 hover:text-primary rounded-lg transition-colors"
                title="Approve (Move to On Ground)"
              >
                <CheckCircle className="h-4 w-4" />
              </button>
            </>
          )}
          <button className="p-2 hover:bg-error/10 text-foreground/20 hover:text-error rounded-lg transition-colors">
            <XCircle className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Listing Management</h1>
          <p className="text-foreground/40 mt-1">Review, negotiate and approve commodity listings.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 gap-8">
        <section className="space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="text-xl font-bold flex items-center gap-2 text-secondary">
              <MessageSquare className="h-5 w-5" />
              Goods Under Negotiation
            </h2>
            <span className="text-xs bg-secondary/10 text-secondary px-3 py-1 rounded-full font-bold">
              {underNegotiation.length} PENDING
            </span>
          </div>
          <Card className="p-0 border-none bg-transparent">
            <DataTable columns={columns} data={underNegotiation} />
          </Card>
        </section>

        <section className="space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="text-xl font-bold flex items-center gap-2 text-primary">
              <CheckCircle className="h-5 w-5" />
              Goods On Ground (Approved)
            </h2>
            <span className="text-xs bg-primary/10 text-primary px-3 py-1 rounded-full font-bold">
              {onGround.length} ACTIVE
            </span>
          </div>
          <Card className="p-0 border-none bg-transparent">
            <DataTable columns={columns} data={onGround} />
          </Card>
        </section>
      </div>
    </div>
  );
}

