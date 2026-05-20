"use client";

import React from 'react';
import { useAdminStore, User } from '@/lib/store';
import { DataTable, StatusBadge } from '@/components/ui/DataTable';
import { Card } from '@/components/ui/Card';
import { Search, UserPlus, MoreHorizontal, ShieldCheck, ShieldAlert } from 'lucide-react';

export default function UsersPage() {
  const { users, updateUserStatus } = useAdminStore();

  const columns = [
    { 
      header: 'Name', 
      accessor: (u: User) => (
        <div className="flex items-center gap-3">
          <div className="w-8 h-8 rounded-full bg-forest-highest flex items-center justify-center border border-primary/20 text-[10px] font-bold">
            {u.name.charAt(0)}
          </div>
          <div className="flex flex-col">
            <span className="font-semibold">{u.name}</span>
            <span className="text-[10px] text-foreground/40">{u.email}</span>
          </div>
        </div>
      )
    },
    { header: 'Role', accessor: 'role' },
    { header: 'Status', accessor: (u: User) => <StatusBadge status={u.status} /> },
    { header: 'Joined Date', accessor: 'joinedAt' },
    { 
      header: 'Actions', 
      accessor: (u: User) => (
        <div className="flex items-center gap-2">
          {u.status === 'ACTIVE' ? (
            <button 
              onClick={(e) => { e.stopPropagation(); updateUserStatus(u.id, 'SUSPENDED'); }}
              className="p-2 hover:bg-error/10 text-foreground/20 hover:text-error rounded-lg transition-colors"
              title="Suspend User"
            >
              <ShieldAlert className="h-4 w-4" />
            </button>
          ) : (
            <button 
              onClick={(e) => { e.stopPropagation(); updateUserStatus(u.id, 'ACTIVE'); }}
              className="p-2 hover:bg-secondary/10 text-foreground/20 hover:text-secondary rounded-lg transition-colors"
              title="Activate User"
            >
              <ShieldCheck className="h-4 w-4" />
            </button>
          )}
          <button className="p-2 hover:bg-forest-highest text-foreground/20 hover:text-foreground rounded-lg transition-colors">
            <MoreHorizontal className="h-4 w-4" />
          </button>
        </div>
      ) 
    },
  ];

  const [search, setSearch] = React.useState('');
  const [roleFilter, setRoleFilter] = React.useState('ALL');

  const filteredUsers = users.filter(u => {
    const matchesSearch = u.name.toLowerCase().includes(search.toLowerCase()) || 
                         u.email.toLowerCase().includes(search.toLowerCase());
    const matchesRole = roleFilter === 'ALL' || u.role === roleFilter;
    return matchesSearch && matchesRole;
  });

  return (
    <div className="space-y-8 animate-in fade-in duration-500">
      <div className="flex items-center justify-between">
        <div>
          <h1 className="text-3xl font-display font-bold text-foreground">User Management</h1>
          <p className="text-foreground/40 mt-1">Manage farmers, buyers, drivers and system operators.</p>
        </div>
        <button className="flex items-center gap-2 bg-primary text-forest px-5 py-2.5 rounded-full font-bold text-sm hover:bg-primary-dark transition-colors shadow-lg shadow-primary/10">
          <UserPlus className="h-4 w-4" />
          Add Stakeholder
        </button>
      </div>

      <div className="grid grid-cols-1 gap-6">
        <Card className="p-0 border-none bg-transparent">
          <div className="mb-6 flex items-center gap-4">
             <div className="relative flex-1">
                <Search className="absolute left-4 top-1/2 -translate-y-1/2 h-4 w-4 text-foreground/30" />
                <input 
                  type="text" 
                  value={search}
                  onChange={(e) => setSearch(e.target.value)}
                  placeholder="Filter users by name, email or role..." 
                  className="w-full bg-forest-light border-none rounded-2xl py-3 pl-11 pr-4 text-sm focus:ring-1 focus:ring-primary/20"
                />
             </div>
             <div className="flex gap-2">
                {['ALL', 'FARMER', 'BUYER', 'DRIVER', 'OPERATOR'].map(role => (
                  <button 
                    key={role} 
                    onClick={() => setRoleFilter(role)}
                    className={clsx(
                      "px-4 py-2 rounded-xl text-xs font-bold transition-colors",
                      roleFilter === role ? "bg-primary text-forest" : "bg-forest-light text-foreground/40 hover:text-primary"
                    )}
                  >
                    {role}
                  </button>
                ))}
             </div>
          </div>
          <DataTable columns={columns} data={filteredUsers} />
        </Card>
      </div>
    </div>
  );
}
