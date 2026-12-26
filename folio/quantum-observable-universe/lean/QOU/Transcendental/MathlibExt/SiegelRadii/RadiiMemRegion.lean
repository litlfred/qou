import QOU.Transcendental.MathlibExt.SiegelRadii.ColumnsMem

/-!
# The Gram–Schmidt lengths on a Siegel set, step 8 of 9: `radii_mem_region`

The overview is in `QOU.Transcendental.MathlibExt.SiegelRadii`.

Archimedean step: T3 `GeneralLinear.radii_mem_region`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ} {c : ℝ}
  {g : (RealPoints 𝕜 (Fin (n + 1)))ˣ}

/-- The lengths are in the region of the torus coordinates. -/
theorem radii_mem_region (h : IsSiegel (place 𝕜 (n + 1)) c (pt g : RealPoints 𝕜 (Fin (n + 1))))
    {b ρ : ℝ} (hg : modulus ℝ g ∈ Icc b⁻¹ b) (hc : c ≤ ρ) (hb : b ≤ ρ) (hρ : 1 ≤ ρ) :
    radii (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1))) ∈ region (fun i => finrank ℝ (𝕜 i)) n ρ := by
  refine ⟨radii_pos g⁻¹, fun i i' k l hkl => radii_le h hc hρ i i' hkl, ?_⟩
  let P := ∏ i, (∏ j, radii (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1))) i j) ^ finrank ℝ (𝕜 i)
  have hP : 0 < P := Finset.prod_pos fun i _ =>
    pow_pos (Finset.prod_pos fun j _ => radii_pos g⁻¹ i j) _
  have hρ₀ := one_pos.trans_le hρ
  have h₁ : modulus ℝ g * P ^ (n + 1) = 1 := by
    rw [← modulus_eq_radii, ← modulus_mul, mul_inv_cancel, modulus, Units.val_one,
      LinearMap.mulLeft_one, LinearMap.det_id, abs_one]
  have h₂ : modulus ℝ g = (P ^ (n + 1))⁻¹ := eq_inv_of_mul_eq_one_left h₁
  have hb₀ : 0 < b := (modulus_pos (R := ℝ) g).trans_le hg.2
  rw [h₂] at hg
  have h₃ : P ^ (n + 1) ≤ ρ := ((inv_le_inv₀ hb₀ (pow_pos hP _)).1 hg.1).trans hb
  have h₄ : (P⁻¹) ^ (n + 1) ≤ ρ := by
    rw [inv_pow]
    exact hg.2.trans hb
  have h₅ {x : ℝ} (hx : 0 < x) (hx' : x ^ (n + 1) ≤ ρ) : x ≤ ρ := by
    by_contra h
    have h₆ := not_le.1 h
    exact absurd (h₆.trans_le (le_self_pow₀ (hρ.trans h₆.le) n.succ_ne_zero)) (not_lt.2 hx')
  exact ⟨(inv_le_comm₀ hρ₀ hP).2 (h₅ (inv_pos.2 hP) h₄), h₅ hP h₃⟩

end MathlibExt.GeneralLinear
