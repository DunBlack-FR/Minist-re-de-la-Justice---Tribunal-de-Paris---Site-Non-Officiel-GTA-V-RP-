-- Schéma du module de recrutement du portail du Tribunal de Paris.
-- Les politiques sont volontairement permissives pour le portail actuel, dont
-- la session applicative est gérée côté client (localStorage) et non via Supabase Auth.
-- À resserrer dès qu'une authentification Supabase fiable sera mise en place.

create table if not exists public.recrutement_offres (
  id uuid primary key default gen_random_uuid(),
  titre text not null,
  service_direction text not null,
  type_contrat text not null,
  localisation text not null,
  description text not null,
  profil_recherche text not null,
  created_by uuid,
  created_at timestamptz not null default now()
);

alter table public.recrutement_offres add column if not exists statut text not null default 'Publiée' check (statut in ('Publiée', 'Brouillon', 'Pourvue'));

create table if not exists public.recrutement_candidatures (
  id uuid primary key default gen_random_uuid(),
  offre_id uuid references public.recrutement_offres(id) on delete set null,
  offre_titre text not null default '',
  candidate_id uuid,
  first_name text not null,
  last_name text not null,
  telephone text not null default '',
  date_naissance date,
  matricule text not null default '',
  service text not null default '',
  motivation text not null,
  disponibilites text not null default '',
  status text not null default 'En attente'
    check (status in ('En attente', 'Retenue', 'Refusée')),
  created_at timestamptz not null default now()
);

alter table public.recrutement_offres enable row level security;
alter table public.recrutement_candidatures enable row level security;

drop policy if exists "recrutement_offres_portail_select" on public.recrutement_offres;
drop policy if exists "recrutement_offres_portail_insert" on public.recrutement_offres;
drop policy if exists "recrutement_offres_portail_delete" on public.recrutement_offres;
drop policy if exists "recrutement_offres_portail_update" on public.recrutement_offres;
create policy "recrutement_offres_portail_select"
  on public.recrutement_offres for select to anon, authenticated using (true);
create policy "recrutement_offres_portail_insert"
  on public.recrutement_offres for insert to anon, authenticated with check (true);
create policy "recrutement_offres_portail_update"
  on public.recrutement_offres for update to anon, authenticated using (true) with check (true);
create policy "recrutement_offres_portail_delete"
  on public.recrutement_offres for delete to anon, authenticated using (true);

drop policy if exists "recrutement_candidatures_portail_select" on public.recrutement_candidatures;
drop policy if exists "recrutement_candidatures_portail_insert" on public.recrutement_candidatures;
drop policy if exists "recrutement_candidatures_portail_update" on public.recrutement_candidatures;
create policy "recrutement_candidatures_portail_select"
  on public.recrutement_candidatures for select to anon, authenticated using (true);
create policy "recrutement_candidatures_portail_insert"
  on public.recrutement_candidatures for insert to anon, authenticated with check (true);
create policy "recrutement_candidatures_portail_update"
  on public.recrutement_candidatures for update to anon, authenticated using (true) with check (true);

grant select, insert, update, delete on public.recrutement_offres to anon, authenticated;
grant select, insert, update on public.recrutement_candidatures to anon, authenticated;
