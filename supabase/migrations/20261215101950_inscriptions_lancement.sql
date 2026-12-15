-- Liste « Être prévenu du lancement » de la page d'attente maisonxerxes.com.
-- Le site (clé publique, rôle anon) peut seulement AJOUTER une adresse :
-- il ne peut ni lire, ni modifier, ni supprimer la liste.
-- La liste se consulte dans le tableau de bord Supabase (Table Editor).

create table public.inscriptions_lancement (
  id      bigint generated always as identity primary key,
  email   text not null,
  cree_le timestamptz not null default now(),
  constraint inscriptions_lancement_email_unique unique (email),
  constraint inscriptions_lancement_email_format
    check (char_length(email) <= 254 and email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$')
);

comment on table public.inscriptions_lancement is
  'Adresses e-mail des personnes à prévenir du lancement (formulaire de la page d''attente).';

alter table public.inscriptions_lancement enable row level security;

-- Le rôle anon n'a que le droit d'insérer les colonnes email (le reste est automatique).
revoke all on public.inscriptions_lancement from anon, authenticated;
grant insert (email) on public.inscriptions_lancement to anon;

create policy "Le site peut ajouter une inscription"
  on public.inscriptions_lancement
  for insert
  to anon
  with check (true);
