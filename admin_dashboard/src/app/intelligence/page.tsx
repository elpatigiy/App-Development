"use client";

import React from 'react';
import { Card } from '@/components/ui/Card';
import { 
  LineChart, 
  Line, 
  XAxis, 
  YAxis, 
  CartesianGrid, 
  Tooltip, 
  ResponsiveContainer,
  PieChart,
  Pie,
  Cell
} from 'recharts';
import { TrendingUp, Globe, Download, Calendar } from 'lucide-react';

const PRICE_TRENDS = [
  { day: 'Mon', maize: 118000, cocoa: 310000 },
  { day: 'Tue', maize: 120000, cocoa: 315000 },
  { day: 'Wed', maize: 119500, cocoa: 320000 },
  { day: 'Thu', maize: 121000, cocoa: 322000 },
  { day: 'Fri', maize: 120500, cocoa: 325000 },
  { day: 'Sat', maize: 122000, cocoa: 320000 },
];

const HUB_DISTRIBUTION = [
  { name: 'North Hub', value: 45 },
  { name: 'West Hub', value: 30 },
  { name: 'East Hub', value: 15 },
  { name: 'South Hub', value: 10 },
];

const COLORS = ['#dac49b', '#a8cfba', '#0b3022', '#183b2c'];

export default function IntelligencePage() {
  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">Market Intelligence</h1>
          <p className="text-foreground/40 mt-1">Advanced pricing models, regional trends, and supply-demand analytics.</p>
        </div>
        <div className="flex gap-3">
          <button className="flex items-center gap-2 bg-forest-light px-4 py-2 rounded-xl text-xs font-bold text-foreground/60 hover:text-foreground border border-primary/10 transition-colors">
            <Calendar className="h-4 w-4" />
            Last 30 Days
          </button>
          <button className="flex items-center gap-2 bg-forest-light px-4 py-2 rounded-xl text-xs font-bold text-foreground/60 hover:text-foreground border border-primary/10 transition-colors">
            <Download className="h-4 w-4" />
            Export Report
          </button>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <Card title="Commodity Price Index" className="lg:col-span-2">
           <div className="h-[350px] w-full">
            <ResponsiveContainer width="100%" height="100%">
              <LineChart data={PRICE_TRENDS}>
                <CartesianGrid strokeDasharray="3 3" stroke="#0b3022" vertical={false} />
                <XAxis dataKey="day" stroke="#c4ecd620" fontSize={12} tickLine={false} axisLine={false} />
                <YAxis stroke="#c4ecd620" fontSize={12} tickLine={false} axisLine={false} tickFormatter={v => `₦${v/1000}k`} />
                <Tooltip 
                   contentStyle={{ backgroundColor: '#0b3022', border: 'none', borderRadius: '16px' }}
                />
                <Line type="monotone" dataKey="maize" stroke="#dac49b" strokeWidth={3} dot={{ r: 4, fill: '#dac49b' }} />
                <Line type="monotone" dataKey="cocoa" stroke="#a8cfba" strokeWidth={3} dot={{ r: 4, fill: '#a8cfba' }} />
              </LineChart>
            </ResponsiveContainer>
           </div>
           <div className="mt-6 flex gap-6">
              <div className="flex items-center gap-2">
                <div className="w-3 h-3 rounded-full bg-primary" />
                <span className="text-xs font-medium">Maize Grade A</span>
              </div>
              <div className="flex items-center gap-2">
                <div className="w-3 h-3 rounded-full bg-secondary" />
                <span className="text-xs font-medium">Cocoa Beans</span>
              </div>
           </div>
        </Card>

        <Card title="Hub Utilization">
          <div className="h-[250px] w-full">
            <ResponsiveContainer width="100%" height="100%">
              <PieChart>
                <Pie
                  data={HUB_DISTRIBUTION}
                  innerRadius={60}
                  outerRadius={80}
                  paddingAngle={5}
                  dataKey="value"
                >
                  {HUB_DISTRIBUTION.map((entry, index) => (
                    <Cell key={`cell-${index}`} fill={COLORS[index % COLORS.length]} stroke="none" />
                  ))}
                </Pie>
                <Tooltip />
              </PieChart>
            </ResponsiveContainer>
          </div>
          <div className="mt-4 space-y-3">
             {HUB_DISTRIBUTION.map((entry, idx) => (
               <div key={idx} className="flex items-center justify-between">
                  <div className="flex items-center gap-2">
                    <div className="w-2 h-2 rounded-full" style={{ backgroundColor: COLORS[idx] }} />
                    <span className="text-xs text-foreground/60">{entry.name}</span>
                  </div>
                  <span className="text-xs font-bold">{entry.value}%</span>
               </div>
             ))}
          </div>
        </Card>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        {[
          { label: 'Forecast', val: 'Bullish', sub: 'Maize & Wheat', icon: TrendingUp },
          { label: 'Export Demand', val: '+14%', sub: 'Europe Market', icon: Globe },
        ].map((item, i) => (
          <Card key={i} className="flex flex-col items-center justify-center text-center p-8">
            <div className="w-12 h-12 bg-forest-highest rounded-2xl flex items-center justify-center mb-4">
              <item.icon className="text-primary h-6 w-6" />
            </div>
            <p className="text-xs font-bold uppercase tracking-widest text-foreground/40">{item.label}</p>
            <p className="text-2xl font-display font-bold mt-1">{item.val}</p>
            <p className="text-xs text-primary font-medium mt-1">{item.sub}</p>
          </Card>
        ))}
      </div>
    </div>
  );
}
