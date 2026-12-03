import { KpiCard, type KpiCardProps } from "@/components/KpiCard";

// TODO: Replace these empty KPI card definitions with live data from PostgreSQL.
const KPI_CARDS: KpiCardProps[] = [
  {
    title: "Total Revenue",
    value: null,
    description: "Pending implementation",
  },
  {
    title: "Active Users",
    value: null,
    description: "Pending implementation",
  },
  {
    title: "Completed Orders",
    value: null,
    description: "Pending implementation",
  },
  {
    title: "Average Order Value",
    value: null,
    description: "Pending implementation",
  },
];

export default function DashboardPage() {
  return (
    <div className="min-h-screen bg-zinc-50 text-zinc-900 dark:bg-zinc-950 dark:text-zinc-50">
      <header className="border-b border-zinc-200 bg-white dark:border-zinc-800 dark:bg-zinc-900">
        <div className="mx-auto flex max-w-6xl items-center justify-between px-6 py-4">
          <div>
            <h1 className="text-lg font-semibold tracking-tight">Dashboard</h1>
            <p className="text-xs text-zinc-500 dark:text-zinc-400">
              Key performance indicators overview
            </p>
          </div>
        </div>
      </header>

      <main className="mx-auto max-w-6xl px-6 py-8">
        <section aria-label="Key Performance Indicators">
          <div className="grid grid-cols-1 gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {KPI_CARDS.map((card) => (
              <KpiCard
                key={card.title}
                title={card.title}
                value={card.value}
                change={card.change}
                description={card.description}
              />
            ))}
          </div>
        </section>

        <section
          aria-label="Workspace"
          className="mt-8 rounded-xl border border-dashed border-zinc-300 bg-white/60 p-12 text-center dark:border-zinc-800 dark:bg-zinc-900/40"
        >
          <p className="text-sm font-medium text-zinc-600 dark:text-zinc-400">
            Additional dashboard widgets or tables can go here.
          </p>
        </section>
      </main>
    </div>
  );
}
