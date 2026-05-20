"use client";

import React from 'react';
import { Search, Bell, UserCircle, Menu } from 'lucide-react';

const Header = () => {
  return (
    <header className="h-20 bg-forest/80 backdrop-blur-md border-b border-forest-lighter flex items-center justify-between px-8 sticky top-0 z-40">
      {/* Search */}
      <div className="relative w-96 group">
        <Search className="absolute left-4 top-1/2 -translate-y-1/2 h-5 w-5 text-foreground/30 group-focus-within:text-primary transition-colors" />
        <input 
          type="text" 
          placeholder="Search listings, users, or logistics..." 
          className="w-full bg-forest-light border-none rounded-full py-2.5 pl-12 pr-6 text-sm text-foreground focus:ring-1 focus:ring-primary/30 placeholder:text-foreground/20 transition-all"
        />
      </div>

      {/* Actions */}
      <div className="flex items-center gap-6">
        <button className="relative p-2 text-foreground/60 hover:bg-forest-light rounded-full transition-colors">
          <Bell className="h-5 w-5" />
          <span className="absolute top-2 right-2 w-2 h-2 bg-error rounded-full" />
        </button>
        
        <div className="h-8 w-[1px] bg-forest-lighter" />

        <div className="flex items-center gap-3 cursor-pointer hover:bg-forest-light p-1 pr-3 rounded-full transition-colors">
          <div className="w-9 h-9 bg-forest-highest rounded-full flex items-center justify-center border border-primary/20">
            <UserCircle className="text-primary h-6 w-6" />
          </div>
          <div className="flex flex-col">
            <span className="text-sm font-semibold text-foreground">Admin User</span>
            <span className="text-[10px] uppercase tracking-wider text-primary font-bold">System Manager</span>
          </div>
        </div>
      </div>
    </header>
  );
};

export default Header;
