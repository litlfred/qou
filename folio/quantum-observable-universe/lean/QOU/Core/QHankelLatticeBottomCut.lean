/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelLatticeNegCut

/-!
# The bottom of the Jackson lattice on cuts (QHankel cut chain, stage 3e)

Stage 3e of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). No `tsum`, no real number.

At the lattice point `−(r + 1)` the unnormalised state is `τ^{−(r+1)} Φ(Q τ², Q^{−r})`. With
`σ τ = 1` (so `σ` reads `τ^{−1}`), stage 3b-ii's negative-side bound becomes a bound on the state
itself, and the large factor `σ^{r+1}` is absorbed by `|Q τ²|^{r+1}`:

* `bottom_state_bound`: for `0 < τ ≤ 1`, eventually in `n`,
  `c (1 − Q) |σ^{r+1} Φ_n(Q τ², Q^{−r})| ≤ 2 A Q^{r(r+1)/2} Q^{r+1} + ε`;
* `casoratian_of_state_bounds`: four states bounded by `β₁, …, β₄` (each through the factor
  `c (1 − Q)`) give `(c (1 − Q))² |x₁ x₂ − x₃ x₄| ≤ β₁ β₂ + β₃ β₄`.

Together they are the cut form of `casoratian_bottom_tendsto_zero`: every state at the bottom of
a window of width `M` is eventually below `2 A Q^{M}` plus any tolerance, and so is every product
in its Casoratian.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelLatticeBottomCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeCut QOU.Core.QHankelLatticeBoundsCut
  QOU.Core.QHankelLatticeNegCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **The state at the lattice point `−(r + 1)` on cuts.** With `σ τ = 1`, `0 < τ ≤ 1`:
eventually `c (1 − Q) |σ^{r+1} Φ_n(Q τ², Q^{−r})| ≤ 2 A Q^{r(r+1)/2} Q^{r+1} + ε`. -/
theorem bottom_state_bound [Archimedean K] {Q c A τ σ : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (hc0 : 0 ≤ c) (hc : ∀ n, c ≤ 2 * qPoch Q Q n)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A)
    (hτ0 : 0 < τ) (hτ1 : τ ≤ 1) (hστ : σ * τ = 1) (r : ℕ) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n, M ≤ n →
      c * (1 - Q) * |σ ^ (r + 1) * phiBox Q (Q * τ ^ 2) (Ring.inverse Q ^ r) n| ≤
        2 * A * (Q ^ ((r + 1) * r / 2) * Q ^ (r + 1)) + ε := by
  have hσ0 : 0 < σ := by
    by_contra h; push_neg at h; nlinarith
  have hτr : 0 < τ ^ (r + 1) := pow_pos hτ0 _
  have hστr : σ ^ (r + 1) * τ ^ (r + 1) = 1 := by rw [← mul_pow, hστ, one_pow]
  have ha : |Q * τ ^ 2| ≤ Q := by
    rw [abs_of_pos (by positivity)]
    exact mul_le_of_le_one_right hQ0.le (pow_le_one₀ hτ0.le hτ1)
  obtain ⟨M, hM⟩ := phiBox_neg_side_bound hU hQ0 hQ1 ha hc0 hc hA r (mul_pos hε hτr)
  refine ⟨M, fun n hn => ?_⟩
  have h := hM n hn
  have hA0 : 0 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    exact (eAbs_nonneg Q 0 0).trans this
  set Φ := phiBox Q (Q * τ ^ 2) (Ring.inverse Q ^ r) n
  set T := Q ^ ((r + 1) * r / 2)
  have hT0 : 0 ≤ T := pow_nonneg hQ0.le _
  have hpow : |Q * τ ^ 2| ^ (r + 1) = Q ^ (r + 1) * (τ ^ (r + 1) * τ ^ (r + 1)) := by
    rw [abs_of_pos (by positivity), mul_pow, ← pow_mul, ← mul_pow, ← sq, ← pow_mul]
  rw [hpow] at h
  have hσr0 : 0 ≤ σ ^ (r + 1) := pow_nonneg hσ0.le _
  rw [abs_mul, abs_of_nonneg hσr0]
  have hτle : τ ^ (r + 1) ≤ 1 := pow_le_one₀ hτ0.le hτ1
  calc c * (1 - Q) * (σ ^ (r + 1) * |Φ|) = σ ^ (r + 1) * (c * (1 - Q) * |Φ|) := by ring
    _ ≤ σ ^ (r + 1) * (2 * A * (T * (Q ^ (r + 1) * (τ ^ (r + 1) * τ ^ (r + 1)))) +
          ε * τ ^ (r + 1)) := mul_le_mul_of_nonneg_left h hσr0
    _ = 2 * A * (T * Q ^ (r + 1)) * τ ^ (r + 1) * (σ ^ (r + 1) * τ ^ (r + 1)) +
          ε * (σ ^ (r + 1) * τ ^ (r + 1)) := by ring
    _ = 2 * A * (T * Q ^ (r + 1)) * τ ^ (r + 1) + ε := by rw [hστr]; ring
    _ ≤ 2 * A * (T * Q ^ (r + 1)) * 1 + ε := by
        have : 0 ≤ 2 * A * (T * Q ^ (r + 1)) := by positivity
        nlinarith
    _ = 2 * A * (T * Q ^ (r + 1)) + ε := by ring

/-- **Casoratian products from state bounds:** if `d |xᵢ| ≤ βᵢ` with `d ≥ 0`, then
`d² |x₁ x₂ − x₃ x₄| ≤ β₁ β₂ + β₃ β₄`. -/
theorem casoratian_of_state_bounds {d x₁ x₂ x₃ x₄ β₁ β₂ β₃ β₄ : K} (hd : 0 ≤ d)
    (h₁ : d * |x₁| ≤ β₁) (h₂ : d * |x₂| ≤ β₂) (h₃ : d * |x₃| ≤ β₃) (h₄ : d * |x₄| ≤ β₄) :
    d ^ 2 * |x₁ * x₂ - x₃ * x₄| ≤ β₁ * β₂ + β₃ * β₄ := by
  have p₁ : 0 ≤ d * |x₁| := by positivity
  have p₂ : 0 ≤ d * |x₂| := by positivity
  have p₃ : 0 ≤ d * |x₃| := by positivity
  have p₄ : 0 ≤ d * |x₄| := by positivity
  have e12 := mul_le_mul h₁ h₂ p₂ (p₁.trans h₁)
  have e34 := mul_le_mul h₃ h₄ p₄ (p₃.trans h₃)
  have hsub := abs_sub (x₁ * x₂) (x₃ * x₄)
  have hd2 : 0 ≤ d ^ 2 := sq_nonneg d
  calc d ^ 2 * |x₁ * x₂ - x₃ * x₄| ≤ d ^ 2 * (|x₁ * x₂| + |x₃ * x₄|) :=
        mul_le_mul_of_nonneg_left hsub hd2
    _ = (d * |x₁|) * (d * |x₂|) + (d * |x₃|) * (d * |x₄|) := by
        rw [abs_mul, abs_mul]; ring
    _ ≤ β₁ * β₂ + β₃ * β₄ := add_le_add e12 e34

end QOU.Core.QHankelLatticeBottomCut
