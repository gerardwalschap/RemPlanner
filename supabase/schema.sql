-- RemPlanner – structuur van de databank (Supabase-project "RemPlanner").
-- Dit bestand bevat GEEN gegevens: leerkrachten, leerlingen en lesopdrachten
-- staan enkel in de databank zelf, nooit in deze openbare repo.
-- Het schema is al uitgevoerd in het project; dit is enkel ter documentatie.

create extension if not exists pgcrypto with schema extensions;

create table public.leerkrachten (id uuid primary key default gen_random_uuid(), gebruikersnaam text unique not null, naam text not null, wachtwoord_hash text, moet_wijzigen boolean not null default true, actief boolean not null default true, laatst_actief timestamptz);
create table public.klassen (naam text primary key);
create table public.lesopdrachten (leerkracht_id uuid not null references public.leerkrachten(id) on delete cascade, vak text not null, klas text not null references public.klassen(naam) on update cascade, primary key (leerkracht_id, vak, klas));
create table public.leerlingen (id uuid primary key default gen_random_uuid(), naam text not null, klas text not null references public.klassen(naam) on update cascade, actief boolean not null default true);
create table public.lokalen (naam text primary key, volgorde int not null default 0);
create table public.momenten (id bigint generated always as identity primary key, naam text not null default 'Remediëringsmoment', datum date, deadline timestamptz, lesuren int not null default 3 check (lesuren between 1 and 3), open boolean not null default true, aangemaakt timestamptz not null default now());
create table public.remedieringen (id uuid primary key default gen_random_uuid(), moment_id bigint not null references public.momenten(id) on delete cascade, leerkracht_id uuid not null references public.leerkrachten(id) on delete cascade, vak text not null, uren int not null check (uren between 1 and 3), leerlingen uuid[] not null, aangemaakt timestamptz not null default now(), gewijzigd timestamptz not null default now());
create table public.sessies (token uuid primary key default gen_random_uuid(), leerkracht_id uuid references public.leerkrachten(id) on delete cascade, is_beheerder boolean not null default false, verloopt timestamptz not null);
create table public.instellingen (id int primary key check (id = 1), beheer_hash text, beheer_moet_wijzigen boolean not null default true);
-- momenten bevatten ook: rooster jsonb, rooster_status ('geen'|'concept'|'vrijgegeven'), rooster_gewijzigd, vrijgegeven_op
create table public.beschikbaarheid (moment_id bigint references public.momenten(id) on delete cascade, leerkracht_id uuid references public.leerkrachten(id) on delete cascade, uren boolean[] not null, primary key (moment_id, leerkracht_id));

-- Alle tabellen: RLS aan, geen policies -> niet rechtstreeks leesbaar.
-- Toegang enkel via de functies lk_login, lk_gegevens, lk_bewaar, lk_verwijder,
-- lk_wachtwoord_wijzigen en lk_logout (leerkrachten) en beh_* (beheerder),
-- allemaal security definer met controle op een sessietoken.
