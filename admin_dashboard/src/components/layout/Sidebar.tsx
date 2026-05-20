"use client";

import React from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { 
  LayoutDashboard, 
  Users, 
  Package, 
  Truck, 
  Warehouse, 
  ShoppingCart, 
  TrendingUp, 
  Bell, 
  Settings,
  LogOut,
  ShieldAlert
} from 'lucide-react';
import { clsx } from 'clsx';
import { twMerge } from 'tailwind-merge';

const NAV_ITEMS = [
  { label: 'Dashboard', icon: LayoutDashboard, href: '/' },
  { label: 'Users', icon: Users, href: '/users' },
  { label: 'Commodities', icon: Package, href: '/listings' },
  { label: 'Buyer Requests', icon: ShoppingCart, href: '/buyer-requests' },
  { label: 'Media & KYC', icon: Warehouse, href: '/media' },
  { label: 'Logistics', icon: Truck, href: '/logistics' },
  { label: 'Aggregation', icon: Warehouse, href: '/aggregation' },
  { label: 'Orders', icon: ShoppingCart, href: '/orders' },
  { label: 'Negotiations', icon: ShieldAlert, href: '/negotiations' },
  { label: 'Approvals', icon: ShieldAlert, href: '/approvals' },
  { label: 'Market Intel', icon: TrendingUp, href: '/intelligence' },
  { label: 'Support', icon: Bell, href: '/support' },
  { label: 'Security', icon: ShieldAlert, href: '/security' },
];

const Sidebar = () => {
  const pathname = usePathname();

  return (
    <aside className="fixed left-0 top-0 h-screen w-64 bg-forest-light flex flex-col z-50">
      {/* Logo */}
      <div className="p-8 flex items-center gap-3">
        <div className="w-10 h-10 bg-primary rounded-lg flex items-center justify-center">
          <Package className="text-forest h-6 w-6" />
        </div>
        <span className="font-display font-bold text-xl text-primary tracking-tight">AgriAdmin</span>
      </div>

      {/* Navigation */}
      <nav className="flex-1 px-4 py-4 space-y-1 overflow-y-auto">
        {NAV_ITEMS.map((item) => {
          const isActive = pathname === item.href;
          return (
            <Link
              key={item.href}
              href={item.href}
              className={twMerge(
                clsx(
                  "flex items-center gap-3 px-4 py-3 rounded-xl transition-all duration-200 group",
                  isActive 
                    ? "bg-forest-highest text-primary" 
                    : "text-foreground/70 hover:bg-forest-highest hover:text-foreground"
                )
              )}
            >
              <item.icon className={clsx(
                "h-5 w-5 transition-colors",
                isActive ? "text-primary" : "text-foreground/40 group-hover:text-foreground"
              )} />
              <span className="font-medium">{item.label}</span>
              {isActive && (
                <div className="ml-auto w-1.5 h-1.5 rounded-full bg-primary" />
              )}
            </Link>
          );
        })}
      </nav>

      {/* Footer Actions */}
      <div className="p-4 mt-auto border-t border-forest-lighter">
        <button className="flex items-center gap-3 w-full px-4 py-3 rounded-xl text-foreground/60 hover:bg-forest-highest hover:text-error transition-colors">
          <LogOut className="h-5 w-5" />
          <span className="font-medium">Logout</span>
        </button>
      </div>
    </aside>
  );
};

export default Sidebar;
