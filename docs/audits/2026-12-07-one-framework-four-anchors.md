# One framework, four archimedean anchors (2026-12-07)

Owner, 2026-12-07 (thread "where are we on strangulation of transcendental"): one framework that
all of these results lie on; three or four truly transcendental proofs, by type of
transcendental number; everything else on the categorical, algebraic, pre-archimedean side.
Also: if a statement needs coev, give its pre-archimedean analogue without it, say what that
means and what is unique about the archimedean side.

## The framework (pre-archimedean, proved, `ℚ` only)

| Layer | Lean | What it says |
|---|---|---|
| Finite places | `RecurrenceDomain.seriesTower` | any coefficient sequence is an `X`-adic tower (`AdicCut`): locatedness is free, because the absolute value is ultrametric |
| Bound | `RecurrenceDomain.coeff_le_of_recurrence` | `q(n)c(n+1) = p(n)c(n)`, `p ≤ ρq` ⇒ `0 ≤ cₙ ≤ c₀ρⁿ` |
| Domain | `RecurrenceDomain.Domain`, `term_le_on_domain` | the semialgebraic set `ρ|x| ≤ r < 1`; `1/ρ` is the root of the ODE's leading coefficient (`theta_singularity`) |
| Real place | `RecurrenceDomain.holonomicStep` | an `AdelicStep` with rate `M rⁿ`: `coev = 0` with a rational certificate, no `[Coev]` hypothesis |
| Instances | `FrameworkInstances.theta_on_framework` | `θ₃²` (`ρ = 16`) is an instance; `Li₂`, `exp`, `log`, `π` towers have the same shape |
| Functional equations | `WeilFunctionalEquation`, `LegendreThetaFormal`, `DilogAtlas` symbols, `SelbergGammaDivisor`, `FilteredContinuation` | each functional equation holds at the finite places: as a palindrome, as an operator symmetry, or as a symbol identity |

## The pre-archimedean twin of a coev statement

A statement that needs coev compares **two different towers** at the real place. Its twin
replaces each transcendental constant by a **formal symbol** that obeys only its algebraic
relations, and is proved at the finite places:

| Statement (needs coev) | Twin (proved, algebraic) | Formal symbol |
|---|---|---|
| `ζ(2m) = (−1)^{m+1}B_{2m}(2π)^{2m}/(2(2m)!)` | `formalZetaEven_eq` | `P` for `2πi` |
| `ThetaConnection`: `πF(λ) = F(1−λ)log(16/(1−λ)) − G(1−λ)` | `legendreOp_comp_one_sub`, `frobenius_rec`: both sides solve one Legendre equation; Wronskian `c/(λ(1−λ))` | `c` (Legendre's relation fixes `c = π`) |
| `RogersReflection`, `RogersFiveTerm` | `reflection_symbol`, `five_term_symbol`: derivative zero | `L(1)` (`= ζ(2) = π²/6`) |
| Selberg FE, `Z(s) = X(s)Z(1−s)` | `trivialZero_eq_two_riemannRoch`, `numerator_palindrome` | Barnes `Γ₂` |
| `ξ(s) = ξ(1−s)` | `weil_fe_iff` (function-field form); `filtered_continuation` levels | Gaussian `θ` at `t ↦ 1/t` |

The twin proves the *shape*: which constants occur and which relations they satisfy. coev
adds only the evaluation of the symbols as numbers.

## What is unique to the archimedean side

1. **Overlap.** At a finite place two discs are nested or disjoint (ultrametric), so there is
   nothing to compare across patches and adic towers are located for free. Over `ℝ`/`ℂ` discs
   around different centres overlap; only there must two expansions of one function agree.
   That agreement is the connection formula.
2. **Loops.** Monodromy needs loops, i.e. Betti homology of `X(ℂ)`. Evaluating a formal
   symbol is integrating along a loop (`∮ dz/z = 2πi`): the de Rham–Betti comparison.

## The four anchors (the only truly transcendental proofs)

| Anchor | Number type | Comparison | Consumers |
|---|---|---|---|
| **A1** | `2πi` (period of `𝔾_m`) | cotangent partial fractions / Euler's sine product | `ZetaIntegerFE` (via Mathlib `riemannZeta_two_mul_nat`), Γ reflection, Rogers constant `ζ(2)`, Selberg `tan(πv)`, theta inversion / Poisson in `adelic_continuation` |
| **A2** | `log`, polylog (mixed Tate) | rigidity across patches: formal derivative zero ⇒ constant on an interval | `RogersReflection`, `RogersFiveTerm`, the `log` jump in `ThetaConnection`, 4₁ volume |
| **A3** | elliptic periods | Legendre's relation `EK′ + E′K − KK′ = π/2` | the constant in `ThetaConnection` |
| **A4** | Γ off the integers (not a period) | Bohr–Mollerup (log-convexity uses the archimedean order) | `Gammaℝ`, Mellin, `ξ`, Selberg `Γ₂` |

Plain realisations (`pi_eq_value`, `riemannZeta_eq_value`, `LiTwo_eq_value`) are not anchors:
each names a single tower's real point and compares nothing.

## Periods, categorically (owner question 13:56Z)

Kontsevich–Zagier: a period is `∫_γ ω`, `ω` algebraic, `γ` semialgebraic over `ℚ`. Nori /
Huber–Müller-Stach: formal periods are the functions on the torsor `Isom^⊗(H_dR, H_B)` between
the de Rham fiber functor (algebraic: the pre-archimedean side) and the Betti fiber functor
(loops in `X(ℂ)`: only the archimedean side has them); a number is evaluation at the one
comparison point. Grothendieck's period conjecture: evaluation is injective, so every
relation among periods is already a formal one (the twin).

Period matrices of the anchors: `ℚ(1)` is 1×1, `(2πi)`; mixed Tate is `[[1, log a],[0, 2πi]]`;
an elliptic curve is `[[ω₁, ω₂],[η₁, η₂]]` and **Legendre's relation is `det = 2πi`**
(`Λ²H¹(E) = ℚ(−1)`), so A3 reduces to A1 through a determinant. `Γ` at rational points is a
period (Beta integrals, Chowla–Selberg); only `Γ` off the rationals uses the archimedean order
instead (A4). The transcendental content is that the torsor has no `ℚ`-point: non-trivial,
not zero.

## Next

- Route each named statement through exactly one anchor: prove `RogersReflection` from A1 + A2;
  state A2 once as a generic rigidity theorem on `holonomicStep` patches.
- Put the remaining hand-built steps (`liStep`, `expStep`, `piStep`, `logStep`) on
  `holonomicStep` as `FrameworkInstances`.
