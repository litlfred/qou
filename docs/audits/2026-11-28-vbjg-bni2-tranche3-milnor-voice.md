# Tranche 3 Milnor-Voice, Branch-Jargon & De-Intensify Remediation (`qou-bni2`, `qou-vbjg` Tranche 3)

**Date:** 2026-11-28  
**Beans:** `Closes: qou-bni2`, `Refs: qou-vbjg`  
**Scope (12 Disjoint Directories, `792` `.md` Blocks):**
`lifting-and-descent/`, `fluid-dynamics/`, `stochastic-mechanics/`, `gravity-spacetime/`, `eightfold-way/`, `molecular-construction/`, `organic-chemistry/`, `q-geometric-langlands/`, `appendix-knot-periodic-table/`, `appendix-mass-binding-algorithms/`, `appendix-standard-model/`, `appendix-surreals/`.  
*(Fenced and untouched: `appendix-formalisation-notes/`, `authors-note/`, `braids-and-knots/`, Chapters 1–4, `main-base`'s 11 directories, `fluid-dynamics/helicity-physical.*`, and `lifting-and-descent/yekutieli-lifting-condition.*`.)*

---

## 1. Before / After Audit Counts Across the 12 Directories (`792` `.md` Blocks)

| Audit / Detector | Before | After | Notes |
|---|---:|---:|---|
| `paper-commentary-audit.ts` failing blocks (12 dirs) | `4` | **`0`** | Cleared `yekutieli-lifting.md` (`not yet formalised`), `eightfold-open-problems.md` (`bean qou-xtcl` + `owner ruling 2026-11-27`), `bring-conjugation-on-gm.md` (`GmAutomorphisms.lean, PR #9944`), and `tarski-sign-decision-depth.md` (`sorry-free`). |
| `voice-leak-audit.ts` non-advisory `L1` (`Lean` in prose, 12 dirs) | `3` | **`0`** | Cleared `strand-twist-datum-remark.md`, `surreal-appendix-intro.md`, and `tarski-sign-decision-depth.md` (plus hidden formalisation prose in `ns-regular-qou.md`). |
| `voice-leak-audit.ts` non-advisory `L2` (backticked Lean / block IDs, 12 dirs) | `35` | **`0`** | Replaced `29` backticked `` `prop:...` `` / `` `def:...` `` links across `16` `appendix-standard-model` blocks with readable prose titles, removed `GmAutomorphisms.lean`, `ChiralityIndependentOfCrossing`, `KoideTopologicalProtectionHypothesis`, and `SurrealBase` / `BirthdayField` / `SurrealField`. |
| `voice-leak-audit.ts` non-advisory `L3` (`we` / person leaks, 12 dirs) | `0` | **`0`** | Clean across all 12 directories. |
| `voice-leak-audit.ts` non-advisory `L4` (forward `#label` links, 12 dirs) | `6` | **`0`** | Cleared forward links in `flavoured-quantum-observable-universe.md`, `molecular-strand-partition-remark.md`, `molecular-assembly-projector-remark.md`, `h2-molecular-braid-remark.md`, `observable-mtc-braiding.md`, and `tm-general-form.md`. |
| `voice-leak-audit.ts` non-advisory `L5` (`Convention C` / `z_C`, 12 dirs) | `0` | **`0`** | Clean across all 12 directories. |
| Raw `prop:`/`def:`/`rem:`/`thm:`/`conj:` labels in `.md` prose (12 dirs) | `16` (`+2` `tm-*`) | **`0`** | Replaced all raw label link texts across `fluid-dynamics/`, `organic-chemistry/`, `appendix-mass-binding-algorithms/`, and `appendix-surreals/`. |
| Mechanical / raw-label / rhetorical / Lean `.ts` `title` fields (12 dirs) | `97` | **`0`** | Rewrote `6` rhetorical/Lean non-table titles and `91` mechanical `Table N from ...` / `Data table from ...` titles as concise Milnor noun phrases; regenerated `97` `.jsonld` nodes. |
| `qou-bni2` synonym-inflation & intensifier flood (`fluid-dynamics/` & `lifting-and-descent/`) | `19` blocks (`~125` sites) | **`0`** | Drained uniform adverb/synonym inflation across the NS-obstruction / Kummer / `root-of-unity-truncation` / `torus-ns-regular` cluster and companion blocks with zero mathematical or premise weakening. |
| Status-section headers / `⚠` / `↔` Unicode glitches (`C2` sidecar hits) | `6` | **`0`** | Replaced `## Status` / `## Epistemic status`, `> **Note.**` banner, `⚠` markers, `↔` arrows in link text, and inline `##` header concatenation. |
| Bare `"substrate"` prose occurrences (12 dirs) | `0` | **`0`** | `aether` used consistently throughout. |
| `link-defined-terms.py --count` (repo-wide) | `134` | **`134`** | Zero defined-term link regressions. |

---

## 2. Part 1 (`qou-bni2`) — Synonym-Inflation & Adverb-Flood Drain (`fluid-dynamics/` & `lifting-and-descent/`)

Applied the proposed de-intensified neutral Milnor-register rewrites recorded in `.qa.json` `trap-superlative` and `trap-nonspeakable` sidecar notes across `fluid-dynamics/` and `lifting-and-descent/`, preserving every mathematical statement, hypothesis, and equation unchanged:

1. **NS-obstruction / Kummer / torus-regularity cluster (`fluid-dynamics/`):**
   - `ns-kummer-specialisation.md`: replaced verb-substituted noun chains and intensifier adverbs (`isolate a valid QOU`, `projects cleanly`, `avoids zero`, `mathematically zeroes out only spanning`, `rigorously evades zero`, `isolates strictly to`, `permits exclusively`, `fundamentally persists squarely`, `governs unconditionally`, `rigorously avoids vanishing`) with direct mathematical predicates (`be a QOU`, `maps \kappa_0 to`, `is nonzero`, `vanishes only for`, `holds only for`, `persists`, `remains nonzero`).
   - `substrate-gm-torsion.md`: stripped `strictly avoid`, `rigidly ... stationed`, `rigid axiom ... dictates`, `strict torsion point`, `zeroes out`, `degenerates entirely`, `abruptly truncates`, `two absolute boundaries`, `cleanly occupies`, `definitively persists` into plain scheme- and cohomology-theoretic statements.
   - `torus-ns-regular.md` & `torus-ns-regular-table-data.md`: replaced `anchors at g = 1`, `behaves completely abelian`, `mechanically factor down`, `completely collapses`, `act entirely reducible`, `definitively rejecting QOU status` with direct statements on $\pi_1(\Sigma_1) = \mathbb{Z}^2$ and $\mathrm{U}(1)$ holonomy; qualified the table's knot row explicitly as `$(2, 2k+1)$ torus knots with $g(K) \leq g(\mathcal{S})$` (`$1$ ($T_{2,3}$) vs $4$ ($T_{2,3}, T_{2,5}, T_{2,7}, T_{2,9}$)`).
   - `ns-obstruction-intro.md`: rewrote bare `Remark: ...` / `Proposition: ...` title-as-subject chains (`trap-nonspeakable`) into readable prose sentences while keeping all `:refterm` directives intact.
   - `observable-mtc-braiding.md`: stripped `definitively non-trivial`, `strictly refuses to square cleanly`, `absolute hallmark`, `rigid absolute prerequisite`, `forcibly degenerates backward`, `safely isolates`, `rigidly mark`, `seamlessly labels`; simultaneously replaced raw `[def:hyperelliptic-quintic]` and cross-chapter forward link `#def:classical-limit-functor`.
   - Companion `fluid-dynamics/` blocks (`acoustic-gravitational-emergence.md`, `bn-mtc-action.md`, `braid-fluid.md`, `p1-spectral-sobolev-proof.md` [`super-exponentially` $\to$ `exponentially`], `q-turbulence-prediction.md`, `two-vortex-scattering-channels.md`, `vortex-reconnection.md`, `ns-regular-qou.md`, `substrate-line-bundle-base-not-fibre.md`).
2. **Prolongation & brane-tower cluster (`lifting-and-descent/`):**
   - `jet-prolongation-intro.md`, `jet-prolongation-su2.md`, `recursive-brane-tower-su2.md`: stripped de-hedging-sweep adverbs (`rely strictly`, `formally constructs`, `rigorously assembles`, `explicitly constructs`, `strictly obtains`, `explicitly contributes`, `explicitly caps`, `physically stabilizes`, `strictly repeat`, `identically generates`, `acts as`).

---

## 3. Part 2 (`qou-vbjg` Tranche 3) — Commentary, Voice Leaks, Raw Labels & `.ts` Titles Across All 12 Directories

1. **`paper-commentary-audit.ts` (`4 -> 0` failing blocks):**
   - `lifting-and-descent/yekutieli-lifting.md`: rewrote `**Formalisation status.** ... not yet formalised` as `**Group-level reduction.**`, stating the group-cohomology criterion and persistence induction directly without formalisation grading.
   - `eightfold-way/eightfold-open-problems.md`: removed `(owner ruling 2026-11-27)` and `(bean \`qou-xtcl\`)`.
   - `appendix-standard-model/bring-conjugation-on-gm.md`: removed `` (`GmAutomorphisms.lean`, PR #9944, on main) `` and replaced backticked proposition labels with prose link text.
   - `appendix-surreals/tarski-sign-decision-depth.md`: replaced `Every entry is a sorry-free Lean theorem over an arbitrary ordered field` with `Every entry holds unconditionally over an arbitrary ordered field`.
2. **`voice-leak-audit.ts` (`L1`, `L2`, `L3`, `L4`, `L5` -> `0` non-advisory hits across all 12 dirs):**
   - Removed remaining `Lean` / backticked typeclass leaks in `strand-twist-datum-remark.md`, `surreal-appendix-intro.md`, `strand-slot-separates-gen1.md`, and `sm-params-lepton-masses.md`.
   - Replaced all `29` backticked `[`prop:...`](...)` / `[`def:...`](...)` links across `16` `appendix-standard-model` blocks with readable mathematical link text.
   - Resolved all `6` `L4` reading-order forward links across `eightfold-way/`, `molecular-construction/`, `fluid-dynamics/`, and `appendix-mass-binding-algorithms/`.
3. **`.ts` `title` Remediation (`97` blocks + `97` regenerated `.jsonld` sidecars):**
   - Replaced `6` rhetorical / Lean-jargon titles (`ccg-cosimplicial-identities-remark.ts`, `ns-singularity-descartes-interpretation.ts`, `markov-closure-map-axiomatic.ts`, `phi-q-aj-machinery-identification-details.ts`, `benzene-threading-selection.ts`, `recursive-atom-knot-atlas-sdp-uniqueness-wiring.ts`) and `91` mechanical table-extraction placeholder titles (`Table N from ...` / `Data table from ...`) with concise, specific noun phrases.
