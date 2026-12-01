-- WRAD2 retired 2026-12-01. Stops its pg_cron jobs. Run once in the Supabase
-- SQL editor. Leaves the tables, the Vault token (github_pat) and the
-- discord-feedback edge function in place for reuse.
select cron.unschedule(jobname) from cron.job
  where jobname in ('league-nightly-trigger', 'wrad2-release-deploy', 'wrad2-release-deploy-retry', 'wrad2-release-notes');
select jobname, schedule from cron.job order by jobname;
