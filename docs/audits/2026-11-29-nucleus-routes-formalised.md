# Nucleus routes at A ≥ 5: formalise-first pass (2026-11-29)

The owner asked, on which route to take for nuclear binding at A ≥ 5: "Explore all the options. See what we can derive formalize first" (2026-11-29 22:46Z). This note records what is now proved for each route of the research-path portfolio (`accuracy-gap-problems-2026-11-29/nucleus-3d-paths.md`). Every statement is pure mathematics. No nuclear datum enters any proof, and no route was chosen by agreement with AME.

**Tags.** **[Lean]** proved sorry-free (`#print axioms`: `propext`, `Classical.choice`, `Quot.sound` only). **[exact]** an exact identity checked in a cited probe, not in Lean. **[assumed]** a named hypothesis (a Lean `structure` or `class` with no instance in the corpus). **[S]** speculation.

All six files are in `folio/quantum-observable-universe/lean/QOU/Nuclear/`. They were built lean-direct against the restored v4.24.0 cache, including the q-CLT cone (`QCltMarkovCumulantSlopeSharp` and the files it imports).

## Route C: T3 bond graph (`T3BondCountStrandReuse.lean`)

- [Lean] `t3Count_perNucleon`: M(A)/A = 3/2 − (3/2)·(A mod 2)/A for M(A) = 3⌊A/2⌋. `t3Count_perNucleon_tendsto` gives the limit 3/2. The only correction is 1/A.
- [Lean] `t3Count_second_diff`: Δ²M = +3 at odd A and −3 at even A.
- Note on the count. 3⌊A/2⌋ is the colour-label (Tait) cap. The valence cap is ⌊3A/2⌋, which is one more at odd A ≥ 5 (`NucleusBondValence.tait_vs_valence`, already on main). The portfolio's phrase "one node of degree 2 when A is odd" describes the valence cap, not the Tait cap.
- [Lean] `reuse_eq_of_inDeg_le_three`. This is an exact identity for the strand-reuse count P = Σ_v C(d_v, 2) that the sibling trace probe found in the non-additive part of L_A. Here d_v is the number of bonds entering nucleon v from older nucleons. When every d_v ≤ 3, P + A = |E| + #{d_v = 0} + #{d_v = 3}.
- [Lean] `reuse_ge_of_cubic`: for every 3-regular bond set under every labelling, P ≥ A/2 + 2. `reuse_eq_min_iff_of_cubic` says the minimum is reached exactly when nucleon 0 is the only source and nucleon A − 1 the only sink. Non-vacuity: K₄ gives P = 4 and the prism gives P = 5 (by `decide`), both equal to the probe values.
- [assumed] `BondH4Additivity.StrandReuseExpansion`: L_A = |E|·L₂ − (3/4)·P·(h⁶ + h⁷) + O(h⁸). The sibling probe found this exactly on 12 cubic graphs, 4 trees, 2 four-cycles and 70 labellings. It is not derived for all graphs.
- [Lean] `cubic_L_le` and `cubic_L_min` combine the hypothesis with the bound on P. For cubic graphs the h⁶ correction is at least (3/8)A + 3/2, and at the minimal labelling it is exactly that. Per nucleon this gives a volume piece and a 1/A piece, with **no A^{−1/3} piece**. Caveat: the O(h⁸) constant depends on the graph, and nothing here bounds it uniformly in A.

**Structural verdict.** At this order route C cannot give a surface term, and P-C4 is confirmed structurally. What C does give is a 1/A boundary term and a volume reduction.

## Target 6: the h⁴ coefficient (`BondH4Additivity.lean`)

- [Lean] `one_sub_r₂_expansion`, from the one-bond closed form: 1 − r₂ − (3/4)h⁴ = h⁶(13 + 13h² + 3h⁴)/(4(4 + h² − 3h⁴ − h⁶)). So the h⁴ coefficient is 3/4 and the h⁶ coefficient is 13/16. The closed form is taken as a definition here. It is not re-derived from the trace.
- **Not proved:** h⁴ additivity, L_A(G) = (3/4)h⁴|E| + O(h⁵), from the corpus trace lemmas for a general graph. It is carried as a consequence of the named hypothesis above, and it is exact on every probe graph (where the remainder is in fact O(h⁶)).

## Route B: 3D contact graph (`T3BondCountStrandReuse.lean` §3)

- [Lean] `two_mul_card_le_sum_min` and `two_mul_card_add_deficit_le`: bonds chosen among contacts with cap k satisfy 2|E| + D_k ≤ kA, where D_k = Σ_v (k − min(deg_C v, k)).
- [Lean] `deficit_sandwich`: #{v : deg_C v < k} ≤ D_k ≤ k·#{v : deg_C v < k}. `deficit_eq_zero_iff`: D_k = 0 exactly when k is at most the minimum contact degree.
- **Structural verdict.** A cap k produces an A^{2/3} deficit only if the number of sites with fewer than k contacts grows like A^{2/3}. In the probe's FCC-ball census (`fcc.py`, imported geometry, not proved), every site has at least 3 contacts, so D₃ = 0. Under T3 the contact route has no surface law. The census puts the A^{2/3} regime near k ≈ 12. D_k is only a lower bound on the missing bonds. Equality needs a k-factor, which has not been checked.

## Route D: shell words (`ClosedShellOscillatorIdentity.lean`)

- [Lean] `shell_count`, `shell_index_sum`, `mean_index_add` and `cubic_closed`: ⟨N⟩ + 3/2 = (3/4)x with x = n + 2, and x³ − x = 3A.
- [Lean] `ratio_bounds` and `ratio_lower`: for x³ − x = y³ with x, y > 0, the quantity 3y²(x/y − 1) lies between (1 + 1/(3y²))^{−2} and 1. With y = (3A)^{1/3} this gives x/y = 1 + θ·(1/3)(3A)^{−2/3}, where θ ∈ (0, 1] and θ → 1.
- [assumed] A linear shell energy and the size law ħω ∝ A^{−1/3}. Neither is in the corpus.
- **Structural verdict.** At closed shells the first correction is A^{−2/3}, never A^{−1/3}. Shell filling is not the surface route.

## Route E: transfer matrix and q-CLT (`TransferMatrixNoSurfaceTerm.lean`)

- [Lean] `log_spectral_sum_sub_tendsto`: if Z_A = Σ c_i λ_i^A has a strictly dominant positive term, then ln Z_A − A ln λ₀ → ln c₀. This is the form ln tr = A·f + g + o(1). The spectral form itself is a premise; the theorem does not diagonalise a matrix.
- [Lean] `no_surface_term`: if a sequence is both f·A + g + o(1) and a·A − b·A^{2/3} + c + o(1), then b = 0. `spectral_no_surface_term` applies this to Z_A.
- [Lean] `cumulantSum_affine`, from the merged `kap_affine_sharp`: every finite weighted sum of cumulants κ_r(S_n) is exactly affine in n for n ≥ R/2. `cumulantSum_no_surface_term` says such a sum has no n^{2/3} term. Not proved: passing from the truncations to the full log-mgf.
- **Structural verdict.** Route E gives volume plus 1/A only. This is now a theorem.

## Route F: isospin count (`IsospinCountLogShape.lean`)

- [Lean] `log_weight_bounds`: for s ≤ M, −s²/(M − s + 1) ≤ ln C(2M, M−s) − ln C(2M, M) ≤ −s²/(M + s). `scale_eq` gives s²/M = (N − Z)²/(6A) when 2M = 3A and 2s = N − Z.
- [assumed] `FlavourCountEnergy`: an energy κ_F·ln(count) with κ_F ≥ 0. It has no instance, because the corpus log law does not produce ln dim. `flavourEnergy_bounds` states what such a map would give.
- **Structural verdict.** The (N − Z)²/A shape follows from counting alone. The energy map is the open part.

## Route A: Coulomb (`CoulombPairCountRho.lean`)

- [Lean] `pairCount_eq`: the number of unordered proton pairs is C(Z, 2), and 2·C(Z, 2) = Z(Z − 1).
- [Lean] `fourPoint_c`: the quartet combination [f(3/2) + f(−3/2) − f(1/2) − f(−1/2)]/4 isolates c for any cubic IMME.
- [Lean] `rho_eq_one` and `rho_scale_free`: (A − 1)·c_IMME/ΔE_mirror = 1 at every scale ε = ε₁·L. The radius constant cancels. `rho_uncorrected_eq_two` confirms the probe's addendum correction: the first stated form equals 2.
- Comparison with data is not in Lean. The sibling probe reports ρ₉ = 1.139 at A = 9. That is a statement about the single-shape Z(Z−1) model, not about the identity.

## Route G: α clusters

No new theorem. It needs a new bond object, the inter-quartet word, which does not exist yet.

## What is left (bean candidates)

1. Derive the strand-reuse expansion L_A = |E|L₂ − (3/4)P(h⁶ + h⁷) + O(h⁸) from the trace lemmas, with a remainder uniform in A.
2. Find a k-factor in compact FCC clusters for k ≤ 9, so that D_k is an equality and not only a lower bound.
3. Prove that the truncated cumulant sums converge to the log-mgf of exp(−βS_n), so that the full q-CLT log is affine.
4. Derive or retract a count-to-energy map for the isospin weight count.
5. Derive a per-shell energy map for nucleon shells (route D).
6. Rule on the nucleon labelling convention: R moves by about 0.057 for each extra reused pair.
