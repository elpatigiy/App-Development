"use client";

import React from 'react';
import { useAdminStore, MediaItem } from '@/lib/store';
import { Card } from '@/components/ui/Card';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { FileText, Image as ImageIcon, CheckCircle, ShieldAlert, MoreVertical } from 'lucide-react';

export default function MediaPage() {
  const { media, updateMediaStatus } = useAdminStore();

  const columns = [
    { 
      header: 'File Name', 
      accessor: (m: MediaItem) => (
        <div className="flex items-center gap-3">
          <div className="w-10 h-10 rounded-xl bg-forest-highest flex items-center justify-center border border-primary/10">
            {m.type === 'IMAGE' ? <ImageIcon className="h-5 w-5 text-primary" /> : <FileText className="h-5 w-5 text-secondary" />}
          </div>
          <div className="flex flex-col">
            <span className="font-semibold">{m.title}</span>
            <span className="text-[10px] text-foreground/40 uppercase tracking-widest">{m.type}</span>
          </div>
        </div>
      )
    },
    { header: 'Owner', accessor: 'owner' },
    { header: 'Status', accessor: (m: MediaItem) => <StatusBadge status={m.status} /> },
    { 
      header: 'Actions', 
      accessor: (m: MediaItem) => (
        <div className="flex items-center gap-2">
          {m.status === 'PENDING' && (
            <>
              <button 
                onClick={() => updateMediaStatus(m.id, 'VERIFIED')}
                className="p-2 hover:bg-secondary/10 text-secondary rounded-lg"
                title="Verify"
              >
                <CheckCircle className="h-4 w-4" />
              </button>
              <button 
                onClick={() => updateMediaStatus(m.id, 'FLAGGED')}
                className="p-2 hover:bg-error/10 text-error rounded-lg"
                title="Flag Content"
              >
                <ShieldAlert className="h-4 w-4" />
              </button>
            </>
          )}
          <button className="p-2 hover:bg-forest-highest text-foreground/20 rounded-lg">
            <MoreVertical className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Media Moderation</h1>
          <p className="text-foreground/40 mt-1">Review commodity images, verification documents, and KYC files.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-4 gap-6">
        <Card className="lg:col-span-3 p-0 border-none bg-transparent">
          <DataTable columns={columns} data={media} />
        </Card>
        
        <div className="space-y-6">
           <Card title="Storage Health">
              <div className="space-y-4">
                 <div className="flex justify-between items-center text-sm">
                    <span className="text-foreground/40">Total Storage</span>
                    <span className="font-bold">2.4 TB</span>
                 </div>
                 <div className="w-full h-2 bg-forest-highest rounded-full overflow-hidden">
                    <div className="h-full bg-primary" style={{ width: '45%' }} />
                 </div>
                 <p className="text-[10px] text-foreground/20 italic">Bucket: agriconnect-production-v1</p>
              </div>
           </Card>
        </div>
      </div>
    </div>
  );
}
