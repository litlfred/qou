/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.MuonConditional.ParkTorsionFig8
import QOU.Transcendental.SelbergRuelle.ZografTail

set_option autoImplicit false

/-!
# Fried's `R(0) = T²` as a named hypothesis, and Park's class from it

Archimedean step: T2 parkTorsionAsymptotic_of_fried (a logarithm of the Ruelle value and the
Zograf tail summed at a point with rate `r₀² < 1`, via
`QOU.Transcendental.SelbergRuelle.ZografTail.zografTail_le`).

**Fried's theorem (cited).** D. Fried, *Analytic torsion and closed geodesics on hyperbolic
manifolds*, Invent. Math. 84 (1986), 523–540: for a closed odd-dimensional hyperbolic manifold
and an acyclic orthogonal representation, the Ruelle zeta function continues meromorphically to
`ℂ`, is regular at `s = 0`, and `|R_ρ(0)| = T(M, ρ)²` (Reidemeister torsion, with its
normalisation). Müller (arXiv:1003.5168) uses its extension to the non-unitary representations
`Sym^m` of `SL₂(ℂ)`. For cusped manifolds the continuation is Pfaff's (arXiv:1206.0228), and Park
(arXiv:1712.08270) relates the torsion of `Sym^{2n−1}` to the complex volume and Zograf's product.
Which normalisation and cusp correction belong in the cusped `R(0) = T²` is not checked here: the
class below assumes the plain form for the values `Rz n` it is given, and has no instance.

**The split.**
* `FriedRuelleTorsion Rz T`: `|Rz n| = T_n²` for `n ≥ 2`, where `Rz n` stands for the continued
  value `R_{Sym^{2n−1}}(0)` and `T n` for the integer torsion `T_{2n}` of
  `Fig8ExactTorsion`. This is the only place the continuation of `R` enters.
* `RuelleZeroAsymptotic Rz V ρ`: the Ruelle-side law `log|Rz n| = 2(V((2n)² − 1)/(4π) + c + ε n)`
  with the tail `ε n` dominated by `K` times the Zograf double series
  `Σ_γ Σ_m ρ_γ^{2(n+m)+1}` of a summable length spectrum `0 ≤ ρ_γ ≤ r < 1`
  (`ρ_γ = |q_γ|^{1/2}`).
* `parkTorsionAsymptotic_of_fried`: together, and with the first three exact torsions, they give
  `ParkTorsionAsymptotic T V`. The exponential tail bound that Park's class assumes is now
  derived, from `zografTail_le`; the expansion of `log|T_{2n}|` is half the Ruelle one.

**Human semantic equivalent of the theorem.** If the Ruelle values of the figure-eight knot's
symmetric-power representations satisfy Fried's `|R(0)| = T²`, and their logarithms follow the
volume law with an error bounded by a multiple of the Zograf tail of a summable length spectrum,
then the integer torsions satisfy Park's asymptotic law with an exponentially small error:
`log|T_{2n}| = V((2n)² − 1)/(4π) + c + ε n`, `|ε n| ≤ C e^{−a n}`, `a = −2 log max(r, 1/2) > 0`.

No measured value enters: `Rz`, `V`, `c`, `K`, `ρ` are hypotheses, the torsions are exact
integers.
-/

namespace QOU.Transcendental.SelbergRuelle.FriedTorsion

open QOU.Transcendental.MassTheory.MuonConditional.ParkTorsionFig8

/-- **Fried's theorem, as a hypothesis (no instance).** `Rz n` is the continued value
`R_{Sym^{2n−1}}(0)` of the Ruelle zeta function and `T n` the integer torsion `T_{2n}`; for
`n ≥ 2`, `|R(0)| = T²` (Fried 1986). -/
class FriedRuelleTorsion (Rz : ℕ → ℝ) (T : ℕ → ℤ) : Prop where
  /-- `|R_{Sym^{2n−1}}(0)| = T_{2n}²`. -/
  ruelle_eq_sq : ∀ n : ℕ, 2 ≤ n → |Rz n| = ((T n : ℤ) : ℝ) ^ 2

/-- **The Ruelle-side volume law, as a hypothesis (no instance).** A summable length spectrum
`0 ≤ ρ_γ ≤ r < 1`, and constants `c, K` and a tail `ε` with, for `n ≥ 2`,
`log|Rz n| = 2(V((2n)² − 1)/(4π) + c + ε n)` and `|ε n| ≤ K · Σ_γ Σ_m ρ_γ^{2(n+m)+1}`. -/
class RuelleZeroAsymptotic {ι : Type*} (Rz : ℕ → ℝ) (V : ℝ) (ρ : ι → ℝ) : Prop where
  nonneg : ∀ γ, 0 ≤ ρ γ
  bound : ∃ r : ℝ, r < 1 ∧ ∀ γ, ρ γ ≤ r
  summable : Summable ρ
  expansion : ∃ c K : ℝ, ∃ ε : ℕ → ℝ, ∀ n : ℕ, 2 ≤ n →
    Real.log |Rz n| = 2 * (V * ((2 * (n : ℝ)) ^ 2 - 1) / (4 * Real.pi) + c + ε n) ∧
      |ε n| ≤ K * ∑' γ, ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1)

/-- **(T2) Park's class from Fried's theorem and the Ruelle-side law.** -/
theorem parkTorsionAsymptotic_of_fried {ι : Type*} (T : ℕ → ℤ) (V : ℝ) (Rz : ℕ → ℝ)
    (ρ : ι → ℝ) (h1 : T 1 = -2) (h2 : T 2 = 4) (h3 : T 3 = -98)
    [hF : FriedRuelleTorsion Rz T] [hA : RuelleZeroAsymptotic Rz V ρ] :
    ParkTorsionAsymptotic T V := by
  obtain ⟨r, hr1, hr⟩ := hA.bound
  obtain ⟨c, K, ε, hε⟩ := hA.expansion
  set r₀ := max r (1 / 2) with hr₀
  have hr₀1 : r₀ < 1 := max_lt hr1 (by norm_num)
  have hr₀0 : 0 < r₀ := lt_of_lt_of_le (by norm_num) (le_max_right _ _)
  have hρ : ∀ γ, ρ γ ≤ r₀ := fun γ => (hr γ).trans (le_max_left _ _)
  have hS : 0 ≤ ∑' γ, ρ γ := tsum_nonneg hA.nonneg
  have hden : 0 < 1 - r₀ ^ 2 := by nlinarith
  have hC : 0 ≤ |K| * (∑' γ, ρ γ) / (1 - r₀ ^ 2) :=
    div_nonneg (mul_nonneg (abs_nonneg K) hS) hden.le
  refine { T_one := h1, T_two := h2, T_three := h3, expansion := ?_ }
  refine ⟨c, |K| * (∑' γ, ρ γ) / (1 - r₀ ^ 2), -(2 * Real.log r₀),
    fun n => if 2 ≤ n then ε n else 0, ?_, ?_, ?_⟩
  · have := Real.log_neg hr₀0 hr₀1
    linarith
  · intro n
    dsimp only
    split_ifs with hn
    · obtain ⟨-, hb⟩ := hε n hn
      obtain ⟨-, ht⟩ := QOU.Transcendental.SelbergRuelle.ZografTail.zografTail_le ρ
        hA.nonneg hρ hr₀1 hA.summable n
      have htail0 : 0 ≤ ∑' γ, ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1) :=
        tsum_nonneg fun γ => tsum_nonneg fun m => pow_nonneg (hA.nonneg γ) _
      have hexp : Real.exp (-(-(2 * Real.log r₀) * (n : ℝ))) = r₀ ^ (2 * n) := by
        rw [show -(-(2 * Real.log r₀) * (n : ℝ)) = ((2 * n : ℕ) : ℝ) * Real.log r₀ by
          push_cast; ring, Real.exp_nat_mul, Real.exp_log hr₀0]
      rw [hexp]
      calc |ε n| ≤ K * ∑' γ, ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1) := hb
        _ ≤ |K| * ∑' γ, ∑' m : ℕ, ρ γ ^ (2 * (n + m) + 1) :=
          mul_le_mul_of_nonneg_right (le_abs_self K) htail0
        _ ≤ |K| * (r₀ ^ (2 * n) / (1 - r₀ ^ 2) * ∑' γ, ρ γ) :=
          mul_le_mul_of_nonneg_left ht (abs_nonneg K)
        _ = |K| * (∑' γ, ρ γ) / (1 - r₀ ^ 2) * r₀ ^ (2 * n) := by ring
    · rw [abs_zero]
      exact mul_nonneg hC (Real.exp_pos _).le
  · intro n hn
    obtain ⟨hl, -⟩ := hε n hn
    have hsq := hF.ruelle_eq_sq n hn
    dsimp only
    rw [if_pos hn]
    have hlog : Real.log |Rz n| = 2 * Real.log |((T n : ℤ) : ℝ)| := by
      rw [hsq, Real.log_pow, Real.log_abs]
      push_cast
      ring
    linarith

end QOU.Transcendental.SelbergRuelle.FriedTorsion
