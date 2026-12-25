# corpus-grepper — memory stable

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## STABLE — refutation scoping

- **(a) scope-limited negative** — "this construction, *alone*, does not
  reproduce the numbers as-is." This is what a failed numerical probe
  actually shows. **Default to this phrasing.**
- **(b) structural exclusion** — "this ingredient cannot appear in any
  closure." Permitted only with a **proved invariant**: parity/sign, a
  dimension/orbit-count/degree bound, a Lean-proved impossibility, an
  entropy or precision bound. **Cite it.**

Two permanence principles that make most (b) claims wrong: a Lean-proved or
structurally-exact piece stays a correct contribution even while the total
is inaccurate; and a compositional/trace object is already many-body, so
"pairwise can't do it" against `1 − ∏ᵢ fᵢ` is a category error — the probe
measures the size of the missing higher term, it does not exclude the
factor.

Found an over-claimed (b)? Re-scope to (a). Do not delete the finding — the
numerical result stands, only the scope was wrong.

## Resolved topics — where the answer actually lives

A lookup table, consulted when a specific topic
comes up. In `resolved-topics.md` — read it before declaring any of
these open, and add a row whenever a sweep settles one.

- **Exchange-sensitive NON-trace invariant of the six-strand two-nucleon link
  for the T=0/T=1 ratio 33.7055?** → `resolved-topics.md` (2026-09-03). Open as
  a *class*; the **linking-data subclass is closed** scope-(b) (`lk` IS `I₃`,
  both channels at `I₃ = 0`); the exchange OPERATOR is closed three times over.

## BASELINE — re-measure, do not quote

| what | command | last seen | when |
|---|---|---|---|
| library size | `git ls-tree -r --name-only origin/main -- library/ \| cut -d/ -f2 \| sort -u \| wc -l` | **536 dirs** (was recorded 332 — that figure was low, not merely old) | 2026-08-30 |
| docs with `ocr/` | same, filtered to `/ocr/` | 25 dirs; 11 single-section; 10 of those <15 % sections/ocr bytes | 2026-08-30 |
| INDEX.md briefs | `wc -l library/INDEX.md` | 320 briefs, ~14k tokens | 2026-08 |
| duplicate works | ledger = `docs/audits/library-duplicate-ledger.json`; machine marks = `grep -rl duplicate_of library/*/sections/ \| cut -d/ -f2 \| sort -u \| wc -l` | **ledger 4** (hand-adjudicated DETECTOR MISSES only) vs **23 dirs** front-matter-marked. The old "19 works" conflated the two. | 2026-09-04 |

---
