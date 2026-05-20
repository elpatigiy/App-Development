"use client";

import React from 'react';
import { Card } from '@/components/ui/Card';
import { Bell, MessageSquare, Send, Mail, User, Clock } from 'lucide-react';

const MOCK_TICKETS = [
  { id: 'T1', user: 'Farmer John', subject: 'Payment Delay', status: 'URGENT', time: '12m ago' },
  { id: 'T2', user: 'Buyer Alice', subject: 'Inquiry on Cocoa Quality', status: 'NORMAL', time: '1h ago' },
];

export default function SupportPage() {
  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div>
        <h1 className="text-3xl font-display font-bold text-foreground">Notifications & Support</h1>
        <p className="text-foreground/40 mt-1">Communicate with users, send global announcements, and resolve tickets.</p>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Support Tickets */}
        <Card title="Active Support Tickets" className="lg:col-span-2">
           <div className="space-y-4">
              {MOCK_TICKETS.map(ticket => (
                <div key={ticket.id} className="p-4 rounded-2xl bg-forest-highest/50 flex items-center justify-between group hover:bg-forest-highest transition-colors cursor-pointer">
                   <div className="flex items-center gap-4">
                      <div className="w-10 h-10 rounded-full bg-forest flex items-center justify-center">
                        <User className="h-5 w-5 text-foreground/40" />
                      </div>
                      <div>
                        <p className="font-semibold text-sm">{ticket.user}</p>
                        <p className="text-xs text-foreground/60">{ticket.subject}</p>
                      </div>
                   </div>
                   <div className="flex items-center gap-6">
                      <span className={`text-[10px] font-bold px-2 py-1 rounded-full ${ticket.status === 'URGENT' ? 'bg-error/10 text-error' : 'bg-primary/10 text-primary'}`}>
                        {ticket.status}
                      </span>
                      <div className="flex items-center gap-2 text-foreground/20">
                         <Clock className="h-3 w-3" />
                         <span className="text-[10px]">{ticket.time}</span>
                      </div>
                   </div>
                </div>
              ))}
           </div>
        </Card>

        {/* Global Announcement */}
        <Card title="System Announcement">
           <div className="space-y-4">
              <p className="text-xs text-foreground/40 leading-relaxed">
                Send a push notification and email alert to all platform users or specific roles.
              </p>
              <div className="space-y-3">
                 <input 
                   type="text" 
                   placeholder="Subject" 
                   className="w-full bg-forest-highest border-none rounded-xl py-3 px-4 text-sm focus:ring-1 focus:ring-primary/20"
                 />
                 <textarea 
                   placeholder="Message body..." 
                   rows={4}
                   className="w-full bg-forest-highest border-none rounded-xl py-3 px-4 text-sm focus:ring-1 focus:ring-primary/20 resize-none"
                 />
                 <div className="flex gap-2">
                    {['Farmers', 'Buyers', 'All'].map(tag => (
                      <button key={tag} className="px-3 py-1 rounded-lg bg-forest-highest text-[10px] font-bold text-foreground/40 hover:text-primary transition-colors">
                        {tag}
                      </button>
                    ))}
                 </div>
              </div>
              <button className="w-full flex items-center justify-center gap-2 bg-primary text-forest py-3 rounded-2xl font-bold hover:bg-primary-dark transition-colors">
                <Send className="h-4 w-4" />
                Broadcast Message
              </button>
           </div>
        </Card>
      </div>
    </div>
  );
}
