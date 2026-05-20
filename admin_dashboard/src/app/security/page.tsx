"use client";

import React from 'react';
import { Card } from '@/components/ui/Card';
import { Shield, ShieldAlert, Activity, Lock, Eye, Terminal } from 'lucide-react';

const SYSTEM_LOGS = [
  { id: 1, action: 'Admin Login', user: 'Admin User', ip: '192.168.1.1', time: '5m ago' },
  { id: 2, action: 'User Suspended', user: 'System', ip: 'internal', time: '45m ago' },
  { id: 3, action: 'Listing Rejected', user: 'Admin User', ip: '192.168.1.1', time: '2h ago' },
];

export default function SecurityPage() {
  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center gap-4">
        <div className="w-12 h-12 bg-error/10 border border-error/20 rounded-2xl flex items-center justify-center">
          <ShieldAlert className="text-error h-7 w-7" />
        </div>
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Security Monitoring</h1>
          <p className="text-foreground/40 mt-1">Audit logs, fraud detection alerts, and access control management.</p>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <Card title="Activity Log" className="lg:col-span-2">
           <div className="space-y-1">
              {SYSTEM_LOGS.map(log => (
                <div key={log.id} className="flex items-center gap-4 p-4 hover:bg-forest-highest/50 rounded-2xl transition-colors font-mono text-xs">
                   <Terminal className="h-4 w-4 text-foreground/20" />
                   <span className="text-primary font-bold">[{log.time}]</span>
                   <span className="text-foreground/60">{log.action}</span>
                   <span className="text-foreground/20 ml-auto">{log.user}</span>
                   <span className="text-foreground/20 w-32 text-right">{log.ip}</span>
                </div>
              ))}
           </div>
           <button className="mt-6 text-xs text-primary font-bold hover:underline">View Full Audit Trail →</button>
        </Card>

        <Card title="Threat Detection">
           <div className="space-y-6">
              <div className="p-4 rounded-2xl bg-error/5 border border-error/10">
                 <div className="flex items-center gap-2 text-error mb-2">
                    <ShieldAlert className="h-4 w-4" />
                    <span className="text-xs font-bold uppercase tracking-wider">High Risk Alert</span>
                 </div>
                 <p className="text-sm font-medium">Multiple failed logins from unknown IP range: 103.44.*.*</p>
                 <button className="mt-4 w-full bg-error text-white py-2 rounded-xl text-xs font-bold">Restrict IP Range</button>
              </div>
              
              <div className="space-y-3">
                 <div className="flex justify-between items-center text-xs">
                    <span className="text-foreground/40">Fraud Score</span>
                    <span className="text-secondary font-bold">Low (1.2%)</span>
                 </div>
                 <div className="flex justify-between items-center text-xs">
                    <span className="text-foreground/40">Active Admins</span>
                    <span className="font-bold">2 Online</span>
                 </div>
              </div>
           </div>
        </Card>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <Card className="flex flex-col items-center justify-center p-6 space-y-3 border border-forest-highest hover:border-primary/20 transition-all cursor-pointer">
           <Lock className="h-6 w-6 text-primary" />
           <p className="text-sm font-bold">Access Control</p>
        </Card>
        <Card className="flex flex-col items-center justify-center p-6 space-y-3 border border-forest-highest hover:border-primary/20 transition-all cursor-pointer">
           <Activity className="h-6 w-6 text-secondary" />
           <p className="text-sm font-bold">API Metrics</p>
        </Card>
      </div>
    </div>
  );
}
