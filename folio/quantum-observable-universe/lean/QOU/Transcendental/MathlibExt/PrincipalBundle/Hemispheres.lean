import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The two hemispheres as images of the plane

`exists_hemispheres`: the unit sphere of `ℝ³` has a projection `ρ` to the plane, with values in the
square `[−1, 1]²`, and two maps `u, v` of the plane to the sphere such that `u (ρ x) = x` on the
upper hemisphere, `v (ρ x) = x` on the lower one, and `u = v` on the unit circle. Here `ρ` forgets
the third coordinate, and `u, v` retract the plane radially onto the unit disc and then lift the
disc to the hemisphere.

Archimedean step: T3 exists_hemispheres
-/

namespace PrincipalBundle

open Set Metric

/-- The projection of the sphere to the plane, and the two hemispheres as images of the plane. -/
theorem exists_hemispheres :
    ∃ (ρ : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 → ℝ × ℝ)
      (u v : ℝ × ℝ → sphere (0 : EuclideanSpace ℝ (Fin 3)) 1),
      Continuous ρ ∧ Continuous u ∧ Continuous v ∧
      (∀ x, ρ x ∈ Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1) ∧
      (∀ x, 0 ≤ x.1 2 → u (ρ x) = x) ∧ (∀ x, x.1 2 ≤ 0 → v (ρ x) = x) ∧
      (∀ z : ℝ × ℝ, z.1 ^ 2 + z.2 ^ 2 = 1 → u z = v z) ∧
      ∀ x, x.1 2 = 0 → (ρ x).1 ^ 2 + (ρ x).2 ^ 2 = 1 := by
  have eqn : ∀ x : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
      x.1 0 ^ 2 + x.1 1 ^ 2 + x.1 2 ^ 2 = 1 := fun x => by
    have h := x.2
    rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_eq, Real.sqrt_eq_one,
      Fin.sum_univ_three] at h
    simpa using h
  have coord : ∀ i : Fin 3,
      Continuous fun x : sphere (0 : EuclideanSpace ℝ (Fin 3)) 1 => x.1 i := fun i =>
    (EuclideanSpace.proj (𝕜 := ℝ) i).continuous.comp continuous_subtype_val
  -- the factor of the radial retraction onto the unit disc
  let c : ℝ × ℝ → ℝ := fun z => (max 1 √(z.1 ^ 2 + z.2 ^ 2))⁻¹
  have hc : Continuous c := Continuous.inv₀ (by fun_prop) fun z => (lt_max_of_lt_left one_pos).ne'
  have hc1 : ∀ z : ℝ × ℝ, z.1 ^ 2 + z.2 ^ 2 ≤ 1 → c z = 1 := fun z hz => by
    simp only [c, max_eq_left (Real.sqrt_le_one.2 hz), inv_one]
  have hcle : ∀ z, (c z * z.1) ^ 2 + (c z * z.2) ^ 2 ≤ 1 := fun z => by
    have hm : 0 < max 1 √(z.1 ^ 2 + z.2 ^ 2) := lt_max_of_lt_left one_pos
    have h1 : z.1 ^ 2 + z.2 ^ 2 ≤ (max 1 √(z.1 ^ 2 + z.2 ^ 2)) ^ 2 := by
      calc z.1 ^ 2 + z.2 ^ 2 = √(z.1 ^ 2 + z.2 ^ 2) ^ 2 := (Real.sq_sqrt (by positivity)).symm
        _ ≤ _ := pow_le_pow_left₀ (Real.sqrt_nonneg _) (le_max_right _ _) 2
    have : (c z * z.1) ^ 2 + (c z * z.2) ^ 2 =
        (z.1 ^ 2 + z.2 ^ 2) / (max 1 √(z.1 ^ 2 + z.2 ^ 2)) ^ 2 := by
      simp only [c]; field_simp
    rw [this]
    exact div_le_one_of_le₀ h1 (by positivity)
  -- the lift to the hemisphere of sign `ε`
  have hemi : ∀ ε : ℝ, ε ^ 2 = 1 → ∃ u : ℝ × ℝ → sphere (0 : EuclideanSpace ℝ (Fin 3)) 1,
      Continuous u ∧ (∀ x, 0 ≤ ε * x.1 2 → u (x.1 0, x.1 1) = x) ∧
      ∀ z : ℝ × ℝ, z.1 ^ 2 + z.2 ^ 2 = 1 → (u z).1 = !₂[z.1, z.2, 0] := by
    intro ε hε
    refine ⟨fun z => ⟨!₂[c z * z.1, c z * z.2, ε * √(1 - ((c z * z.1) ^ 2 + (c z * z.2) ^ 2))], ?_⟩,
      ?_, fun x hx => ?_, fun z hz => ?_⟩
    · rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_eq, Real.sqrt_eq_one, Fin.sum_univ_three]
      have h : (c z * z.1) ^ 2 + (c z * z.2) ^ 2 +
          (ε * √(1 - ((c z * z.1) ^ 2 + (c z * z.2) ^ 2))) ^ 2 = 1 := by
        rw [mul_pow ε, hε, Real.sq_sqrt (sub_nonneg.2 (hcle z)), one_mul, add_sub_cancel]
      simpa only [Real.norm_eq_abs, sq_abs, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] using h
    · refine Continuous.subtype_mk ?_ _
      refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
      fin_cases i <;> simp <;> fun_prop
    · have h := eqn x
      have hs : c (x.1 0, x.1 1) = 1 := hc1 _ (by dsimp only; nlinarith [sq_nonneg (x.1 2)])
      have hr : 1 - (x.1 0 ^ 2 + x.1 1 ^ 2) = (ε * x.1 2) ^ 2 := by rw [mul_pow, hε]; linarith
      have h2 : ε * √(1 - (x.1 0 ^ 2 + x.1 1 ^ 2)) = x.1 2 := by
        rw [hr, Real.sqrt_sq hx, ← mul_assoc, ← sq, hε, one_mul]
      refine Subtype.ext ?_
      ext i
      simp only [hs, one_mul]
      fin_cases i
      · rfl
      · rfl
      · exact h2
    · simp [hc1 z hz.le, hz]
  obtain ⟨u, hu, hu', hu''⟩ := hemi 1 (by norm_num)
  obtain ⟨v, hv, hv', hv''⟩ := hemi (-1) (by norm_num)
  refine ⟨fun x => (x.1 0, x.1 1), u, v, (coord 0).prodMk (coord 1), hu, hv, fun x => ?_,
    fun x hx => hu' x (by simpa using hx), fun x hx => hv' x (by linarith),
    fun z hz => Subtype.ext ((hu'' z hz).trans (hv'' z hz).symm), fun x hx => ?_⟩
  · have h := eqn x
    refine ⟨abs_le.1 (abs_le_one_iff_mul_self_le_one.2 ?_),
      abs_le.1 (abs_le_one_iff_mul_self_le_one.2 ?_)⟩ <;>
    dsimp only <;> nlinarith [sq_nonneg (x.1 0), sq_nonneg (x.1 1), sq_nonneg (x.1 2)]
  · have h := eqn x
    rw [hx] at h
    simpa using h

end PrincipalBundle
