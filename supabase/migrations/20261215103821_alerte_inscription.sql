-- Alerte e-mail à chaque nouvelle inscription (fonction Edge « alerte-inscription »).
-- Le jeton partagé avec la fonction est rangé dans le Vault sous le nom
-- « alerte_inscription_secret » (créé hors migration : sa valeur ne doit pas être dans le dépôt).
-- Si l'appel échoue, l'inscription est quand même enregistrée.

create extension if not exists pg_net with schema extensions;

create or replace function public.alerte_nouvelle_inscription()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  jeton text;
begin
  select decrypted_secret into jeton
    from vault.decrypted_secrets
   where name = 'alerte_inscription_secret'
   limit 1;

  if jeton is not null then
    perform net.http_post(
      url     := 'https://qgwbyqedlcnxbrmybkzv.supabase.co/functions/v1/alerte-inscription',
      headers := jsonb_build_object('Content-Type', 'application/json', 'x-alerte-secret', jeton),
      body    := jsonb_build_object('record', jsonb_build_object('email', new.email))
    );
  end if;
  return new;
exception when others then
  -- Ne jamais bloquer une inscription à cause de l'alerte.
  raise warning 'alerte_nouvelle_inscription : %', sqlerrm;
  return new;
end;
$$;

revoke all on function public.alerte_nouvelle_inscription() from public, anon, authenticated;

create trigger alerte_nouvelle_inscription
  after insert on public.inscriptions_lancement
  for each row execute function public.alerte_nouvelle_inscription();
