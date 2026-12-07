# Mass tower choices N18, N20, N25: attack vectors and results (2026-12-05)

Issue #11943. Builds on the consolidation audit and the attack-vectors doc of PR 11927 (read first). No measured value enters any statement below. Lean: `QOU/MassTheory/MTower/SlotExclusionLevels.lean` and `QOU/Transcendental/MassTheory/MTower/NamedChoiceAttackN18N25Real.lean`, both `lean`-direct exit 0, `#print axioms` = `propext, Classical.choice, Quot.sound` only (no `sorryAx`).

## Literature first

Checked: the corpus (named-choices audits, `mtower-*` blocks, `library/INDEX.md` for Jones-zero papers) and standard sources. Prime decomposition of links is unique (Schubert 1949 for knots, Hashizume 1958 for non-split links), which is what makes N18 well posed but says nothing about additivity of a mass. The exclusion statistic as the `q`-exterior algebra with `ξ_i² = 0` is Manin's quantum exterior algebra, and the corpus already proves it for pairs (`HeckeSignChannelIsFermi.sign_iff`). Real zeros of Jones polynomials exist (the left trefoil, at `t³ = t² + 1`, is the classical example); no source treats them as a constraint on a mass formula. Nothing in the library derives N18, N20 or N25.

## Results

| Choice | Verdict | Exact statement | Missing input |
|---|---|---|---|
| N18 piece-locality | **Negative, scope (b) inside the colour–fidelity form.** Stays a choice. | No law `g(xy) = g(x) + g(y)` on `x ∈ (0,1]` exists for `g = slotF − slotF(1)` (`no_additive_slot_law`), using only `0 ≤ f ≤ x` and `f(1) > 0`. So additivity cannot come from multiplicativity of `x_k` under `#` or `⊔`. It is a definition of the mass of a non-prime link as the sum over prime pieces. | A link-invariant replacement of the numerator `ω̂(E_Z†E_Z)` that is multiplicative under `#`, with the mass a logarithm of it. The slot is not a logarithm of its argument, so within this form there is none. |
| N20 slot statistic | **Conditional on N35 plus identification I1.** | `exclusion_product_eq_sum_subsets`: the exclusion product is the sum over subsets of distinct levels; `sign_channel_same_level_vanishes`: the `−q⁻¹` channel kills equal labels. So if slot level `m` is a strand label carrying the Jimbo braiding, N35 gives the exclusion slot and the totality principle is not needed. | I1: slot level `m` (the `K`-weight `q^{-(2m+1)}` of the Verma module `M(−ρ)`) is a label of a one-strand state. False as stated in general: `v_m ⊗ v_m` is an `R`-eigenvector only for `m = 0`. |
| N25 orientation | **Conditional on totality in q** (finite mass at every `q > 1` for a fixed word). | For the Borromean core `(σ₀σ₁⁻¹)³ ∈ B₃`, colour 1, the Markov numerator is `−P(q)(q²+1)/q⁷` with `P` the palindromic sextic in `q²`, and has a real zero at some `q ∈ (1,2)` (≈ 1.659; `exists_omegaNum_zero`). There `R̂₁` does not exist while `x₁ = 1/R̂₁ = 0` (`fidelity_ratio_undefined_x_defined`), and `f` is unbounded in its argument (`slotF_unbounded`), so `f(R̂)` is infinite at that `q`. The left trefoil `σ₁⁻³` has the same behaviour at `q² = ρ`, `ρ³ = ρ² + 1` (probe only). | The totality principle itself. It is the archimedean twin of N20's ring totality. Production `q₀` lies on the finite side (numerator ≈ 1 there), so no production number changes. |

N24 and N25 are one observable for the sign of binding (PR 11927). Totality fixes the orientation, not the overall sign; N24's sign stays chosen.

## Recommendation (judgement, not a finding)

Record N25 as "derived from totality in `q`", merging it with the N20 totality statement as one principle with an algebraic and an analytic form; leave N18 as is and reword it as "the mass of a non-prime link is the sum over its prime pieces", so no reader looks for a derivation from the chart. N20 stays until I1 is settled. Default if nothing is decided: the register is unchanged. Blast radius: wording in `intro-named-choices.md` and `mtower-assumed-principles` only.

## Where the tower, Gröbner, network and invariant results are used

| Choice | Used / usable |
|---|---|
| N18 | Tower: Markov trace multiplicative under `#` (the denominator `ω̂²`). Invariants: Schubert/Hashizume decomposition. Network: Kirchhoff matrix-tree is multiplicative on 1-sums of Tait graphs, so a log-determinant mass would be additive; corpus Kron (`MX/Kron`) is local and additive. This is the only live positive lead; it needs the numerator replaced (above). Gröbner: none. |
| N20 | Hecke algebra `σ² = hσ + 1` and its two eigen-channels (`sign_iff`); Rothe/`q`-binomial product (`mtower-jacobi-triple-product-rothe`). Gröbner: the quantum exterior algebra `ξ_i² = 0`, `ξ_jξ_i = −q ξ_iξ_j` is a quadratic Gröbner (PBW) algebra, a possible use for the multi-strand case; not done. |
| N25 | Tower: the Gelfand–Tsetlin/Bratteli blocks `J, M_J` (traces `t_J`, `d_J`) give `ω̂` and `E_Z`; Cauchy–Schwarz gives `x ≤ 1`. Invariants: the Jones zero is an invariant-level fact. Network: Schur complement as a fidelity-like ratio (PR 11927, unverified). |

## Cross-pollination

The strand-removal argument of PR 11941 (a bimodule expectation keeping the braid algebra closed forces the quantum trace) does not apply here. N18, N20 and N25 name no state or weight to be pinned; the weights `w_k` are already derived from the trace. Not used.

## Untried

Spectral-parameter duality for N25 (the `q`-difference equation and bar duality are quasi-invariant and do not discriminate, PR 11927). Dirac-operator reading of `x = cos²θ`. A Gröbner basis for the multi-strand `q`-exterior algebra to close I1 for `n > 2`.
