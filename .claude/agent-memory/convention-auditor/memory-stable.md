# convention-auditor — memory stable

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## STABLE — the two q₀ layers, and the straddle hazard

- **Package layer** `tools/qou-substrate/.../constants.py` (`Q`, `q_at()`,
  `Q_50_DIGIT_STR`) is **proton-pinned**, `q₀ ≈ 1.1099785827513808`. This is
  the default for all new compute.
- **`computations/` layer** historically carries muon-q₀ witnesses;
  `computations/q-pinning-50-digit.witness.json` holds the muon value and is
  the **anchor-defining** witness (`witness._q0_value_for_anchor("muon")`
  reads it). These remain valid as recorded but are not the default to reach
  for.

**Never straddle.** Worked case: the μ₃ Fréchet probe took `y_λ` from the
then-muon-built cache while evaluating `χ_λ` at the proton `q₀` — an
11.54 ppb layer separation (the μ–p substrate tension itself), ~1e-7
relative. If you touch a producer consuming a muon-built cache, move the
*whole* quantity, not one input.

**Shape to watch for:** a cached-witness accessor that serves precomputed
data *when the caller's `q` matches the value the cache was built at* — that
gate is satisfied trivially when the caller passes the package constant, so
the boundary is crossed with no signal. Audit with
`computations/audits/cached_accessor_shape_audit.py`, which keys on
**provenance** and requires the gate to involve a caller argument; measured
live instances: **zero** (2 hits, both the dead historical function and its
generated mirror).

## STABLE — the re-pin migration is authorised, with four bought constraints

Owner, 2026-08-15: *"we want proton unless for an explicit reason (like
comparison on proton vs muon results). otherwise pin proton"* / *"fix all,
even if not visible."* Scope: bean `qou-1c4y`.

**Read `q0-pin-migration.md` in this directory before running any of it.** The
first attempt broke `main` for **208 producers** (`qou-m9xp`), and the four
constraints that came out of it are not optional: never re-pin the
anchor-DEFINING witness; the muon anchor keeps its definition; a comparison
producer needs both pins via a per-process override; and the manifest
reclassification and the witnesses it re-pins are **one change**. That file
also records why "empty `ideal_muon` in the manifest" is a disabling rather
than a migration, and the producers that refuse a proton run by design.

## BASELINE — re-measure, do not quote

Every number below is a *method*. `AGENTS.md`'s own table of these moved on
every re-measurement, in both directions.

| what | command | last seen | when |
|---|---|---|---|
| `.py` C by shape | `python3 scripts/convention-c-producer-audit.py` (`--list` for sites; 2.5 min) | 13 actionable (6 `qou-cds1` registry rows, 6 named comparisons, 1 `qbeta_ck_cache`) + 113 deliberate | 2026-09-06 |
| `.py` C by value | `python3 scripts/convention-c-value-audit.py --all` (23 s) | 137 confirmed / 137 ledger-adjudicated / **0 BLOCKING** / 0 UNRESOLVED; 509 D. Was 26 BLOCKING on the same HEAD before `qou-htsi` | 2026-09-06 |
| `.lean` C defs | `python3 scripts/lean-markov-convention-audit.py` (7 s) | 23 defs, 0 actionable / 23 deliberate; 50 D. Was 24 / 3 actionable before the row-37 guard + two docstrings | 2026-09-06 |
| `markovZ*` family | that script **and** `grep -rn 'def markovZ'` — they disagree, see below | bare `markovZ` **10, all D**; `markovZD` 3; `cosKernel` 1; `markovZc` **gone**. `markovZC`: audit says **2**, grep says **3** | 2026-08-29 (post-#6015) |

`markovZC` 2-vs-3 is live and unexplained: grep finds three (all genuinely C),
the audit lists two; it predates #6015, so detector scope, not regression.
**Quote both with their method**; do not silently prefer one.
| muon-fingerprint witnesses | see the prefix note below | 477 | 2026-08-26 |

**State the METHOD when quoting the muon count.** Three different values are
all called "the muon q₀" — the frozen pin `1.1099785955573347…`, and the
lepton-tower derivation at CODATA 2018 and 2022 — diverging at the **13th**
significant digit, so the prefix length silently selects which you counted:
`1.109978595` (10 digits, all three) gave 477; the full literal (canonical
pin only) gave 149. Both measured 2026-08-26 with
`computations/audits/muon_pin_three_values_probe.py`. Quoting the wrong one
makes the migration look ~3× more complete than it is.

---
