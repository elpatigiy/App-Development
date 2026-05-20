import React from 'react';
import { clsx } from 'clsx';
import { twMerge } from 'tailwind-merge';

interface CardProps {
  children: React.ReactNode;
  className?: string;
  title?: string;
  subtitle?: string;
}

export const Card: React.FC<CardProps> = ({ children, className, title, subtitle }) => {
  return (
    <div className={twMerge(clsx("bg-forest-light rounded-3xl p-6 transition-all duration-200", className))}>
      {(title || subtitle) && (
        <div className="mb-6">
          {title && <h3 className="text-lg font-display font-bold text-foreground">{title}</h3>}
          {subtitle && <p className="text-sm text-foreground/40 mt-1">{subtitle}</p>}
        </div>
      )}
      {children}
    </div>
  );
};

interface StatsCardProps {
  label: string;
  value: string | number;
  trend?: {
    value: number;
    isPositive: boolean;
  };
  icon: React.ElementType;
}

export const StatsCard: React.FC<StatsCardProps> = ({ label, value, trend, icon: Icon }) => {
  return (
    <Card>
      <div className="flex items-start justify-between">
        <div className="space-y-4">
          <div className="w-12 h-12 bg-forest-highest rounded-2xl flex items-center justify-center">
            <Icon className="text-primary h-6 w-6" />
          </div>
          <div>
            <p className="text-sm font-medium text-foreground/40">{label}</p>
            <h2 className="text-3xl font-display font-bold text-foreground mt-1">{value}</h2>
          </div>
          {trend && (
            <div className={clsx(
              "flex items-center gap-1.5 text-xs font-bold px-2 py-1 rounded-full w-fit",
              trend.isPositive ? "text-secondary bg-secondary/10" : "text-error bg-error/10"
            )}>
              <span>{trend.isPositive ? '+' : '-'}{trend.value}%</span>
              <span className="opacity-60 text-[10px] uppercase">vs last month</span>
            </div>
          )}
        </div>
      </div>
    </Card>
  );
};
