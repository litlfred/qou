# Mass tower: chart factorisation and filtered locality of the Dirac operator (2026-12-07)

Follows `2026-12-07-mass-tower-chain-recursion-and-locality.md` (PR #12596). Owner input this
session, verbatim:

- "I thought locality was built into some of the categorical stuff. For example, the braided
  monoidal or the rigidity.. or the coev"
- "Yes, you need a decay rate that compensates for the degree lifting and the Dirac operator.
  It's something that's right on the boundary. So we should be able to solve for it exactly"
- "I think the locality is only up to observational amount, so it doesn't need global locality
  but it is a filtered locality"
- "The the categorical Dirac operator in qou is a graded operator with one part raising degree.
  Accounting for the twist/ involution"
- "This avoids having to know global State while being able to do do local observation and
  compute at least up to the energy available/ precision that you want"
- Card choices: locality follow-ups → chart factorisation first; filtered-locality reading →
  "Do all of these" (ħ-adic and fixed q).

No measured value enters any statement below.

## Literature first

- Ocneanu / Jones Markov trace and its multiplicativity over far-commuting pieces: Jones,
  *Hecke algebra representations of braid groups and link polynomials* (Ann. Math. 1987);
  the corpus cut law `chain_tr` / `chain_paired_tr` (`QOU/BringsSurface/AtomWordCutTrace.lean`).
- ħ-adic filtrations as the formal-deformation locality mechanism: Drinfeld, *Quantum groups*
  (ICM 1986); Kontsevich, *Deformation quantization of Poisson manifolds* (2003). The order-k
  jet depends on finitely many terms; that is the formal version of "local up to precision".
- Geometric (massive) Green function and its exact normalisation: the corpus massive Kenyon chain
  (`MassiveKenyonChain.lean`, Green function `q^{−|x|}/h`); Lieb–Robinson style
  finite-radius approximation (Lieb–Robinson 1972; Hastings 2004) is the analytic analogue of
  `local_computability`.
- Corpus: `QOU/Core/DiracPowerExpansion.lean` already has `twoTerm`, `twoTerm_sq`,
  `trace_twoTerm_pow_four` and `weights_sum_one`. The general-n expansion, the jet truncation,
  the bar invariance of `(ħ)` and the precision radius were not in the corpus (grep for
  `words`, `jet`, `span {1 - q}`, `exists_pow_lt_of_lt_one` under `QOU/`).

## Results (Lean, standard axioms only)

`QOU/MassTheory/MTower/ChainChartFactorisation.lean`

| Theorem | Statement |
|---|---|
| `chart_chain` | On a braided Markov tower, for a chain cut at increasing levels, `(∏ r_k)·tr(x)² = tr(x′x)` when each piece satisfies `r_k·tr(a_k)² = tr(a′_k a_k)`. |
| `chart_chain_normalised` | With `R̂ = cᴺ R` and one shared strand per interface, `∏ R̂_k = c^{n−1} R̂(x)`. |

This turns the named hypothesis "the chain closes to a connected sum" of
`ChainChartRecursion.lean` into a theorem for any trace-built chart. Colour 1 is covered by the
Hecke colimit trace. Colour `k ≥ 2` needs the `k`-cabled trace to be a braided Markov tower,
which is **not proved**. The centre-averaged chart `E_Z` is not a trace of the word.

`QOU/MassTheory/MTower/FilteredLocality.lean`, with `𝒟 = q⁻¹X + ħ_q Y`, `X = ∇` raising degree,
`Y = ι_ξ∇` preserving it:

| Theorem | Statement |
|---|---|
| `dirac_eq_jet` | `𝒟 = X + ħ•(Y − X)`. |
| `jet_pow` | `(X + ħZ)ⁿ = Σⱼ ħʲ • W(n,j)`, `W(n,j)` the words with `j` letters `Z`. |
| `jet_truncation` | `(X + ħZ)ⁿ − Σ_{j<k} ħʲ W(n,j) = ħᵏ • (explicit)`: the order-k jet sees only words with fewer than k departures. |
| `hbar_bar`, `hbar_ideal_bar` | `1 − q = −q(1 − q⁻¹)`, so `(ħ_q) = (ħ_{q⁻¹})`: the filtration is twist invariant. |
| `observation_mass` | `Σ_{r<N} (1−ρ)ρʳ = 1 − ρᴺ`: the weights sit exactly on the boundary. |
| `tail_bound` | For `|c_r| ≤ C`, the radius-N partial sum is within `Cρᴺ` of the size-M sum, for every `M ≥ N`. |
| `local_computability` | For every `ε > 0` there is a radius `N`, independent of `M`, with error `< ε`. `N_ε = ⌈log_q(C/ε)⌉`. |
| `slot_depth_tail` | The slot `f(x) = h Σ_m F(x q^{−(2m+1)})`, `0 ≤ F y ≤ y`, has depth weights `(1 − q⁻²)(q⁻²)ᵐ`; depth-`N` truncation is within `x q^{−2N}`, uniformly in `M`. |

## Tie to the production tower

`M = Σ_k τ_k (f(x_k) − f(1))` has two indices, and both are boundary (stochastic) word laws:

- **Slot depth `m`:** weights `h q^{−(2m+1)} = (1 − q⁻²)(q⁻²)ᵐ`, the observation law at
  `ρ = q⁻²`, which is the squared Dirac raising weight (`DiracHorizontalVerticalWeights.squared_weights`).
  Precision radius from `slot_depth_tail`: `N_ε = ⌈log_{q²}(x/ε)⌉`.
- **Colour `k`:** `τ_k = Π_{j<k} p_up(j)` (`SymmetricRunTail.run_law`), the survival law of the
  Bratteli walk, with `p_up + p_down = 1` (`run_exit`). Its asymptotic ratio is
  `q/[2] = 1/(1 + q⁻²)`, **not** the Dirac `q⁻¹`. The uniform truncation bound is
  `ColourTailBound.truncation_bound`.

So both indices are locally computable to any precision, but they decay at different rates.
The colour index decays much more slowly at large `q`.

## Gaps (named, not closed)

1. Cabled trace for colour `k ≥ 2` as a braided Markov tower.
2. Why the colour law has ratio `1/(1 + q⁻²)` rather than the Dirac `q⁻¹`: no corpus theorem
   derives the Bratteli up-probability from 𝒟. The slot depth law is derived; the colour law is not.
3. The production per-bond binding sum is still a definition, not derived (Cauchy deficit,
   PR #12596).
