import QOU.Transcendental.MathlibExt.RothSiegelBound.CeilSiegelHeightLe

/-!
# `RothSiegelBound`: `Γ_m` height clause from a floor on `H₀`

Split from `QOU.Transcendental.MathlibExt.RothSiegelBound` so that each module carries one
archimedean step (issue #12834, bean `qou-tnz0`).

Archimedean step: T3 hbound_of_height_floor
-/

open NumberField Finset
open scoped RothSiegelNorm

namespace MvPolynomial

variable {K : Type*} [Field K] [NumberField K] {m : ℕ}

open private c from Mathlib.NumberTheory.NumberField.House in
/-- **`Γ_m`'s height clause, from a floor on the heights.**  Everything the clause needs, reduced
to `C₀^{mq}·W^{2m²q} ≤ H₀` — a condition the selection's own floor parameter can be set to. -/
theorem hbound_of_height_floor [DecidableEq (K →+* ℂ)]
    (H : Fin m → ℕ) (N : ℕ) (α : Fin m → 𝓞 K) (μ : ℚ) {B : ℝ} (hB1 : 1 ≤ B)
    (hα : ∀ h, house ((algebraMap (𝓞 K) K) (α h)) ≤ B)
    (hE : 2 * Fintype.card ({i // i ∈ (idxBoxF (rothDegrees H N)).filter
            (fun i => idxWeight (rothDegrees H N) i ≤ μ)}
            × Module.Free.ChooseBasisIndex ℤ (𝓞 K))
          ≤ Fintype.card {n // n ∈ idxBoxF (rothDegrees H N)})
    {C₀ W : ℤ} (hC₀1 : 1 ≤ C₀) (hC₀ : c K ≤ (C₀ : ℝ)) (hW1 : 1 ≤ W) (hW : 4 * B ≤ (W : ℝ))
    {p q : ℕ} (hp : 1 ≤ p)
    (hmono : ∀ j k : Fin m, (j : ℕ) ≤ (k : ℕ) → H j ≤ H k)
    (hH2 : ∀ h, 2 ≤ H h)
    (hr₀ : ∀ j : Fin m, (j : ℕ) = 0 → 1 ≤ rothDegrees H N j)
    (hfloor : ∀ j : Fin m, (j : ℕ) = 0 →
      C₀ ^ (m * q) * W ^ (2 * m * m * q) ≤ (H j : ℤ)) :
    ∀ j : Fin m, (j : ℕ) = 0 →
      (⌈siegelHeight (rothDegrees H N) α μ⌉ : ℤ) ^ (m * q)
        ≤ (H j : ℤ) ^ (rothDegrees H N j * p) := by
  intro j hj
  have hsh0 : (0 : ℝ) ≤ siegelHeight (rothDegrees H N) α μ := by
    rw [siegelHeight]
    exact Real.rpow_nonneg (by positivity) _
  have hone : (1 : ℤ) ≤ C₀ ^ (m * q) * W ^ (2 * m * m * q) := by
    have h1 : (1 : ℤ) ≤ C₀ ^ (m * q) := one_le_pow₀ hC₀1
    have h2 : (1 : ℤ) ≤ W ^ (2 * m * m * q) := one_le_pow₀ hW1
    nlinarith
  have hdj : rothDegrees H N j = Nat.log (H j) N := by rw [rothDegrees, if_pos hj]
  have hsum : ∑ h, rothDegrees H N h ≤ 2 * m * rothDegrees H N j := by
    have hb : 1 < H j := lt_of_lt_of_le one_lt_two (hH2 j)
    have hle : ∀ h, H j ≤ H h := fun h => hmono j h (by omega)
    have h1 := sum_rothDegrees_le H N (H j) hb hle
    have h2 := hr₀ j hj
    rw [hdj] at h2 ⊢
    calc ∑ h, rothDegrees H N h ≤ m * (Nat.log (H j) N + 1) := h1
      _ ≤ m * (2 * Nat.log (H j) N) := Nat.mul_le_mul le_rfl (by omega)
      _ = 2 * m * Nat.log (H j) N := by ring
  exact pow_le_pow_of_height (Int.ceil_nonneg hsh0)
    (ceil_siegelHeight_le (rothDegrees H N) α μ hB1 hα hE hC₀1 hC₀ hW)
    hC₀1 hW1 hsum (hr₀ j hj) (le_pow_of_le hone hp (hfloor j hj))

end MvPolynomial
