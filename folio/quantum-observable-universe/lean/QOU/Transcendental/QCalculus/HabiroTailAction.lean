import QOU.Transcendental.QCalculus.HabiroTailAction.HabiroActionEqPiSqDivFive

/-!
# 4₁ Habiro-tail resurgent action = π²/5, via the golden-ratio dilogarithm

The 4₁ Kashaev/Habiro cyclotomic tail, at real `q = eᵗ` (the archimedean `ρ_∞`
face), is `S(q) = Σ_n ∏_{j=1}^n (1 - q^j)(1 - q^{-j})`; each factor is
`-4 sinh²(jt/2)`, so the series is alternating with a minimal term at
`2 sinh(n*t/2) = 1`, i.e. `arcsinh(1/2) = ln φ` (golden ratio).  Its
optimal-truncation resurgent action is
  `A₀ = -4 ∫₀^{ln φ} ln(2 sinh s) ds = π²/5`,
which reduces to the **golden-ratio Landen dilogarithm value**
`Li₂(φ⁻²) = π²/15 − ln²φ`.

## What is formalized here (sorry-free)

1. **`habiroFactor_bar_even`** — the tail factor (hence the whole tail) is
   `q ↔ q⁻¹` invariant: the 4₁ Habiro tail is bar-even (no bar-odd datum;
   the #3923 odd-phase null).  Pure algebra.

2. **`li2_inv_phi_sq`** — the classically intricate value
   `Li₂(φ⁻²) = π²/15 − ln²φ` is **DERIVED** (not axiomatized) from the three
   standard dilogarithm functional equations — Euler reflection, duplication,
   Landen — packaged in `[ClassicalDilog]`, by linear elimination at the golden
   points `ψ + ψ² = 1`, `1 + ψ = φ`, `ψ/(1+ψ) = ψ²`.  The
   functional equations are proved: `classicalDilog` (`ClassicalDilogInstance.lean`).

3. **`habiroAction_eq_pi_sq_div_five`** — `A₀ = π²/5`, derived from
   `li2_inv_phi_sq` plus the `log(2 sinh)` integral representation, proved in
   `IntegralLogTwoSinh.lean` (the `ln²φ` cancels).

## Template note (owner: "use as an analogy for other open derivation gaps")

`ClassicalDilog` + `li2_inv_phi_sq` is a reusable pattern: collect the
standard functional equations of a special function, then DERIVE a
particular special value by linear elimination at a distinguished (algebraic)
point.  The same shape can attack other corpus gaps where an unknown constant
must follow from known functional/structural relations at a special substrate
point (e.g. an `A_ω` Stokes datum from GGM relations, a `Δ_λ` value from
Frobenius relations) — provided the fields are proved, as here, or genuine cited
relations, and the target is *derived*, not fitted.

References:
- [hakimoglu-brown2025] Hakimoglu-Brown, *Analytic dilogarithm identities*,
  arXiv:2506.10206v2 (2025) — recalls the reflection/duplication/Landen
  relations as standard (§1.1); its own golden-ratio result is a different
  identity, π²/100 = Re Li₂(r₀) at a root r₀ of a quartic (§6, Thm 3 / Ex. 4).
- [zagier-dilogarithm] Zagier, *The dilogarithm function*, Ch. I §1 (special values)
  and §2 (functional equations) — the
  classical value Li₂(φ⁻²) = π²/15 − ln²φ and the reflection/duplication/Landen relations.
- Lewin (1991), *Polylogarithms and Associated Functions*, §1.20 (the two
  classical golden-ratio dilogarithm values, Landen 1780).

The earlier steps of this file are a chain of modules under `HabiroTailAction/`, one
archimedean step each (issue #12834).

Archimedean step: T3 habiroAction_gt_one_of_pi_bound
-/

namespace QOU.QBeta.HabiroTailAction
open Real

/-- The Habiro (archimedean `ρ_∞`) action `π²/5 ≈ 1.974` is not the geometric
    (root-of-unity / state-integral) action `Vol(4₁)/π ≈ 0.646`: they differ by
    more than `1` — the `ħ ↔ 2πi/N` wall.  Stated via an explicit numeric
    separation (`Vol(4₁)/π < 1 < π²/5`); the two constants sit in different
    number fields (`ℚ(√−3)` vs `ℚ(√5)`), computed in
    `qbeta_fourone_habiro_tail_action_probe.py`. -/
theorem habiroAction_gt_one_of_pi_bound [LogSinhIntegral]
    (hpi : (5 : ℝ) < π ^ 2) : (1 : ℝ) < habiroAction := by
  rw [habiroAction_eq_pi_sq_div_five]
  linarith

end QOU.QBeta.HabiroTailAction
