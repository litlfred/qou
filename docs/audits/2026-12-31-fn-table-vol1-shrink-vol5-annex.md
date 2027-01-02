# F & N Table Refactor: Volume 1 Introduction Shrink & Clean Volume 5 Archival Register

**Date:** 2026-12-31
**Owner Directive:** Option A — Shrink Volume 1's `intro-named-choices.md` to ~1,500 words (active assumptions, identifications/conventions, and the five irreducible open roots only), and move the full archival register (47 retired `N`-anchors, `F1–F49` sector premises, derived-given table, and cited literature premises) into Volume 5 Annex C, cleaned of Lean/Mathlib identifiers and internal drafting jargon while preserving 100% of anchors.

## Size & Structure Reduction (Volume 1 vs. Volume 5)

| File | Metric | Before (`origin/main`) | After | Change |
|---|---|---:|---:|---:|
| `folio/meqou-foundations/introduction/intro-named-choices.md` (Vol 1) | Lines | 174 | **44** | `-74.7%` |
| `folio/meqou-foundations/introduction/intro-named-choices.md` (Vol 1) | Words | 20,465 | **1,671** | **`-91.8%` (12.2× smaller)** |
| `folio/meqou-foundations/introduction/intro-named-choices.md` (Vol 1) | Bytes | 159,149 (155.4 KB) | **14,669 (14.3 KB)** | **`-90.8%` (10.8× smaller)** |
| `folio/meqou-annexes/appendix-standard-model/appendix-named-choices-archive.md` (Vol 5) | Lines / Words / Bytes | *(new)* | 147 / 16,112 / 130,539 | Full archival register, scrubbed to 0 voice leaks |

## Architecture Summary

1. **Volume 1 (`folio/meqou-foundations/introduction/intro-named-choices.{md,ts,jsonld}`):**
   - Crisp opening framing: three calibrations $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$, Standard Model axioms S0–S2, **12 active choices**, 7 uncounted identifications/conventions, 3 top-level open choices (`N18`, `N28`, `N47`), and a direct link to the Volume 5 archive.
   - **Active Assumptions Table (12 rows):** `:defterm[Nxx]{#named-choice-nxx}` for `N71, N5, N69, N18, N20, N64, N73, N28, N47, N43, N44, N48`, each condensed to 1–3 timeless mathematical sentences with zero `"Reopened"`, `"Former closure"`, raw Lean identifiers, or `CAL-2` / arm jargon.
   - **Physical Identifications & Conventions Table (7 rows):** `N26, N12, N72, N74` (`(identification)`) and `N32, N37, N45` (`(convention)`), preserving full compatibility with `scripts/named-choices-ratchet.py --check` (`12 counted, 19 active IDs`, baseline unchanged).
   - **Five Irreducible Open Roots Table (5 rows):** Roots 1–5 (Action-Sector Identification, Analytic Gauge & Strong-Coupling Dynamics, Substrate Normalizations, Interacting Nuclear Many-Body Limit, Analytic Continuation & Dispersion).
   - `intro-named-choices.{ts,jsonld}` updated to declare the 19 active IDs in `defines` and `["hales2017"]` in `cites` while keeping all historical `authorNotes` intact.

2. **Volume 5 (`folio/meqou-annexes/appendix-standard-model/appendix-named-choices-archive.{md,ts,jsonld}`):**
   - Registered at the end of `sec:sm-open-problems` in `appendix-standard-model.ts` (`label: "rem:appendix-named-choices-archive"`).
   - Houses all **47 retired `:defterm[Nxx]{#named-choice-nxx}` anchors**, the complete **`F1–F49` sector-premise register**, the **28-row derived-given table**, and the **6 cited literature premises** (`16` bibliography entries registered in `cites`).
   - Scrubbed of raw `QOU.*`/`Mathlib.*` Lean names, `.lean`/`.py`/`.json` paths, `CAL-1..3`, `Stage T*`, `audit`/`ledger`/`quarantine`/`scorecard`/`arm` jargon, and first/second-person pronouns (`0` `L1/L2/L3/L5` hits in `voice-leak-audit.ts`, `0` unbalanced `$` delimiters).

3. **Zero-Broken-Link Cross-Volume Migration:**
   - Updated **40** files across all 5 `folio/meqou-*` volumes (`96` retired-anchor links) so every retired `named-choice-nXX` reference resolves to `#meqou-annexes:named-choice-nXX` (or local `#named-choice-nXX` within Volume 5).
   - Also repaired 1 pre-existing missing-prefix link (`rem-mtower-radial-trace-log-premise.md:7`, `#named-choice-n18` → `#meqou-foundations:named-choice-n18`).
   - Verified across all 5 volumes: **66 unique `named-choice-n*` `:defterm` definitions (`0` duplicates)**, **0 broken `#named-choice-n*` links**, **0 unresolved local links in Volume 1 intro (`61/61`) or Volume 5 archive (`166/166`)**.

## Verification Gates

- `scripts/named-choices-ratchet.py --check`: **PASS** (`12 counted, 19 active IDs`, baseline 19 unchanged)
- `bun` `folio/pipeline/voice-leak-audit.ts` (`scanText`): **`0` hits** on `intro-named-choices.md`, **`0` hits** on `appendix-named-choices-archive.md`
- `scripts/fsh-guts-deletion-guard.py --base origin/main`: **PASS** (`0` deletions)
- `scripts/check-ts-string-escapes.py --base origin/main`: **PASS**
- `scripts/kg-dangling-edges.py`: **PASS** (`0` dangling edges)
- `scripts/check-citation-keys.py --strict`: **PASS** (`0` unresolved citations in touched files)
- `scripts/chapter-intro-highlight-check.py` & `scripts/block-layout-check.py`: **PASS** (`0` new findings)
- `scripts/literature-first-check.py --base origin/main`: **PASS**

## Literature

- N. J. Higham, *Handbook of Writing for the Mathematical Sciences*, 3rd ed., SIAM, Philadelphia (2020) — separating concise front-matter assumption summaries from archival technical appendices in research monographs.
- P. R. Halmos, "How to Write Mathematics," *L'Enseignement Mathématique* **16** (1970), 123–152 — structural clarity and progressive disclosure in mathematical exposition.
- T. C. Hales et al., "A Formal Proof of the Kepler Conjecture," *Forum of Mathematics, Pi* **5** (2017), e2 — sphere-packing density benchmark cited in active choice N48.
- M. Jimbo, "A $q$-analogue of $U(\mathfrak{gl}(N+1))$, Hecke algebra, and the Yang--Baxter equation," *Lett. Math. Phys.* **11** (1986), 247–252 — Hecke-algebra foundation of the archived premises.
- V. F. R. Jones, "Hecke algebra representations of braid groups and link polynomials," *Ann. of Math.* **126** (1987), 335–388 — Ocneanu--Jones Markov trace premise preserved in the Volume 5 archive.
- H. Wenzl, "Hecke algebras of type $A_n$ and subfactors," *Invent. Math.* **92** (1988), 349–383 — braid/subfactor trace structure preserved in the Volume 5 archive.
