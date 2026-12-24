import QOU.Transcendental.HyperbolicVolume.Cocycle.SumSVolFaces

/-!
# Signed cones over any vectors

`coneSign X` is the indicator function of the points of `H³` whose lift is a nonnegative combination
of `X₀, …, X₃`, with the sign of the determinant. For five vectors on one side of a hyperplane the
alternating sum of the signed cones of its faces is zero, almost everywhere. The vectors need not be
points of `H³` or ideal points. So the vertices of a truncated tetrahedron, which lie beyond
infinity, are allowed.

Archimedean step: T3 sum_coneSign_faces
-/

set_option autoImplicit false

open MeasureTheory Set QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The points whose lift is a nonnegative combination of `X₀, …, X₃`. -/
def cone (X : Fin 4 → ℝ × ℂ × ℝ) : Set H3 :=
  {p | ∃ μ : Fin 4 → ℝ, (∀ i, 0 ≤ μ i) ∧ liftH p = ∑ i, μ i • X i}

/-- The indicator function of the cone, with the sign of the determinant. -/
noncomputable def coneSign (X : Fin 4 → ℝ × ℂ × ℝ) (p : H3) : ℝ :=
  ((SignType.sign (det4 X) : SignType) : ℝ) * (cone X).indicator 1 p

/-- **The cocycle identity for signed cones** over five vectors on one side of a hyperplane. -/
theorem sum_coneSign_faces {X : Fin 5 → ℝ × ℂ × ℝ} {y : Fin 4 → ℝ} (hs : ∀ k, 0 < lin y (X k)) :
    ∀ᵐ p ∂H3.vol, ∑ j : Fin 5, (-1 : ℝ) ^ (j : ℕ) * coneSign (X ∘ j.succAbove) p = 0 := by
  have hae : ∀ᵐ p ∂H3.vol, ∀ i j, i ≠ j → p ∉ badSet X i j := by
    rw [ae_all_iff]; intro i; rw [ae_all_iff]; intro j
    by_cases hij : i = j
    · exact Filter.Eventually.of_forall fun p h => absurd hij h
    · filter_upwards [compl_mem_ae_iff.2 (vol_badSet X hij)] with p hp _ using hp
  filter_upwards [hae] with p hp
  by_cases hall : ∀ j : Fin 5, det4 (X ∘ j.succAbove) = 0
  · refine Finset.sum_eq_zero fun j _ => ?_
    rw [coneSign, hall j, sign_zero]; simp
  push_neg at hall
  obtain ⟨j0, hD0⟩ := hall
  set l : Fin 5 → ℝ := fun j => (-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove) with hl
  have hrel : ∑ k, l k • X k = 0 := plucker X
  obtain ⟨c, hc⟩ := exists_coords_of_det4_ne_zero hD0 (liftH p)
  set m : Fin 5 → ℝ := Fin.insertNth j0 0 c with hmdef
  have hm : ∑ k, m k • X k = liftH p := by
    rw [Fin.sum_univ_succAbove _ j0]
    simp only [m, Fin.insertNth_apply_same, zero_smul, zero_add, Fin.insertNth_apply_succAbove]
    exact hc
  have hsum : ∑ k, l k * lin y (X k) = 0 := by rw [← lin_fsum, hrel, lin_zero]
  have hl0 : l j0 ≠ 0 := mul_ne_zero (pow_ne_zero _ (by norm_num)) hD0
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := exists_pos_neg hsum (mul_ne_zero hl0 (hs j0).ne')
  have hpos : ∃ i, 0 < l i := ⟨a, (pos_iff_pos_of_mul_pos ha).2 (hs a)⟩
  have hneg : ∃ i, l i < 0 := ⟨b, by
    by_contra h
    exact absurd hb (not_lt.2 (mul_nonneg (not_lt.1 h) (hs b).le))⟩
  have hgen : Generic m l := generic_of_real fun i j hij t hi hj =>
    hp i j hij ⟨fun k => m k + t * l k, hi, hj, (sum_add_mul_smul X hm hrel t).symm⟩
  have hmemF : ∀ j, p ∈ cone (X ∘ j.succAbove) ↔ OnFacet m l j := by
    intro j
    rw [onFacet_iff_real]
    constructor
    · rintro ⟨μ, hμ, hpμ⟩
      set ν : Fin 5 → ℝ := Fin.insertNth j 0 μ with hνdef
      have hν : ∑ k, ν k • X k = liftH p := by
        rw [Fin.sum_univ_succAbove _ j]
        simp only [ν, Fin.insertNth_apply_same, zero_smul, zero_add,
          Fin.insertNth_apply_succAbove]
        rw [hpμ]; rfl
      set s := (ν j0 - m j0) / l j0
      have hρ : ∑ k, (ν k - m k - s * l k) • X k = 0 := by
        simp only [sub_smul, Finset.sum_sub_distrib, mul_smul, ← Finset.smul_sum, hν, hm, hrel,
          smul_zero, sub_self]
      have hρ0 : ν j0 - m j0 - s * l j0 = 0 := by
        simp only [s]; rw [div_mul_cancel₀ _ hl0]; ring
      have hz := relation_eq_zero hD0 hρ hρ0
      have hνk : ∀ k, ν k = m k + s * l k := fun k => by
        have := congr_fun hz k; simp only [Pi.zero_apply] at this; linarith
      refine ⟨s, ?_, fun k => ?_⟩
      · rw [← hνk]; simp [ν]
      · rw [← hνk]
        by_cases hk : k = j
        · rw [hk]; simp [ν]
        · obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hk
          simp only [ν, Fin.insertNth_apply_succAbove]; exact hμ a
    · rintro ⟨t, ht0, htpos⟩
      have hν := sum_add_mul_smul X hm hrel t
      refine ⟨fun a => m (j.succAbove a) + t * l (j.succAbove a), fun a => htpos _, ?_⟩
      rw [← hν, Fin.sum_univ_succAbove _ j, ht0, zero_smul, zero_add]
      rfl
  have key := sum_sign_mul_onFacet hpos hneg hgen
    (fun j => (cone (X ∘ j.succAbove)).indicator 1 p)
    (fun j hF => Set.indicator_of_mem ((hmemF j).2 hF) _)
    (fun j hF => Set.indicator_of_notMem (fun h => hF ((hmemF j).1 h)) _)
  rw [← key]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [coneSign, ← mul_assoc]
  congr 1
  exact (coe_sign_neg_one_pow_mul _ _).symm

end QOU.HyperbolicVolume
