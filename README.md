# Live Coding Starter — Next.js + PostgreSQL

A minimal Next.js (App Router, TypeScript, Tailwind CSS) starter paired with a Dockerized PostgreSQL 16 database pre-loaded with mock data, and a `/dashboard` page with empty KPI cards.

## Quick Start

1. **Start PostgreSQL via Docker**
   ```bash
   npm run db:up
   ```
   This starts PostgreSQL 16 on port `5433` (configurable via `POSTGRES_PORT`) and automatically initializes the database using `docker/init.sql`.

2. **Environment variables**
   `.env.local` is pre-configured to match `docker-compose.yml` (see `.env.example`).

3. **Run the development server**
   ```bash
   npm run dev
   ```
   Open [http://localhost:3000](http://localhost:3000) (redirects to `/dashboard`).

## Project Structure

- `docker-compose.yml` — PostgreSQL 16 container configuration with healthcheck and persistent volume
- `docker/init.sql` — Mock schema (`users`, `orders`) and seed data (20 users, 24 orders)
- `src/lib/db.ts` — Shared `pg` connection pool and `query()` helper
- `src/components/KpiCard.tsx` — Reusable KPI card component
- `src/app/dashboard/page.tsx` — Dashboard page with empty KPI cards ready to be wired up

## Useful Commands

| Command | Description |
| --- | --- |
| `npm run dev` | Start Next.js dev server |
| `npm run build` | Production build |
| `npm run db:up` | Start PostgreSQL container in background |
| `npm run db:down` | Stop PostgreSQL container |
| `npm run db:reset` | Wipe volume and re-run `docker/init.sql` |
