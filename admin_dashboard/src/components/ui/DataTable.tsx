import React from 'react';
import { clsx } from 'clsx';
import { twMerge } from 'tailwind-merge';

interface Column<T> {
  header: string;
  accessor: keyof T | ((item: T) => React.ReactNode);
  className?: string;
}

interface DataTableProps<T> {
  columns: Column<T>[];
  data: T[];
  onRowClick?: (item: T) => void;
  className?: string;
}

export function DataTable<T extends { id: string | number }>({ 
  columns, 
  data, 
  onRowClick,
  className 
}: DataTableProps<T>) {
  return (
    <div className={twMerge(clsx("overflow-hidden bg-forest-light rounded-3xl", className))}>
      <div className="overflow-x-auto">
        <table className="w-full text-left border-collapse">
          <thead>
            <tr className="bg-forest-highest/50">
              {columns.map((col, idx) => (
                <th 
                  key={idx} 
                  className={twMerge(clsx(
                    "px-6 py-4 text-[10px] font-bold uppercase tracking-wider text-foreground/40",
                    col.className
                  ))}
                >
                  {col.header}
                </th>
              ))}
            </tr>
          </thead>
          <tbody className="divide-y divide-forest-lighter">
            {data.map((item, rowIdx) => (
              <tr 
                key={item.id || rowIdx}
                onClick={() => onRowClick?.(item)}
                className={clsx(
                  "group transition-colors",
                  onRowClick ? "cursor-pointer hover:bg-forest-highest/30" : ""
                )}
              >
                {columns.map((col, colIdx) => (
                  <td 
                    key={colIdx} 
                    className={twMerge(clsx(
                      "px-6 py-5 text-sm text-foreground/80 font-medium",
                      col.className
                    ))}
                  >
                    {typeof col.accessor === 'function' 
                      ? col.accessor(item) 
                      : (item[col.accessor] as React.ReactNode)}
                  </td>
                ))}
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
}

export const StatusBadge = ({ status }: { status: string }) => {
  const styles: Record<string, string> = {
    ACTIVE: "bg-secondary/10 text-secondary",
    APPROVED: "bg-secondary/10 text-secondary",
    PAID: "bg-secondary/10 text-secondary",
    PENDING: "bg-primary/10 text-primary",
    SUSPENDED: "bg-error/10 text-error",
    REJECTED: "bg-error/10 text-error",
    IN_TRANSIT: "bg-blue-400/10 text-blue-400",
  };

  return (
    <span className={clsx(
      "px-3 py-1 rounded-full text-[10px] font-bold tracking-wider",
      styles[status] || "bg-forest-highest text-foreground/40"
    )}>
      {status}
    </span>
  );
};
