import QOU.Transcendental.MathlibExt.SiegelRadii.RadiiMemRegion

/-!
# The Gram–Schmidt lengths on a Siegel set

Let `g` be in a Siegel set of the product of the groups `GL_N(𝕜ᵢ)`, with bounded determinant.  Then
the lengths `r i j` of the Gram–Schmidt vectors of `g⁻¹ e_j` at the place `i` lie in the region of
the torus coordinates, the Gram–Schmidt coefficients are bounded, and the weight of `g` is at most a
constant times the quotient of the last by the first length at any place.

* `GeneralLinear.radii`: the lengths.
* `GeneralLinear.exists_weight_le`: the estimates.

Archimedean step: T1 `GeneralLinear.exists_weight_le`
-/

namespace MathlibExt.GeneralLinear

open Set HermitianSquares UnitModulus SquareIntegrableForms GramCoordinates FrameIntegral
  TorusIntegral Module EquivariantDecomposition

variable {ι : Type} [Fintype ι] {𝕜 : ι → Type} [∀ i, RCLike (𝕜 i)] {n : ℕ} {c : ℝ}
  {g : (RealPoints 𝕜 (Fin (n + 1)))ˣ}

variable (𝕜 n) in
/-- **The weight on a Siegel set** is at most a constant times the quotient of the last by the first
length at any place. -/
theorem exists_weight_le (hc : 0 ≤ c) {ρ : ℝ} (hcρ : c ≤ ρ) (hρ : 1 ≤ ρ) (i₀ : ι) : ∃ C, 0 ≤ C ∧
    ∀ g : (RealPoints 𝕜 (Fin (n + 1)))ˣ,
      IsSiegel (place 𝕜 (n + 1)) c (pt g : RealPoints 𝕜 (Fin (n + 1))) →
        weight g ≤ C * (radii (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1))) i₀ (Fin.last n) *
          (radii (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1))) i₀ 0)⁻¹) := by
  choose C hC h using fun i => exists_norm_le (𝕜 i) (n + 1) (c := 2 * c) (by linarith)
  let D := ∑ i, C i
  have hD : 0 ≤ D := Finset.sum_nonneg fun i _ => hC i
  have hCD (i : ι) : C i ≤ D := Finset.single_le_sum (fun i _ => hC i) (Finset.mem_univ i)
  have hρ₀ := one_pos.trans_le hρ
  refine ⟨D * ρ * (D * ρ), by positivity, fun g hg => ?_⟩
  let r := radii (↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1)))
  have hr := radii_pos g⁻¹
  have hk (i : ι) : ∀ k < n + 1, ∀ l < n + 1, k < l →
      ‖coord (stdVec (𝕜 i) (n + 1)) (normSq (unitAt g⁻¹ i)) k l‖ ≤ 2 * c :=
    fun k hk l hl _ => norm_coord_le hg i ⟨k, hk⟩ ⟨l, hl⟩
  have hlen (i : ι) (k : ℕ) (hk : k < n + 1) :
      RCLike.re (len (stdVec (𝕜 i) (n + 1)) (normSq (unitAt g⁻¹ i)) k) = r i ⟨k, hk⟩ ^ 2 := by
    rw [len_normSq _ hk, RCLike.ofReal_re]
    rfl
  have h₁ : ‖(↑g⁻¹ : RealPoints 𝕜 (Fin (n + 1)))‖ ≤ D * (ρ * r i₀ (Fin.last n)) := by
    have h₀ : 0 ≤ ρ * r i₀ (Fin.last n) := mul_nonneg hρ₀.le (hr _ _).le
    refine (pi_norm_le_iff_of_nonneg (mul_nonneg hD h₀)).2 fun i => ?_
    refine ((h i (unitAt g⁻¹ i) (hk i)).1 _ (fun k hk => ?_) h₀).trans
      (mul_le_mul_of_nonneg_right (hCD i) h₀)
    rw [hlen i k hk]
    exact pow_le_pow_left₀ (hr _ _).le (radii_le hg hcρ hρ i i₀ (Fin.le_last _)) 2
  have h₂ : ‖(g : RealPoints 𝕜 (Fin (n + 1)))‖ ≤ D * (ρ⁻¹ * r i₀ 0)⁻¹ := by
    have h₀ : 0 < ρ⁻¹ * r i₀ 0 := mul_pos (inv_pos.2 hρ₀) (hr _ _)
    refine (pi_norm_le_iff_of_nonneg (mul_nonneg hD (inv_nonneg.2 h₀.le))).2 fun i => ?_
    have h₃ : (↑(unitAt g⁻¹ i)⁻¹ : Op (𝕜 i) (n + 1)) = (g : RealPoints 𝕜 (Fin (n + 1))) i := by
      rw [unitAt, ← map_inv, inv_inv]
      rfl
    have h₄ := ((h i (unitAt g⁻¹ i) (hk i)).2 _ (fun k hk => ?_) h₀).trans
      (mul_le_mul_of_nonneg_right (hCD i) (inv_nonneg.2 h₀.le))
    · rw [h₃] at h₄
      exact h₄
    · rw [hlen i k hk]
      exact pow_le_pow_left₀ h₀.le
        ((inv_mul_le_iff₀ hρ₀).2 (radii_le hg hcρ hρ i₀ i (Fin.zero_le _))) 2
  refine (mul_le_mul h₂ h₁ (norm_nonneg _) ((norm_nonneg _).trans h₂)).trans_eq ?_
  rw [mul_inv, inv_inv]
  ring

end MathlibExt.GeneralLinear
