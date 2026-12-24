# Red-team F — steps 7-8 (GS / J^• / E₁ / jet / q→1), step 10 (confinement LP/SDP), and every truncation

Auditor: rt-F, 2026-12-04, qou `main` at `1856f21b5`. Read-only; nothing edited, committed or pushed.
Method: grep of the named Lean declarations (comment-stripped `sorry` count), reading class bodies and
instances, reading the live dashboard witness `computations/per-observable-100x-status.witness.json`
(`computedAt 2026-11-27`), running `lp_dual_witness_validator.py`, and reading beans. `lean`/`lake`
were **not** run, so "sorry-free" below means "no non-comment `sorry` token", not "compiles".
Literature: `library/INDEX.md` grepped (q-Plancherel, Kerov, Gröbner–Shirshov, Hochschild, Mayer).

## 0. One structural point first

The 2026-09-03 ruling asks for "all n and all orders in q". **For the trace of a fixed braid word the
"all n" half is already exact**: `QOU.SchurWeyl.HeckeColimitFamilyTrace.trFam_inclLE` (0 sorry) proves
any Markov trace family is compatible with the iterated inclusion `H_i → H_j`, and `trFam` lifts it to
the colimit; a family exists at every `z` over a field (`SeminormalRep.ocneanuMarkovTraceEveryZ`,
cited in that file, not re-checked). So computing `tr(V³)` in `H_3` **is** the colimit value. The real
"n" truncations are not of the trace but of the **word** (nucleon chosen inside `B_3`, crossing budgets)
and of the **q-series** (E₀ tower, u-ladder, loop orders). That is where the unjustified cuts are.

## 1. Table

| # | item | classification | evidence | what would close it | ≤ 1 day? |
|---|---|---|---|---|---|
| 1 | Step 7: GB spectral sequence **collapses at E₁ / E₂** (cheat-sheet row 7 "🟢 derived") | **ASSERTED — and contradicted by the corpus's own probe** | `atom-knot-mass-derivation.lean:94,104,279`: `gbSpectralCollapsePage := 2`, `GbSpectralSequenceCollapseAtE2 := (2 = 2)`, discharged by `rfl`. `QOU/BraidsAndKnots/GBSpectralSequence.lean` header (bean `qou-6qbv`, 2026-11-20): the rewriting map is **not a differential** (`GBRewriteDifferential`); for the length-filtered Hochschild sequence at `H₃` **`d₄ ≠ 0`, it stabilises at E₅** (`computations/probes/gb_spectral_sequence_h3_probe.py`, result `gb-spectral-sequence-h3.result.json`, exact mod two primes at q = 2). `GBSpectralSequenceCollapsesAtE2` is an abstract class with free graded pieces; no instance for H_n. | Retract row 7 to "open/false at E₂"; either compute the length-filtered SS symbolically in ℚ(q) for n = 3,4 or drop the "no free parameters beyond E₂" claim (theorem `gb_spectral_sequence_e2_iso` docstring). Also delete/rename the `2 = 2` tautology. | Doc/Lean demotion yes; the mathematics no |
| 2 | Step 7: **which J^•** | **ASSERTED (four readings, none canonical)** | bean `qou-sw8n` (todo, high): `def:confinement-level` is a fourth reading of J^•; `jet-prefix-gb-filtration` caveat: `JetPrefixGbFiltrationContext` inhabited at `Unit` with `0 = 0` | owner choice of J^•, then a statement over that one | owner call: yes |
| 3 | Step 7: GS normal forms / basis of H_n(q) | DERIVED in pieces (`centralIdempotent_idem`; GS/Hecke Lean foundations beans `qou-auq3` completed, `qou-phir` todo) | 2026-09-08 audit §2.1; `ofLim n` injectivity still open (`qou-ejde`) | finish `qou-phir` / `qou-ejde` | no |
| 4 | Step 8: SkewSYT C1/C2, `PartitionHelpers` default instance | DERIVED | `HeckeTemperleyLieb/SkewSYT.lean:597–660`, fields proved, 0 non-comment sorry | — | — |
| 5 | Step 8: **q-Plancherel `ConvergenceBound`** `|f_k − f_∞| ≤ C_q/(k−3)` | **CONDITIONAL — only instance is reflexivity; C_q is a GUESSED CONSTANT** | `SkewSYT.lean:1020–1041`: `f_k, f_inf, C_q` are free reals; sole instance `convergenceBound_refl` (f_k = f_inf). Docstring sets `C_q ≈ h²[2]_q ≈ 0.088` "consistent with the numerical error 0.008 at k = 9" — sized against a measurement. Same pattern: `KnotInvariantConvergence` (Fact-instance), `QBranchingCorrection` (refl), `FominBranchingIdentity` (refl). | Cite and adapt Féray–Méliot, *Asymptotics of q-Plancherel measures* (`library/arxiv-1001.2180v2`, already `folio/references/feray-meliot2012.json`, **not cited by SkewSYT**); tie `f_k` to the actual branching fractions by definition, then prove the rate or state it as a content conjecture with no numeric C_q. | Citation+re-statement yes; proof no |
| 6 | Step 8: `conj:jet-convergence-classical-limit` (q→1 / jet limit) | CONDITIONAL, **no instance**; carrier has free data | `BraidKnotOctonion/jet_convergence_classical_limit.lean:246`: fields `a : ℕ → R`, `aInfty`, `converges` — `a` is not tied to the jet invariant, so any convergent sequence inhabits it | Make `a` a `def` of the level-k invariant, keep the class as the convergence claim | half-day |
| 7 | Step 8: `saturatedChainsCount` section | ASSERTED (commented out) | `SkewSYT.lean:744–768` | define it; prove `skewSYTCount = saturatedChainsCount` | yes |
| 8 | Brane / jet-tower tail bound `Δ_max·r^{N+1}/(1−r)`, r = ℏ_q² | **CONDITIONAL with a VACUOUS instance** | `mass-theory/jet-tower-convergence.lean` (0 sorry) needs `|Δ_n| ≤ Δ_max`; `jet-tower-uniform-delta-max.lean:82` `instance canonical` sets `delta ≡ 0, delta_max = 0` — discharges the hypothesis with nothing, and `delta` is free class data anyway | Define `Δ_n` from the tower; prove a bound or leave the class uninstantiated | yes (remove instance) |
| 9 | Brane tower q-Laplacian decay, r = q⁻² | CONDITIONAL, no instance | `QOU/Observations/brane_tower_q_laplacian_decay.lean`: `remainder_le_geom`, `T_rho`, `delta1_rho` are class fields; no instance found. **Note the ratio differs from #8 (q⁻² vs ℏ_q²) and from the E₀ tower (ℏ_q²)** — three "brane towers", three ratios | reconcile the three ratios; one definition of the tower | reconcile: yes |
| 10 | **E₀ tower sum `E₀ = 𝔈₀/(1 − ℏ_q²)`** (scored Q_β, m_n, Δ_pn) | **ASSERTED** (sum is exact; the series is posited) | dashboard `qbeta_ruled_base.E0_tower_series_is_open`: "qou-y3bm — canonical by the 2026-09-03 full-tower ruling, series not derived"; `E0_choice_moves_row_pct 0.991452`. Bean `qou-y3bm` todo. `probes/e0_weight/RESULT.md`: 6 Markov traces + 4 tower candidates all fail (scope a; T1 excluded by ord₁ ≥ 2) | derive the level terms ℏ_q^{2n} from a tower object | no |
| 11 | **Q_β u-ladder `Π(1 + c_k u^k)`, cut at N** | **TRUNCATED-UNJUSTIFIED (cut at N = 0)** | dashboard: `ladder_on_admissible_base_exists: false`, zero rungs; `QOU/Nuclear/GreedyLadderTermination.lean` (`greedy_rung_exact`, `greedy_later_rungs_vanish`, 0 sorry) proves the historical extraction is circular; `conj:qbeta-ck-truncation-canonical` class field axiomatises `c₃ = −2` (3.47 % near-match); beans `qou-cds1`, `qou-pdix` todo. Scored Q_β −58.40 % (5.84e8 ppb) | a derived D-frame ladder with a tail bound | no |
| 12 | Hecke tower in n **for the trace of a fixed word** | TRUNCATED-JUSTIFIED (exact) | `trFam_inclLE` (see §0) | — | — |
| 13 | Row truncation ℓ(λ) ≤ 2 in Wedderburn sums | TRUNCATED-JUSTIFIED (exact) | `HeckeTemperleyLieb/OcneanuWeight.lean:149` `ocneanuWeight_conventionD_eq_zero_of_three_rows` (0 non-comment sorry); bean `qou-o6ov` rescoped accordingly | — | — |
| 14 | Molien / q-Plancherel normalisation (all n) | DERIVED | `BraidKnotOctonion/NormalizedSumUnconditional.lean:49` `molienSum_eq_qFactorial`, 0 sorry | — | — |
| 15 | **Nucleon word lives in B₃; crossing budget 11 (6+3+2) or ≤ 12** | **CENSUS/SELECTION** | `gamma_gamma_h3_psd_selector_probe.py:15`: budget "6 Borromean + 3 quark + 2 gluon" from `qou-1qsw` (quark/gluon letters census-derived); HEAD `1856f21b5`: "neutral γγ words ≤ 12 crossings are V¹…V⁶", Rule S (max symmetry) picks V³ ⇒ n = p ⇒ **Q_β = 0** (not yet on the dashboard, which still scores \|ε_flavour(V³)\|·E₀ = 0.3254 MeV) | A derived reason for the 3-strand sector and for the budget, or a proof that the selection is budget-independent | no |
| 16 | Step 10: operator-selection LP | DERIVED (duality) but **not a selector** | `QOU/Confinement/operator_selection_lp.lean` 0 sorry; `operator-selection-lp.md`: optimum ≡ 0, `y₀* = 0`, minimiser set a positive-dimensional mirror-closed face; the box constant `x_i ≥ −M` is a chosen parameter | stop citing it as the selector of T_w | doc: yes |
| 17 | Step 10: "confinement SDP selects canonical T_w" (cheat-sheet row 10 "🟢 derived") | **CENSUS/SELECTION** | 2026-09-08 audit §3.1: T_w and the knot are hard-coded; PSD reading 3 chosen by owner among three readings; selection = minimal crossing count under a budget (row 15) | — (owner rulings stand; the "derived" label does not) | doc: yes |
| 18 | LP/SDP dual emission | ASSERTED-complete, measured incomplete | `lp_dual_witness_validator.py` (run here, PYTHONPATH set): **6 of 32** flagged witnesses lack dual fields (warn-only) | route the 6 through `lp_dual_solver` | yes |
| 19 | Mayer / cluster expansion cut at b₃ | **TRUNCATED-UNJUSTIFIED** | `BodyOrderRecurrenceDepth.three_le_depth`: depth ≥ 3 forced and three terms cannot test it; no b₄ tail bound in corpus. Binding is not an L2 row (moves no scored number) | Penrose tree-graph / Kotecký–Preiss bound: `library/arxiv-1508.07379v1` (Procacci–Yuhjtman), in bib as `procacci2016mayer`, cited only by probes | bound: plausibly a day once bond weights are fixed |
| 20 | A=3 "higher orders can't close" | **ASSERTED, and measured values inside a Lean proof** | `QOU/MassTheory/A3PrecisionOrderSeparation.lean`: `|a_k| ≤ 2` assumed, theorems are `norm_num` on literals 3.8128 (AME ratio), 0.17376892, 0.297, 0.0437062 — **violates the owner rule "measured values never enter a formal proof"**; 28 Lean files carry literals matching AME/CODATA-like values (count only, not triaged) | move the comparison to a probe; keep only the generic `bounded_order_term_le` | yes |
| 21 | Magnus Ω₂ order | TRUNCATED-UNJUSTIFIED but blocks nothing | `qou-o6ov` (todo): open decay question; `qou-za3q`: probes use the Plancherel weight under the name y_λ, sign of P_total flips | — | — |
| 22 | α_em⁻¹ loop order (Form B 1-loop, Form C 2-loop) | **TRUNCATED-UNJUSTIFIED** | dashboard note: Form B `(1 − h²α)` derived at 1-loop (#9360) with §3b-cond inputs; Form C conditional; no tail bound on loop order found. Scored 0.3652 ppb, 238.3× | a bound on the 2-loop+ remainder | no |
| 23 | "Two-term" Lagrangian/QED trace on m_μ, m_K/m_π pins | TRUNCATED-UNJUSTIFIED (two terms by ruling) | dashboard `two_term_qed_diagnostics`; M_p^QED,cov = 0 so scored = one-term | tail bound or statement that the series terminates | unverified |
| 24 | m_K/m_π EM series | full series (de-truncated 2026-08-22); **(3,4) index pair CENSUS/SELECTION** | dashboard row note | derive the pair | no |
| 25 | dps 70/60 | TRUNCATED-JUSTIFIED (numerically, not formally) | `compute_truncation_ppb ~1e-52…1e-54` per row | — | — |

## 2. Three most serious gaps (ranked)

1. **The scored Q_β, m_n and Δ_pn rest on unjustified q-series truncations and a posited tower.** The
   u-ladder is cut at N = 0 with no ladder on an admissible base (row 11), and the E₀ tower factor
   1/(1 − ℏ_q²) is posited (row 10, 0.99 % on the row). The tail-bound machinery that exists (rows 8, 9)
   is conditional on classes whose data are free or whose only instance is the zero instance. Nothing
   bounds what was dropped. On top of this, HEAD `1856f21b5` now gives Q_β = 0 under the max-symmetry
   rule, while the dashboard still scores 0.3254 MeV.
2. **Step 7 is labelled "🟢 derived: E₁ collapse", and the corpus measures the opposite.** The Lean
   "collapse" is `2 = 2` by definition. The rewriting map is not a differential. The length-filtered
   sequence at H₃ stabilises only at E₅. Which J^• is meant is still open (`qou-sw8n`). The jet-order
   claims (step 8) that read "no free parameters beyond E₂" have nothing under them.
3. **The q-Plancherel ConvergenceBound is a class over free reals.** Its only instance is reflexivity,
   and its constant was sized against a numerical error ("0.088 … consistent with 0.008 at k = 9").
   That makes it a fitted bound on nothing. The held source that would actually bound it (Féray–Méliot,
   arXiv 1001.2180) is in the library and bibliography but is not cited.

## 3. Claimed derived but not

- Cheat-sheet row 7 "GB filtration, J^•-graded, E₁ collapse — 🟢 derived": false (row 1, 2 above).
- Cheat-sheet row 10 "Confinement SDP → canonical T_w — 🟢 derived": the LP is degenerate (proved), and
  T_w comes from selection (rows 16, 17).
- Row 8 "🟡 partial, 0 sorries": the residual is not cleanup. Every convergence statement in step 8 is a
  class with free data or a vacuous instance (rows 5, 6, 8).
- `A3PrecisionOrderSeparation` is presented as a "machine-checked order-separation prune". It is `norm_num`
  on measured literals under an assumed coefficient bound (row 20).
- `jet-tower-uniform-delta-max` `instance canonical`: discharges a §3b-cond hypothesis with δ ≡ 0. This is
  the vacuous-carrier pattern AGENTS.md §1a forbids.

Unverified: Lean compilation of any file named; the 28-file literal count was not triaged; the other
truncations (α_em two-loop remainder, two-term QED) were read only from the dashboard.
