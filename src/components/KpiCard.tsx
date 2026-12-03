export interface KpiCardProps {
  title: string;
  value?: string | number | null;
  change?: string | null;
  description?: string;
}

export function KpiCard({
  title,
  value,
  change,
  description,
}: KpiCardProps) {
  const isEmpty = value === undefined || value === null || value === "";

  return (
    <div className="flex flex-col justify-between rounded-xl border border-zinc-200 bg-white p-6 shadow-xs transition-colors dark:border-zinc-800 dark:bg-zinc-900">
      <div className="flex items-center justify-between gap-2">
        <h2 className="text-sm font-medium text-zinc-500 dark:text-zinc-400">
          {title}
        </h2>
        <span className="inline-flex h-2 w-2 rounded-full bg-zinc-200 dark:bg-zinc-700" />
      </div>

      <div className="mt-4">
        {isEmpty ? (
          <div className="flex items-baseline gap-2">
            <span className="text-3xl font-semibold tracking-tight text-zinc-300 dark:text-zinc-700">
              —
            </span>
          </div>
        ) : (
          <div className="text-3xl font-semibold tracking-tight text-zinc-900 dark:text-zinc-50">
            {value}
          </div>
        )}
      </div>

      <div className="mt-4 flex items-center justify-between text-xs text-zinc-500 dark:text-zinc-400">
        <span>{description ?? "Not connected yet"}</span>
        {change ? (
          <span className="font-medium text-zinc-700 dark:text-zinc-300">
            {change}
          </span>
        ) : null}
      </div>
    </div>
  );
}
