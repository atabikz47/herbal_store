-- Persistent per-IP rate limit for the public herbal-assistant Edge Function.
create table if not exists public.herbal_assistant_rate_limits (
  client_hash text primary key,
  window_start timestamptz not null default now(),
  request_count integer not null default 0
);

alter table public.herbal_assistant_rate_limits enable row level security;
revoke all on public.herbal_assistant_rate_limits from public, anon, authenticated;

create or replace function public.consume_herbal_assistant_rate_limit(
  p_client_hash text
)
returns boolean
language plpgsql
security definer
set search_path = pg_catalog, public
as $$
declare
  v_request_count integer;
begin
  if p_client_hash is null or p_client_hash !~ '^[a-f0-9]{64}$' then
    raise exception 'Invalid client hash';
  end if;

  insert into public.herbal_assistant_rate_limits as current_limit (
    client_hash, window_start, request_count
  )
  values (p_client_hash, now(), 1)
  on conflict (client_hash) do update
    set window_start = case
          when current_limit.window_start
            <= now() - interval '1 hour' then now()
          else current_limit.window_start
        end,
        request_count = case
          when current_limit.window_start
            <= now() - interval '1 hour' then 1
          else current_limit.request_count + 1
        end
  returning request_count into v_request_count;

  return v_request_count <= 20;
end;
$$;

revoke all on function public.consume_herbal_assistant_rate_limit(text)
  from public, anon, authenticated;
grant execute on function public.consume_herbal_assistant_rate_limit(text)
  to service_role;
