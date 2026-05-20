"use client";

import React from 'react';
import { 
  Users, 
  Package, 
  ShoppingCart, 
  Truck, 
  TrendingUp,
  ArrowUpRight,
  ArrowDownRight
} from 'lucide-react';
import { StatsCard, Card } from '@/components/ui/Card';
import { 
  BarChart, 
  Bar, 
  XAxis, 
  YAxis, 
  CartesianGrid, 
  Tooltip, 
  ResponsiveContainer,
  AreaChart,
  Area
} from 'recharts';

const REVENUE_DATA = [
  { name: 'Jan', value: 4000 },
  { name: 'Feb', value: 3000 },
  { name: 'Mar', value: 5000 },
  { name: 'Apr', value: 2780 },
  { name: 'May', value: 1890 },
  { name: 'Jun', value: 2390 },
];

const COMMODITY_TRENDS = [
  { name: 'Maize', price: 120000, volume: 400 },
  { name: 'Cocoa', price: 320000, volume: 150 },
  { name: 'Soybeans', price: 130000, volume: 300 },
  { name: 'Wheat', price: 280000, volume: 200 },
];

export default function Dashboard() {
  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      {/* Welcome Header */}
      <div>
        <h1 className="text-4xl font-display font-bold text-foreground tracking-tight">
          Ecosystem Overview
        </h1>
        <p className="text-foreground/40 mt-2">
          Real-time analytics for AgriCommodityConnect operations.
        </p>
      </div>

      {/* KPI Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <StatsCard 
          label="Total Users" 
          value="1,284" 
          trend={{ value: 12, isPositive: true }} 
          icon={Users} 
        />
        <StatsCard 
          label="Active Listings" 
          value="452" 
          trend={{ value: 5, isPositive: true }} 
          icon={Package} 
        />
        <StatsCard 
          label="Total Revenue" 
          value="₦24.8M" 
          trend={{ value: 8, isPositive: true }} 
          icon={TrendingUp} 
        />
        <StatsCard 
          label="Deliveries" 
          value="89" 
          trend={{ value: 2, isPositive: false }} 
          icon={Truck} 
        />
      </div>

      {/* Charts Section */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <Card title="Revenue Growth" subtitle="Monthly commission & subscription income" className="lg:col-span-2">
          <div className="h-[300px] w-full">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={REVENUE_DATA}>
                <defs>
                  <linearGradient id="colorValue" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#dac49b" stopOpacity={0.3}/>
                    <stop offset="95%" stopColor="#dac49b" stopOpacity={0}/>
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" stroke="#0b3022" vertical={false} />
                <XAxis 
                  dataKey="name" 
                  stroke="#c4ecd640" 
                  fontSize={12} 
                  tickLine={false} 
                  axisLine={false}
                />
                <YAxis 
                  stroke="#c4ecd640" 
                  fontSize={12} 
                  tickLine={false} 
                  axisLine={false} 
                  tickFormatter={(value) => `₦${value}`}
                />
                <Tooltip 
                  contentStyle={{ 
                    backgroundColor: '#0b3022', 
                    border: 'none', 
                    borderRadius: '16px',
                    color: '#c4ecd6'
                  }}
                />
                <Area 
                  type="monotone" 
                  dataKey="value" 
                  stroke="#dac49b" 
                  strokeWidth={3}
                  fillOpacity={1} 
                  fill="url(#colorValue)" 
                />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </Card>

        <Card title="Commodity Volume" subtitle="Top traded commodities this week">
          <div className="h-[300px] w-full">
            <ResponsiveContainer width="100%" height="100%">
              <BarChart data={COMMODITY_TRENDS}>
                <CartesianGrid strokeDasharray="3 3" stroke="#0b3022" vertical={false} />
                <XAxis 
                  dataKey="name" 
                  stroke="#c4ecd640" 
                  fontSize={12} 
                  tickLine={false} 
                  axisLine={false}
                />
                <YAxis hide />
                <Tooltip 
                  contentStyle={{ 
                    backgroundColor: '#0b3022', 
                    border: 'none', 
                    borderRadius: '16px'
                  }}
                />
                <Bar 
                  dataKey="volume" 
                  fill="#dac49b" 
                  radius={[8, 8, 0, 0]} 
                  barSize={32}
                />
              </BarChart>
            </ResponsiveContainer>
          </div>
        </Card>
      </div>

      {/* Recent Activity */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <Card title="Market Alerts">
          <div className="space-y-4">
            {[
              { type: 'price', msg: 'Maize price increased by 5% in North Hub', time: '10m ago' },
              { type: 'listing', msg: 'New large-scale Cocoa listing from Western Hub', time: '45m ago' },
              { type: 'logistics', msg: 'Delivery delay reported on Route A1', time: '2h ago' },
            ].map((alert, i) => (
              <div key={i} className="flex items-center gap-4 p-4 rounded-2xl bg-forest-highest/30">
                <div className="w-2 h-2 rounded-full bg-primary" />
                <span className="text-sm font-medium flex-1">{alert.msg}</span>
                <span className="text-xs text-foreground/20">{alert.time}</span>
              </div>
            ))}
          </div>
        </Card>
        
        <Card title="System Health">
          <div className="grid grid-cols-2 gap-4">
            <div className="p-4 rounded-2xl bg-forest-highest/30 border border-primary/10">
              <p className="text-xs text-foreground/40 uppercase font-bold tracking-widest">Database</p>
              <p className="text-lg font-bold text-secondary mt-1">99.9% Stable</p>
            </div>
            <div className="p-4 rounded-2xl bg-forest-highest/30 border border-primary/10">
              <p className="text-xs text-foreground/40 uppercase font-bold tracking-widest">Sync</p>
              <p className="text-lg font-bold text-primary mt-1">Real-time</p>
            </div>
          </div>
        </Card>
      </div>
    </div>
  );
}
