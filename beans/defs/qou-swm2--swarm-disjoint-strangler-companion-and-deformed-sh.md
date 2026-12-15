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
updated_at: 2026-12-15T17:35:00Z
parent: qou-swrm
related:
    - qou-sfms
    - qou-ho13
    - qou-2pls
---

Swarm handover work item under `qou-swrm` (`Milestone: Swarm management`), launched on owner directive 2026-12-15 17:25Z (*"restart swarm (update your KG skills). there is anotehr swarm manager running and that one has merge manager too. only mark PRs as ready for merge. review all new results come in. update siblings apporaches. drain milestone backlog away from current swarm mamanger"*).

## 1. Goal & Merge-Steward Protocol

- **Goal:** Drain high-leverage milestone backlogs (`qou-5vkl` `matrix-to-end` strangler, `qou-ifwe` `local-classical` strangler, `qou-lpep` companion-paper `result-completeness` final 12 items, and `qou-10v9` Stage-T2 `(β₂, β₄)` + heavy Otsuka deformed-shell diagnostic aligned with `docs/audits/2026-12-14-deformed-shell-energy-plan.md`) on 4 hardware-throttled local worktrees (`LEAN_NUM_THREADS=1`, `--jobs 1`, `nice -n 15`), strictly **disjoint** from active peer swarm `qou-sfms`.
- **Merge-Steward Rule (STRICT):** **ZERO self-merges (`gh pr merge` forbidden).** Open draft PRs (`isDraft: true`) with linked intake/tracking issue, run `bash scripts/kg-update-check.sh --check` (`KG-UPDATE: PASS`), `python3 scripts/strangler-ratchet-diff.py`, and domain preflights, then **mark Ready for review (`isDraft: false`)** with `KG-UPDATE: PASS`, `Preview: yes|no`, and `ready: <full head sha>` comment for the active Merge Steward.

## 2. Peers (`qou-swrm` Rule 5)

- **Active Peer 1 (`qou-sfms`):** *"Swarm: drain the milestone backlogs (2026-12-14)"* + active Merge Steward (*"Take over the swarm from the handover"*).
- **Active Peer 2 (`qou-ho13`):** *"Handover: QOU swarm state"*.
- **Explicit Exclusion Zones (Owned by `qou-sfms` / Open PRs `#14108..#14944` — OFF-LIMITS to `qou-swm2`):**
  1. `HeckeTemperleyLieb.*` and `Hecke` presentation/cell-module/character consolidation (`#14616`, `#14817`, `#14825`, `#14858`, `#14876`, `#14925`).
  2. Hyperbolic 3-space Poincaré polyhedron library `P1..P5` (`#14409`, `#14426`, `#14921`, `#14934`).
  3. Typed conjecture carriers `C1..C7` / Slice-04 cited-result formalisations (`#14904`, `#14918`).
  4. Production `ACCURACY.md` / `generate-accuracy-scorecard.py` / `arm_4` / `B_pp` / site-sum Coulomb / `T13` folded-Yukawa wiring (`#14430`, `#14935`, `qou-t1n8`).
  5. Twisted Dirac / Bohr-Zeeman / Helium / Lamb / `H_2^+` / Compton atomic lanes (`#14740`..`#14834`, `#14944`).
  6. Main-paper rendering / whiskering / layout / named-choices prose sweeps (`#14844`, `#14882`, `#14897`, `#14911`, `#14915`).

## 3. Active Sibling Roster (`<= 4` Heavy Workers, Dec-14 `index.lock.json` KG Mounts Synced)

| Slot | Worktree | Milestone | Disjoint Scope & Updated Post-Dec-15 Approach |
|---|---|---|---|
| **W1 (`c7db6e73`)** | `ws12-pr9180` | `qou-5vkl` (`matrix-to-end`) | Top reachable non-`MathlibExt`/non-`HeckeTemperleyLieb` `strangler-rank.py matrix` shard: `QOU.BraidsAndKnots.FuchsianFormal` (`downstream=220, weight=18`) + `QOU.Core.UnitSphereInversion` (`downstream=100, weight=2`) -> `Module.End R M` / `Monoid` + `matrix-use-ratchet.py --shrink`. |
| **W2 (`07f1ab4f`)** | `ws1-precision` | `qou-ifwe` (`local-classical`) | Top reachable non-`HeckeTemperleyLieb` `strangler-rank.py classical` shards: `QOU.Transcendental.MathlibExt.RootsOfUnityProduct` (`downstream=262, weight=3`), `QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint` (`downstream=256, weight=3`), `KZHolonomy.{LinearODE,FlatTransport}` (`downstream=223,222`) + `local-classical-ratchet.py --shrink`. |
| **W3 (`42024de5`)** | `ws17-oa-exp-tangent` | `qou-lpep` / `qou-5vkl` (`result-completeness`) | Companion-paper final `result-completeness` drain (`12` of the last `14` items in repo, `0` touches in `folio/quantum-observable-universe/`): `unital-groebner-bases` (`s-polynomial-decomposition`, `buchberger`), `leitner2005-formal-groups` (`8` items), `speculative-open-problems` (`2` items) + `result-completeness-ratchet.py --update`. |
| **W4 (`c3211a7b`)** | `ws16-stalled-prs` | `qou-10v9` / `qou-5vkl` (Nuclear Stage-T2 + diagnostic) | Updated to align with `docs/audits/2026-12-14-deformed-shell-energy-plan.md` & `qou-oyde`: Stage-T2 `QOU.Nuclear.HexadecapoleAndHeavyMonopoleQAlpha` (`0 ℝ/ℂ`, `0 Matrix`, `0 classical`, proving `(β₂, β₄)` deformed-shape evaluation ≠ `exp(-θ²)` spherical damping + heavy Otsuka sum rule) + `mp.dps = 85` `atomic_write_json` diagnostic probe comparing deformed-shape `(β₂, β₄)` vs `exp(-θ²)` across `Pb Q_α (N=108..122)`, `150..209`, `1,051 Q_α`, `2,548 B`, `1,013 Q_β` (**unwired** — `0` touches to `ACCURACY.md`). |

## 4. Heartbeat Log (30-min cadence)

- `2026-12-15T17:35:00Z`: Swarm `qou-swm2` created under `qou-swrm`; Dec-14 `index.lock.json` KG layers mounted (`KG-UPDATE: PASS` on `5,296` nodes); peer check completed against `qou-sfms` and `qou-ho13`; dispatching W1–W4 on 100% disjoint milestone shards.
