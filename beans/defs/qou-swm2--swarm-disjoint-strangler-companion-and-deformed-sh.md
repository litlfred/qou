---
# qou-swm2
$schema: bean/1.0.0
title: 'Swarm: disjoint strangler, companion-paper completeness & deformed-shell nuclear drain (2026-12-15)'
status: in-progress
type: task
priority: high
tags:
    - swarm
    - swarm-management
    - strangler
created_at: 2026-12-15T17:35:00Z
updated_at: 2026-12-15T20:27:00Z
parent: qou-swrm
related:
    - qou-sfms
    - qou-ho13
    - qou-2pls
---

Swarm handover work item under `qou-swrm` (`Milestone: Swarm management`), launched on owner directive 2026-12-15 17:25Z (*"restart swarm (update your KG skills). there is anotehr swarm manager running and that one has merge manager too. only mark PRs as ready for merge. review all new results come in. update siblings apporaches. drain milestone backlog away from current swarm mamanger"*; *"also check disk utilization"*; *"6-8 child siblngs. probably. depends on load"*).

## 1. Goal, Hardware Sizing & Merge-Steward Protocol

- **Goal:** Drain 7 strictly disjoint milestone backlogs (`qou-5vkl` `matrix-to-end`, `qou-ifwe` `local-classical`, `qou-lpep` `result-completeness`, `qou-10v9` Stage-T2 `(β₂, β₄)` + heavy Otsuka deformed-shell unwired diagnostic per `docs/audits/2026-12-14-deformed-shell-energy-plan.md`, `qou-tnz0` `transcendental-per-theorem`, `qou-ifwe` `base-ring`, and `qou-5vkl` `no-orphan-lean`) across **7 balanced child siblings** (`4` Lean compilers capped at `--jobs 1`, `LEAN_NUM_THREADS=1`, `nice -n 15` + `3` lightweight KG/audit/compute workers) on `8` cores / `24 GB` RAM, strictly **disjoint** from active peer swarm `qou-sfms` and from each other (including separate ratchet baseline JSON files).
- **Disk Utilization Guard (CRITICAL — `/` at `927 GB` capacity, `~5–7 GB` free):**
  - Reclaimed 26 orphaned Dec 9–10 `lean-content-sweep` `$TMPDIR/tmp.*` shadow trees, `/private/tmp/w9p4-shadow`, and duplicate `ws4-mathlib-infra/fsh-guts`; all KG mounts (`bootstrap*`, `cat-harness*`, `folio-assistant-*`, `node_modules`) use macOS BSD `/bin/cp -cR` APFS copy-on-write clones (`0` physical disk blocks) and shared symlinked `.lake`.
  - Every sibling MUST check `df -h /` before compiling, use `< 50 MB` per-file `/tmp/lean-ovl-<slot>` deleted immediately after verify, and NEVER copy `.lake` or run `lake build` / `git gc`.
- **Merge-Steward Rule (STRICT):** **ZERO self-merges (`gh pr merge` forbidden).** Open draft PRs (`isDraft: true`) with linked intake/tracking issue via `gh api` REST (body via file), run `bash scripts/kg-update-check.sh --check` (`KG-UPDATE: PASS`), `python3 scripts/strangler-ratchet-diff.py`, and domain preflights, then **mark non-math strangler/hygiene PRs Ready for review (`isDraft: false`)** with `KG-UPDATE: PASS`, `Preview: yes|no`, and `ready: <full head sha>` comment for the active Merge Steward. Keep W4's deformed-shell measurement PR in **Draft** (or branch-only) pending an owner decision card per `2026-12-14-deformed-shell-energy-plan.md` §5 and `ask-owner-before-changing.md`.

## 2. Peers (`qou-swrm` Rule 5)

- **Active Peer 1 (`qou-sfms`):** *"Swarm: drain the milestone backlogs (2026-12-14)"* + active Merge Steward (*"Take over the swarm from the handover"*).
- **Active Peer 2 (`qou-ho13`):** *"Handover: QOU swarm state"*.
- **Explicit Exclusion Zones (Owned by `qou-sfms` / Open PRs `#14108..#14945` — OFF-LIMITS to `qou-swm2`):**
  1. `HeckeTemperleyLieb.*` and `Hecke` presentation/cell-module/character consolidation (`#14616`, `#14817`, `#14825`, `#14858`, `#14876`, `#14925`).
  2. Hyperbolic 3-space Poincaré polyhedron library `P1..P5` (`#14409`, `#14426`, `#14921`, `#14934`).
  3. Typed conjecture carriers `C1..C7` / Slice-04 cited-result formalisations (`#14904`, `#14918`).
  4. Production `ACCURACY.md` / `generate-accuracy-scorecard.py` / `arm_4` / `B_pp` / site-sum Coulomb / `T13` folded-Yukawa wiring (`#14430`, `#14935`, `qou-t1n8`).
  5. Twisted Dirac / Bohr-Zeeman / Helium / Lamb / `H_2^+` / Compton atomic lanes (`#14740`..`#14834`, `#14944`).
  6. Main-paper rendering / whiskering / layout / named-choices prose sweeps (`#14844`, `#14882`, `#14897`, `#14911`, `#14915`) and `muon-q0` producer migration (`qou-1c4y`).

## 3. Active 7-Sibling Roster (Dec-14 `index.lock.json` KG Mounts Synced via APFS Clone)

| Slot | Worktree & Branch | Milestone & Baseline Owned | Disjoint Scope & Updated Post-Dec-15 Approach |
|---|---|---|---|
| **W1 (`c7db6e73`)** [Lean 1] | `ws12-pr9180` (`claude/matrix-to-end-fuchsian-formal-2026-12-15`) | `qou-5vkl` (`matrix-use-baseline.json`) | `QOU.BraidsAndKnots.FuchsianFormal` (`downstream=220, w=18`) + `QOU.Core.UnitSphereInversion` (`downstream=100, w=2`) -> `Module.End R M` / `Monoid` + `matrix-use-ratchet.py --shrink`. |
| **W2 (`07f1ab4f`)** [Lean 2] | `ws1-precision` (`claude/local-classical-roots-kashaev-kz-2026-12-15`) | `qou-ifwe` (`local-classical-baseline.json`) | `QOU.Transcendental.MathlibExt.RootsOfUnityProduct` (`262, w=3`), `KashaevProdEndpoint` (`256, w=3`), `KZHolonomy.{LinearODE,FlatTransport}` (`223, 222`) -> constructive `[DecidableEq]` + `local-classical-ratchet.py --shrink`. |
| **W3 (`42024de5`)** [Light KG 1] | `ws17-oa-exp-tangent` (`claude/companion-papers-result-completeness-2026-12-15`) | `qou-lpep` (`result-completeness-baseline.json`) | Final 12 companion-paper `result-completeness` items (`unital-groebner-bases`, `leitner2005-formal-groups` with `tracking: ["qou-xxxx"]` beans per `2026-12-11` rule, `speculative-open-problems`) + check 2 `frobenius-*` `agreement` items if unowned + `result-completeness-ratchet.py --update`. |
| **W4 (`c3211a7b`)** [Light Compute 2] | `ws16-stalled-prs` (`claude/deformed-shell-hexadecapole-otsuka-2026-12-15`) | `qou-10v9` (Unwired Plan Steps 2 & 3; **Draft/Card**) | `QOU.Nuclear.HexadecapoleAndHeavyMonopoleQAlpha` (`[CommRing R]`, `0 ℝ/ℂ`, `0 Matrix`, `0 classical`, proving deformed `(β₂, β₄)` evaluation ≠ `exp(-θ²)`) + `mp.dps = 85` `atomic_write_json` unwired probe (`Pb Q_α N=108..122`, `Z=82`, `150..209`, `1,051 Q_α`, `2,548 B`, `1,013 Q_β`); **do NOT mark math PR ready without owner card**. |
| **W5 (new `self`)** [Lean 3] | `ws3-l2-physics` (`claude/transcendental-per-theorem-clausen-qclt-2026-12-15`) | `qou-tnz0` (`transcendental-per-theorem-baseline.json`) | Hoist algebraic lemmas from top self-contained `QOU/Transcendental/` debt modules outside `Dirac/Hyperbolic/Bring` (e.g. `Clausen.lean` / `QClt*`) to `QOU/Core/` over `[CommRing R]` with `export` aliases + `Archimedean step:` docstring + `transcendental-per-theorem-audit.py --shrink`. |
| **W6 (new `self`)** [Lean 4] | `ws6-exposition-pdf` (`claude/base-ring-commring-strangler-2026-12-15`) | `qou-ifwe` (`base-ring-baseline.json`) | Weaken `[Field ...]` / `[DivisionRing ...]` / `field_simp` to `[CommRing R]` + `Rˣ` / cleared denominators on 3–5 non-`HeckeTemperleyLieb` algebraic Lean modules (`0` paper `.md` edits) + `base-ring-audit.py --shrink`. |
| **W7 (new `self`)** [Light KG 3] | `ws2-bridge-hecke` (`claude/no-orphan-lean-drain-2026-12-15`) | `qou-5vkl` (`scripts/no-orphan-lean-baseline.json`) | Audit and retire dead/superseded block `.lean` orphans from the 6-item `scripts/no-orphan-lean-baseline.json` via `scripts/retire-to-fsh-guts.sh` (`fsh-guts-recycle-bin.md` — never bare `git rm`) and shrink `scripts/no-orphan-lean-baseline.json`. |

## 4. Heartbeat Log (30-min cadence)

- `2026-12-15T17:35:00Z`: Swarm `qou-swm2` created under `qou-swrm`; Dec-14 `index.lock.json` KG layers mounted (`KG-UPDATE: PASS` on `5,296` nodes); peer check completed against `qou-sfms` and `qou-ho13`.
- `2026-12-15T17:44:00Z`: Reclaimed 26 orphaned Dec 9–10 `$TMPDIR/tmp.*` Lean shadow dirs + `/private/tmp/w9p4-shadow` + duplicate `ws4/fsh-guts`; scaled to 7 balanced child siblings (`4` Lean + `3` lightweight KG/compute) across `ws12`, `ws1`, `ws17`, `ws16`, `ws3`, `ws6`, `ws2`; 25-min heartbeat cron armed.
- `2026-12-15T18:02:00Z`: Heartbeat #1 — `/` disk free up to `11 GB`; peer check vs `qou-sfms` clean (`0` overlap); W7 (`no-orphan-lean` `6 -> 0`, issue `#14957`) running final gates; W1 (`17` modules compiling), W2 (`9` modules + `8` callers compiling), W3 (`5` files modified), W4 (`ws16`), W5 (`ws3`), W6 (`6` files modified) all actively progressing.
- `2026-12-15T18:12:00Z`: Heartbeat #2 — `/` disk free up to `13 GB`; PR `#14970` (`result-completeness` `14 -> 6`, W3) and PR `#14972` (`matrix-to-end` `FuchsianFormal` + `UnitSphereInversion` + `HyperbolicVolumeInversion`, W1) opened and running final ready handoff; W6 (`base-ring`) and W7 (`no-orphan-lean` `6 -> 0`, `#14957`) opening PRs now; load avg spiked to `28.3` during simultaneous `strangler-ratchet-diff.py` runs, so throttling Wave-2 concurrency to `6` staggered siblings (`<= 3` Lean + `<= 3` lightweight).
- `2026-12-15T18:37:00Z`: Heartbeat #3 — `/` disk free `12 GB`, 1-min load avg down to `9.82` under 6-sibling throttle (`W6` idle). Wave-1 PRs `#14970` (`result-completeness` `14 -> 6`), `#14972` (`matrix-to-end` `-4` files / `-34` tokens), `#14973` (`no-orphan-lean` `6 -> 0`), and `#14974` (`base-ring` `-6` files / `-26` markers) all marked Ready (`draft: false`, `ready: <sha>`) in Merge Steward queue; Wave-2 PR `#14987` (`qou-oyde` `truncating-open-import` `1 -> 0`, W7) open and running final ready gates; W2 (`local-classical` `#14975` committed), W3 (`pre-transcription` `T3 -> T2`), W4 (deformed-shell 85-dps measurement write-up), W5 (`transcendental-per-theorem`), and W1 (`coev-routing`) active with `0` peer overlap vs `qou-sfms`.
- `2026-12-15T19:02:00Z`: Heartbeat #4 — `/` disk free `12 GB`, load avg `12.21`. **8 Ready PRs (`draft: false`, `ready: <sha>`, all `MERGEABLE`)** now queued for Merge Steward: `#14970` (`result-completeness` `14 -> 6`), `#14972` (`matrix-to-end` `-4` files), `#14973` (`no-orphan-lean` `6 -> 0` emptied!), `#14974` (`base-ring` `-6` files), `#14987` (`qou-oyde` `truncating-open-import` `1 -> 0` emptied! bean `qou-oyde` completed), `#14993` (`pre-transcription` `T3 -> T2` `1,499 -> 1,488`), `#14998` (`local-classical` `-10` files / `-28` uses), and `#15004` (`transcendental-per-theorem` `4,866 -> 4,840`, `32` theorems hoisted to `Core`). Active Wave-2/3 workers (`5` running, `0` overlap vs `qou-sfms`): W1 (`coev-routing`), W2 (`mpf-json-encoder` `qou-lz8f`), W3 (`mpf-import-time-dps` `qou-j6gb`), W4 (`85-dps` deformed-shell Plan Steps 2 & 3 branch-only report), W5 (`f64-cast` `qou-f64g`).
- `2026-12-15T19:12:00Z`: Heartbeat #5 — `/` disk free `12 GB`, `#15002` merged on `main` (unblocking Merge Steward gate for our **9 Ready PRs** `#14970`, `#14972`, `#14973`, `#14974`, `#14987`, `#14993`, `#14998`, `#15004`, `#15006` [`coev-routing` `29 -> 23`]). Active 6-sibling Wave-2/3 roster (`0` overlap vs `qou-sfms`): W2 (`mpf-json-encoder` `qou-lz8f`), W3 (`mpf-import-time-dps` `qou-j6gb`), W4 (`85-dps` deformed-shell Plan Steps 2 & 3 committed `5a8fe56b109`, running final gates), W5 (`f64-cast` `qou-f64g`), W6 (`codata-truncation` `qou-psjm`), W7 (`saddle-exactness` `82 -> 62` files committed `4a8162719f5`, opening PR).
- `2026-12-15T19:29:00Z`: Heartbeat #6 — `/` disk free `11 GB`; **9 Ready PRs (`#14970`, `#14972`, `#14973`, `#14974`, `#14987`, `#14993`, `#14998`, `#15004`, `#15006`, all `MERGEABLE`)** + **2 new Wave-3 Draft PRs running final ready checks (`#15008` `saddle-exactness` `82 -> 62` files, W7; `#15011` `mpf-import-time-dps` `91 -> 1` files & `literal 185 -> 0`!, W3)**, with W2 (`mpf-json-encoder`), W5 (`f64-cast`), and W6 (`codata-truncation`) continuing. W4 pushed unwired branch `claude/deformed-shell-hexadecapole-otsuka-2026-12-15 @ 58df7d437c01` (`HexadecapoleAndHeavyMonopoleQAlpha.lean` + `85-dps` 8-arm Plan §4 benchmark) with `0` PR opened per `2026-12-14-deformed-shell-energy-plan.md` §5; presenting 6-part decision card to owner.
- `2026-12-15T19:56:00Z`: Heartbeat #7 — `/` disk free `14 GB`; **13 Ready PRs delivered** (`#14970` `MERGED` + `12` `OPEN` `MERGEABLE` Ready PRs in Merge Steward queue: `#14972`, `#14973`, `#14974`, `#14987`, `#14993`, `#14998`, `#15004`, `#15006`, `#15008` [`saddle-exactness` `82 -> 62`], `#15011` [`mpf-import-time-dps` `91 -> 1` files / `literal 185 -> 0`], `#15017` [`mpf-json-encoder` `785 -> 623` files], and `#15027` [owner-approved Option-1 unwired `HexadecapoleAndHeavyMonopoleQAlpha.lean` + `85-dps` 8-arm diagnostic]). Active `5`-sibling load-balanced roster (`load = 27.1` on `8` cores): W1 (owner-approved Option-2 `DeformedShellQuadrupole.βstar_min` variational floor production wiring), W2 (bean `qou-dsh3` FCC lattice Otsuka & two-sided `(β₂, β₄)` QOU derivation, branch-only), W5 (`f64-cast` `qou-f64g`), W6 (`codata-truncation` `qou-psjm`), W7 (`nonexact-compute` `qou-sdx0`).
