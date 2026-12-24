# Eightfold Way Derivation-Gap Drain: Artin–Magnus $\bar{\mu}_{123}$ Writhe-Independence, Gluon Objective Dichotomy, & Freeze-Out Dichotomy (`qou-t0hl`, `qou-v5fp`, `qou-qhrw`, `qou-db6w`)

**Date:** `2026-12-16`  
**Epic:** `qou-8lxd` (*Eightfold Way / SM derived from QOU*)  
**Beans addressed:** `qou-t0hl`, `qou-v5fp`, `qou-qhrw`, `qou-db6w`  
**Tracking issue:** `#15258`  
**Anti-fit & local-patch discipline:** `NO FITTING, EXCEPT CAL-1/2/3` (`fitted_parameters = 0`, `selected = "none"`). Across the framework $q(x) > 1$ varies locally across spacetime patches; $q_0 = q_{\mathrm{at}}(95)$ enters strictly in the companion 85-dps witness as our local proton-pinned ambient patch benchmark (`q0Anchor = "proton"`).

---

## 1. Deliverables & Pre-Transcription Stage-`T2` Footprint

This tranche adds **four net-new files** (`0` edits to existing tracked files or baselines, `0` conflicts with sibling branches):

1. **Stage-`T2` Lean 4 proof module:**
   `folio/quantum-observable-universe/lean/QOU/EightfoldWay/WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.lean`
   - **Pre-transcription stage:** `Stage T2` (`t4_hits = 0`, `t3_hits = 0`).
   - **Base ring:** `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`.
   - **Axiom & strangler audit:** `0` `sorryAx`, `0` custom axioms, `0` `Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`, `0` `[Field]`, `0` `Classical`, `0` `noncomputable`, `0` `ℝ`/`ℂ`, `0` empirical literals, `0` global instances on provenance structures (Rule 13a).
2. **85-dps proton-pinned zero-fit verification probe:**
   `computations/eightfold_way/eightfold_writhe_gluon_freezeout_probe.py`
   - `WORK_DPS = 95`, `OUT_DPS = 85`, `q0Anchor = "proton"`, `selected = "none"`, `0` `float64` literals, `0` `nonexact-compute` hits.
3. **Committed 85-dps witness (`0` `SELF-stale` via two-commit stamp):**
   `computations/eightfold_way/eightfold-writhe-gluon-freezeout.witness.json`
4. **Audit report:**
   `docs/audits/2026-12-16-eightfold-writhe-gluon-freezeout.md`

---

## 2. Theorem-by-Theorem Summary & 85-dps Local Patch Benchmark Verification

### Section 1 — `qou-t0hl`: Computable Artin–Magnus $\bar{\mu}_{123}$ on `BraidWord` & Unconditional Writhe-Independence (`0` Assumed Hypotheses)

The 2026-10-10 triage of `qou-t0hl` identified two concrete blockers preventing `baryon_vacuum_separating` (`SecondCrossingInvariant.lean`) and `Y_not_factoring_through_writhe` (`ChiralFermionBraidWords.lean`) from closing unconditionally:
1. `BraidWord := List ℤ` and `FermionCharges` had no shared carrier type carrying both `writhe` and baryon/hypercharge invariants, and lacked an explicit `vacuum` braid object;
2. The topological Milnor triple-linking number $\bar{\mu}_{123}$ had **no computable definition on `BraidWord` anywhere in the Lean tree**, so `B borromean = 1` and `B gluonUnit = 0` remained assumed hypotheses.

In `WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.lean` (`section ArtinMagnusWritheIndependence`), we discharge both blockers completely on the single unified carrier `BraidWord := List ℤ`:

- **Artin $B_3 \to \mathrm{Aut}(F_3)$ & Pure Commutator Longitude (`artinBraid_relations_and_borromean_commutator`):**
  Defines `artinBraid : BraidWord → FreeWord3 → FreeWord3` with free cancellation `freeReduce`, verifies the braid relation $(\sigma_0\sigma_1\sigma_0)(x_i) = (\sigma_1\sigma_0\sigma_1)(x_i)$ and generator inversion $(\sigma_k \sigma_k^{-1})(x_i) = x_i$ for $i \in \{1, 2, 3\}$, and proves that under `borromean = [1, -2, 1, -2, 1, -2]` ($(\sigma_0 \sigma_1^{-1})^3$),
  $$x_2 \longmapsto [x_1, x_3]\, x_2\, [x_1, x_3]^{-1} = [1, 3, -1, -3, 2, 3, 1, -3, -1]$$
  (pure commutator 2nd longitude $\ell_2 = [x_1, x_3]$), whereas `vacuumBraid = []` fixes $x_2 \mapsto [2]$ and `gluonUnit = [1, -2]` maps $x_2 \mapsto [1]$.
- **Truncated Noncommutative Magnus Jet Algebra (`MagnusJet3 R`, `mul_genJet_cancel`):**
  Constructs $R\langle X_1, X_2, X_3 \rangle / (X_1, X_2, X_3)^4$ (`40` flat ring coordinates, `0 Matrix`), proving $(1 + X_i)(1 - X_i + X_i^2 - X_i^3) = 1$ over every `[CommRing R]`.
- **Computable Milnor Triple-Linking & Unified Non-Strange Hypercharge (`magnusMuBar123`, `hyperchargeNonStrange`, `derived_writhe_and_magnusMuBar123_values`):**
  Defines `magnusMuBar123 β := d3(evalMagnusZ(β(x₂)))[0, 2, 1]` and `hyperchargeNonStrange β := magnusMuBar123 β - Int.sign (writhe β)` on `BraidWord`, proving by direct computation (`0` assumed hypotheses):

| Unified `BraidWord` State | Word | `cr` | `writhe` | Pairwise `d2 = 0` | `magnusMuBar123` ($B$) | `L = sign(w)` | `Y = B - L` |
|---|---|---:|---:|---|---:|---:|---:|
| `vacuumBraid` | `[]` | `0` | `0` | `true` | `0` | `0` | `0` |
| `gluonUnit` ($\sigma_0\sigma_1^{-1}$) | `[1, -2]` | `2` | `0` | `true` | `0` | `0` | `0` |
| `borromean` ($B_3 = (\sigma_0\sigma_1^{-1})^3$) | `[1, -2, 1, -2, 1, -2]` | `6` | `0` | `true` | `+1` | `0` | `+1` |
| `antiBorromean` ($B_3^{-1} = (\sigma_1\sigma_0^{-1})^3$) | `[2, -1, 2, -1, 2, -1]` | `6` | `0` | `true` | `-1` | `0` | `-1` |
| `hopf01` ($\sigma_0^2$, diquark) | `[1, 1]` | `2` | `+2` | `false` | `0` | `+1` | `-1` |
| `neutrino` ($\sigma_0$) | `[1]` | `1` | `+1` | `true` | `0` | `+1` | `-1` |
| `electron` ($\sigma_0^3$) | `[1, 1, 1]` | `3` | `+3` | `false` | `0` | `+1` | `-1` |

- **Unconditional Non-Factoring Closure (`equal_writhe_distinct_Y_forces_non_factoring`):**
  Proves with **zero assumed hypotheses** that `(borromean, vacuumBraid)` and `(borromean, gluonUnit)` have equal writhe `0` and distinct `magnusMuBar123` (`1 ≠ 0`) and `hyperchargeNonStrange` (`1 ≠ 0`), so neither `magnusMuBar123` nor `hyperchargeNonStrange` factors through `writhe` (`¬ ∃ f : ℤ → ℤ, ∀ β, I β = f (writhe β)`).

---

### Section 2 — `qou-v5fp`: Four Statements of the Gluon Operator & Exact Convention-D Trace Dichotomy

Bean `qou-v5fp` records that four historical/corpus statements of the 3-strand gluon selection rule (`min cr` vs `min |tr_M|` vs positive 3-strand connected vs chiral `γγ` power $V^m$) pick different operators (`selected = "none"`). In `section GluonOperatorObjectiveDichotomy`, we prove over `[CommRing R]` (`q * qi = 1`, `h = q - qi`, `d = q + qi`, live convention D $z_D = q^2 / d = q^3/(q^2 + 1)$) the exact $[2]_q^2$-cleared Markov trace table (`gluon_candidates_cleared_convD_traces`) and strict ordered-ring inequality (`gluon_candidates_strict_trace_ordering_dichotomy`) for $1 < q$ with $q^3 < q^2 + 1$ (which holds on $1 < q \le 7/5$, including $q_0 = 1.10997858\dots$):

| Candidate Word | `cr` | `writhe` | 3-Strand Connected | Positive Word | $T_{\mathrm{clear}}(w) = d^2 \mathrm{tr}_{M, z_D}(w)$ | $\mathrm{tr}_{M, z_D}(w)$ at $q_0$ | Selected By |
|---|---:|---:|---|---|---|---|---|
| `V = σ₀ σ₁⁻¹` (`gluonUnit`) | `2` | `0` | `true` | `false` | **$1$** (exact constant!) | $0.24729789\dots$ | **`min \|tr_M\|` (`cr ≤ 2`) & chiral `γγ` zero-writhe connected** |
| `L₋ = σ₁ σ₀` | `2` | `+2` | `true` | `true` | $q^4$ | $0.37538663\dots$ | **`min cr` positive 3-strand connected** |
| `σ₁` (or `σ₀`) | `1` | `+1` | `false` | `true` | $q^3 + q$ | $0.61268804\dots$ | **`min cr` non-identity (`cr ≥ 1`)** |
| `1` (bare identity) | `0` | `0` | `false` | `true` | $(q + q_i)^2$ | $1.00000000\dots$ | **`min cr` unrestricted (`cr ≥ 0`)** |
| `σ₀²` | `2` | `+2` | `false` | `true` | $q^4 + q^2 + 1 + q_i^2$ | $1.12808874\dots$ | *(maximum trace among all five)* |

In particular, $T_{\mathrm{clear}}(\sigma_0 \sigma_1^{-1}) = 1$ ($\mathrm{tr}_{M, z_D}(\sigma_0 \sigma_1^{-1}) = [2]_q^{-2}$) is strictly the smallest trace among all five candidates ($0 < 1 < q_0^4 < q_0^3 + q_0 < d_0^2 < q_0^4 + q_0^2 + 1 + q_0^{-2}$), explaining algebraically why `min cr` and `min |tr_M|` disagree while isolating the definition-level choice in the zero-instance `GluonSelectionObjectivePremise` (`selected = "none"`).

---

### Section 3 — `qou-qhrw` & `qou-db6w`: Cyclotomic Root-of-Unity Vanishing vs Real-Saddle Positivity & Exponential Action Decay

`qou-qhrw` poses the sharp either/or governing `qou-db6w`: *Either (i) show truncation follows at the root-of-unity saddle and survives transport to the real saddle, or (ii) show it cannot (recording (ii) as scope-(a), never as a refutation of truncation mechanisms generally).* In `section FreezeOutTruncationDichotomy`, we prove over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:

1. **Cyclotomic hard vanishing (`root_of_unity_clearedQInt_vanishes`):** From $(q^2 - 1)\cdot \mathrm{clearedQInt}(q, N) = q^{2N} - 1$, at any $2N$-th root of unity $\zeta^{2N} = 1$ with $\zeta^2 - 1$ non-zero-divisor (including Gavrilik's $q_n = e^{i\pi/(2n-1)}$ at $N = 2n - 1$ and WRT level $k$ at $N = k + 2$), $\mathrm{clearedQInt}(\zeta, N) = 0$ (`95-dps residual = 8.37e-96` across $N \in \{3, 5, 7, 9\}$), killing Jones–Wenzl denominators at level $N$.
2. **Real-saddle strict positivity — `qou-qhrw` Branch (ii), Scope-(a) (`real_saddle_clearedQInt_strictly_positive_and_increasing`):** At **every** real $1 < q$,
   $$1 \le (n : R) \le \mathrm{clearedQInt}(q, n), \qquad 0 < \mathrm{clearedQInt}(q, m + 1) < \mathrm{clearedQInt}(q, m + 2), \qquad \mathrm{clearedQInt}(q, m + 1) \neq 0$$
   for all $m \in \mathbb{N}$ (at $q_0$, $\mathrm{clearedQInt}(q_0, 5) = 7.92439\dots$, $\mathrm{clearedQInt}(q_0, 10) = 30.42071\dots$). Thus hard cyclotomic vanishing $[N]_q = 0$ **cannot hold at real $q > 1$** (**scope-(a)**: naive root-of-unity quantum-dimension vanishing alone does not supply real-$q$ high-action freeze-out).
3. **What *does* survive at real $q > 1$ vs what remains open (`clearedColumnCapFactor_eq_zero_of_gt`, `real_saddle_exponential_action_suppression_without_hard_zero`, `HighActionFreezeOutMechanismPremise`):**
   - **Young-diagram height cap (`r > N`):** $\prod_{c=0}^{r-1} (q^{2N} - q^{2c}) = 0$ for all $r > N$ as an exact ring identity in $R[q]$, capping column height $\ell(\lambda) \le N$ at **both** roots of unity and real $q > 1$, while leaving row length / crossing action $S$ unbounded.
   - **Smooth exponential Reeb/Boltzmann action decay:** For $1 < q$ ($q \cdot q_i = 1$), $0 < q_i^{S_2} < q_i^{S_1}$ ($S_1 < S_2$) with closed-form geometric tail $(1 - q_i)\sum_{k=0}^{M-1} q_i^{S_0 + k} = q_i^{S_0}(1 - q_i^M) < q_i^{S_0}$ (`q_0^{-6} = 0.53470...`, `q_0^{-12} = 0.28591...`, `q_0^{-24} = 0.08174...`), giving smooth analytic damping without a hard finite algebraic zero.
   - **Zero-instance premise (`HighActionFreezeOutMechanismPremise`):** Isolates `qou-db6w`'s remaining open physical question (deriving an explicit spectral-gap threshold or resurgent Stokes projector cutting off $S > S_{\max}$) with `0` fabricated instances (`selected = "none"`).

---

## 3. Literature Checked

1. **E. Artin (1947),** *Theory of braids*, Ann. of Math. **48**, 101–126 — faithful representation $B_n \hookrightarrow \mathrm{Aut}(F_n)$ characterizing pure braids via free-group conjugation $x_i \mapsto \ell_i x_i \ell_i^{-1}$.
2. **W. Magnus (1935),** *Beziehungen zwischen Gruppen und Idealen in einem speziellen Ring*, J. Reine Angew. Math. **173**, 165–176; **J. Milnor (1954),** *Link groups*, Ann. of Math. **59**, 177–205 — Magnus embedding $F_n \hookrightarrow \mathbb{Z}\langle\langle X_1, \dots, X_n \rangle\rangle^\times$ and triple-linking invariant $\bar{\mu}(1, 2, 3) = \pm 1$ of the Borromean rings when pairwise linkings vanish.
3. **N. Habegger & G. Masbaum (2000),** *The Kontsevich integral and Milnor's invariants*, Topology **39**, 1295–1330 — identification of tree-level finite-type Vassiliev invariants of Brunnian links with the first non-vanishing Magnus–Milnor $\bar{\mu}$ invariants.
4. **H. Wenzl (1988),** *Hecke algebras of type $A_n$ and subfactors*, Invent. Math. **92**, 349–383; **N. Reshetikhin & V. G. Turaev (1991),** *Invariants of 3-manifolds via link polynomials and quantum groups*, Invent. Math. **103**, 547–597 — cyclotomic $[N]_\zeta = 0$ Jones–Wenzl truncation of the WRT fusion category at roots of unity.

---

## 4. Framed Owner Decision (`qou-v5fp` Canonical Gluon Objective & `qou-db6w` Freeze-Out Route)

**Decision required:** (`1`) Which single gluon selection objective (`qou-v5fp`) should be canonically stated in `def:universal-ilp-algorithm` once molecular `apply_atom_nf` is restored, and (`2`) after `qou-qhrw` branch (ii) (`[n]_q \ge n > 0` at real $q > 1$), whether `qou-db6w` should pursue soft exponential Boltzmann/LP-dual decoupling or a resurgent Stokes saddle-transport threshold (`selected = "none"` kept in code now).

### Option 1 — Keep `selected = "none"` in standalone Stage-`T2` module; adopt chiral `γγ` zero-writhe 3-strand connected (`V = σ₀ σ₁⁻¹`) when `def:universal-ilp-algorithm` is next edited (Recommended)
- **What it means:** Land these four net-new files with `selected = "none"` (`0` edits to existing `.md`/`.ts` files), and when `apply_atom_nf` / `def:universal-ilp-algorithm` is repaired in a dedicated content PR, align the gluon row with owner decision C (`PR #7741` `γγ` chiral rule, where zero-writhe 3-strand connectedness AND minimum $|tr_M|$ at `cr ≤ 2` uniquely agree on $V = \sigma_0 \sigma_1^{-1}$, $T_{\mathrm{clear}} = 1$).
- **What it costs:** Zero extra files touched in this PR (`0` merge conflicts); ~1 content-block edit later when `universal-ilp.py` is repaired.
- **What it risks:** `def:universal-ilp-algorithm` remains marked `computation.status: "failed"` until `apply_atom_nf` is reconstructed (honest current state).
- **What it commits to:** Eliminates the 4-way prose vs witness mismatch in `qou-v5fp` without inventing a replacement for the missing `apply_atom_nf` molecular composer.

### Option 2 — Keep `min cr` first (`cr ≥ 0` or `cr ≥ 1`) in `def:universal-ilp-algorithm` and retire the gluon step as redundant with `V^m`
- **What it means:** Record in `def:universal-ilp-algorithm` that unrestricted `min cr` returns `0` extra gluon crossings on feasible bare nucleons (`1` crossing $\sigma_1$ if `cr ≥ 1` is forced), and retire separate gluon selection in favour of total `γγ` power $V^m$ (`m ∈ {3, 6}`).
- **What it costs:** Touches `def:universal-ilp-algorithm` `.md`/`.ts` prose and `rem:gluon-stabiliser-ledger` (~15 minutes in an exposition PR).
- **What it risks:** Alters `def:universal-ilp-algorithm` prose table (`cr = 2` -> `cr = 0` or `V^m`), requiring block-QA re-attestation.
- **What it commits to:** Treats the gluon exclusively as a sub-factor of $V^3 = (\sigma_0 \sigma_1^{-1})^3$ rather than an independent post-nucleon ILP stage.

- **Default (if the author says nothing):** Option 1's code posture holds (`selected = "none"` across all four net-new files; zero existing files, baselines, or paper blocks altered; `qou-t0hl` closed unconditionally on `BraidWord`, `qou-qhrw` recorded as branch (ii) scope-(a), and `qou-db6w` kept honestly open via `HighActionFreezeOutMechanismPremise`).
- **Blast radius:** Zero existing Lean modules, Python producers, or committed witnesses import these four net-new files (`0` downstream consumers affected).
- **Recommendation (judgement, not finding):** Take **Option 1** — keep `selected = "none"` in this zero-conflict Stage-`T2` PR, close `qou-t0hl` and `qou-qhrw` (branch ii, scope-(a)), and align `qou-v5fp`'s prose table with $V = \sigma_0 \sigma_1^{-1}$ when `universal-ilp.py`'s `apply_atom_nf` is addressed.
