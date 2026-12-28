import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# The damped Kelvin modes of the `q`-Laplacian

For a unit `q` of a commutative ring, with `q − q⁻¹` a unit, `z D_q` sends a function `f` of a unit
`z` to `(f (q z) − f (q⁻¹ z)) / (q − q⁻¹)`. The mode `zᵏ` is an eigenvector for every integer `k`.
Over the reals, with the assumed decay rate `γ = ν [k]² / (2 L²)` and `ν = ℏ / 2`, the decay time
is `4 L² / (ℏ [k]²)`, at most a constant times `q ^ (−2 k)`, and the damping factor at a fixed time
is at most the exponential of minus a constant times `q ^ (2 k)`.

Archimedean step: T3 `kelvin_every_item`.
-/

set_option autoImplicit false

namespace QOU.Transcendental.FluidDynamics.KelvinModes

/-- **Every item of the page on Kelvin modes.** The mode `zᵏ` is an eigenvector of `−(z D_q)²` with
eigenvalue `−[k]²`, and of `−Δ_q` with the units `ℏ / L²` with eigenvalue `[k]² ℏ / L²`. For real
`q > 1` and `k ≥ 1`: `[k] ≥ q ^ (k − 1)`; the two forms of the assumed decay rate agree; its
inverse is `4 L² / (ℏ [k]²)`, at most `(4 L² q² / ℏ) q ^ (−2 k)`; and for `t > 0` the damping
factor is at most `exp (−(t ℏ / (4 L² q²)) q ^ (2 k))`. -/
theorem kelvin_every_item :
    (∀ {R : Type*} [CommRing R] (q d : Rˣ), (d : R) = q - (q⁻¹ : Rˣ) → ∀ (k : ℤ) (h l : R),
      let D : (Rˣ → R) → Rˣ → R := fun f z => ((d⁻¹ : Rˣ) : R) * (f (q * z) - f (q⁻¹ * z))
      let N : R := ((d⁻¹ : Rˣ) : R) * (((q ^ k : Rˣ) : R) - ((q⁻¹ ^ k : Rˣ) : R))
      let e : Rˣ → R := fun z => ((z ^ k : Rˣ) : R)
      (∀ z, -D (D e) z = -N ^ 2 * e z) ∧
        ∀ z, h * Ring.inverse (l ^ 2) * D (D e) z = N ^ 2 * (h * Ring.inverse (l ^ 2)) * e z) ∧
    (∀ (q h L ν γ t : ℝ) (k : ℕ), 1 < q → 1 ≤ k → 0 < h → 0 < L → 0 < t → ν = h / 2 →
      γ = ν / 2 * ((q ^ k - q⁻¹ ^ k) / (q - q⁻¹)) ^ 2 / L ^ 2 →
      q ^ (k - 1) ≤ (q ^ k - q⁻¹ ^ k) / (q - q⁻¹) ∧
      γ = h / 4 * ((q ^ k - q⁻¹ ^ k) / (q - q⁻¹)) ^ 2 / L ^ 2 ∧
      1 / γ = 4 * L ^ 2 / (h * ((q ^ k - q⁻¹ ^ k) / (q - q⁻¹)) ^ 2) ∧
      1 / γ ≤ 4 * L ^ 2 * q ^ 2 / h * (q ^ (2 * k))⁻¹ ∧
      Real.exp (-t / (1 / γ)) ≤ Real.exp (-(t * h / (4 * L ^ 2 * q ^ 2) * q ^ (2 * k)))) := by
  refine ⟨?_, ?_⟩
  · intro R _ q d _ k h l D N e
    have h1 : ∀ z, D e z = N * e z := by
      intro z
      simp only [D, N, e, mul_zpow, Units.val_mul]
      ring
    have h2 : ∀ z, D (D e) z = N ^ 2 * e z := by
      intro z
      have : D e = fun z => N * e z := funext h1
      rw [this]
      have h3 : D (fun z => N * e z) z = N * D e z := by
        simp only [D]
        ring
      rw [h3, h1]
      ring
    exact ⟨fun z => by rw [h2]; ring, fun z => by rw [h2]; ring⟩
  · intro q h L ν γ t k hq hk hh hL ht hν hγ
    subst hν
    have q0 : 0 < q := one_pos.trans hq
    have qi1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    have qi0 : 0 < q⁻¹ := inv_pos.2 q0
    have hd : 0 < q - q⁻¹ := by linarith
    set N := (q ^ k - q⁻¹ ^ k) / (q - q⁻¹) with hN
    have hN1 : q ^ (k - 1) ≤ N := by
      rw [hN, le_div_iff₀ hd]
      obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
      rw [Nat.add_sub_cancel]
      have h1 : q⁻¹ ^ m ≤ 1 := pow_le_one₀ qi0.le qi1.le
      have h2 : (1 : ℝ) ≤ q ^ m := one_le_pow₀ hq.le
      have h3 : q⁻¹ ^ m * q⁻¹ ≤ q ^ m * q⁻¹ :=
        mul_le_mul_of_nonneg_right (h1.trans h2) qi0.le
      rw [pow_succ, pow_succ]
      linarith
    have hp : 0 < q ^ (k - 1) := pow_pos q0 _
    have hN0 : 0 < N := hp.trans_le hN1
    have hγ2 : γ = h / 4 * N ^ 2 / L ^ 2 := by rw [hγ]; ring
    have hγ0 : 0 < γ := by rw [hγ2]; positivity
    have hsq : q ^ (2 * k) ≤ q ^ 2 * N ^ 2 := by
      have h1 : q ^ (2 * k) = q ^ 2 * (q ^ (k - 1)) ^ 2 := by
        rw [← pow_mul, ← pow_add]
        congr 1
        omega
      rw [h1]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hp.le hN1 2) (sq_nonneg q)
    have hlow : h / (4 * L ^ 2 * q ^ 2) * q ^ (2 * k) ≤ γ := by
      calc h / (4 * L ^ 2 * q ^ 2) * q ^ (2 * k)
          ≤ h / (4 * L ^ 2 * q ^ 2) * (q ^ 2 * N ^ 2) :=
            mul_le_mul_of_nonneg_left hsq (by positivity)
        _ = γ := by
            rw [hγ2, div_mul_eq_mul_div, div_eq_div_iff (by positivity) (by positivity)]
            ring
    have hpos : 0 < h / (4 * L ^ 2 * q ^ 2) * q ^ (2 * k) := by positivity
    refine ⟨hN1, hγ2, ?_, ?_, ?_⟩
    · rw [hγ2, one_div, inv_div, div_eq_div_iff (by positivity) (by positivity)]
      ring
    · refine (one_div_le_one_div_of_le hpos hlow).trans (le_of_eq ?_)
      rw [one_div, mul_inv, inv_div]
    · rw [Real.exp_le_exp, div_div_eq_mul_div, div_one, neg_mul, neg_le_neg_iff]
      calc t * h / (4 * L ^ 2 * q ^ 2) * q ^ (2 * k)
          = t * (h / (4 * L ^ 2 * q ^ 2) * q ^ (2 * k)) := by ring
        _ ≤ t * γ := mul_le_mul_of_nonneg_left hlow ht.le

end QOU.Transcendental.FluidDynamics.KelvinModes
