---
# qou-cr35
$schema: bean/1.0.0
title: "Post-refactor full v4.35.0 cache rebuild across litlfred/qou, litlfred/mathlib4 (MathlibContrib), and satellite Lean packages"
status: todo
type: task
priority: high
parent: qou-5vkl
blocked_by:
  - qou-mvsp
  - qou-tcvs
created_at: 2026-12-29T23:18:09Z
updated_at: 2026-12-30T00:46:00Z
---

## Owner Directive (2026-12-29)
Once the in-flight Lean (`qou-tcvs` `MathlibContrib` migration) and paper (`qou-mvsp` multi-volume split) refactors stabilize on `main`, rebuild **all** `v4.35.0` caches across `litlfred/qou`, `litlfred/mathlib4`, and pinned satellite packages.

## Full Cache Rebuild Checklist (Execute Once `qou-mvsp` + `qou-tcvs` Stabilize)
1. **`litlfred/mathlib4` (`MathlibContrib` + `Mathlib` `v4.35.0`):**
   - Repin `litlfred/qou` root + paper `lakefile.toml` / `lake-manifest.json` to the settled `litlfred/mathlib4` commit.
   - Build & seed prebuilt `v4.35.0` `.olean` cache for `MathlibContrib` (and trigger `litlfred/mathlib4` cache workflow / seed `cat/folio-assistant-sci/lake-cache/mathlib-contrib-v4-35-0` so `scripts/lean-mathlib-contrib-direct.sh` restores in seconds instead of compiling `1,000+` modules from source).
2. **`litlfred/qou` Orphan `lake-cache` Family (`.github/workflows/lake-cache-refresh.yml` + `.github/lake-packages.json`):**
   - Audit `.github/lake-packages.json` against all post-refactor `folio/*/lean` packages (`mathlib` workspace root incl. `CombinatorialGames` + `schoenflies-lean` + `MathlibContrib`, `qou` incl. `ElectricalNetworks`, `ugb`, `leitner2005`, `folio/lean-electrical-networks` if standalone).
   - Seed clean, uniformly traced `cat/folio-assistant-sci/lake-cache/{mathlib,qou,ugb,leitner2005}-v4-35-0` + `qou-v4-35-0-lean-direct-refresh` (with `.srcsha` stamps) and verify `scripts/lean-cache-restore.sh` restores both mathlib and paper oleans cleanly.
   - Refresh `cat/folio-assistant-sci/lean-docs` (`qou-docgen4-v4-35-0`) and run `lean-validation-sync.py --write` (`qou-c69j`).
3. **Satellite & Compute/Render Caches:**
   - Verify `litlfred/schoenflies-lean` (`lean_action_ci.yml`) on settled `v4.35.0` pin and refresh any stale `cat/qou/trace-cache` / LaTeX volume build caches post-`qou-mvsp`.
