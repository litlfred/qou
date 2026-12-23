import QOU.Transcendental.MathlibExt.ReebFlow.Slices.HasDerivAtCurve

/-!
# Slices, step 5 of 5: `exists_curve`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Slices.ExistsPerturbation`.

Archimedean step: T3 exists_curve
-/

set_option autoImplicit false

open Set Complex Topology

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.TimeSlots MathlibExt.ReebSphere

variable (n : ℕ) (h : ℕ → ℝ × ℝ → ℝ)

variable {n h}

/-- **One turn of the circle runs through the whole list of flows.** For a finite list of Hamiltonians and
a radius `M` there is a scale such that, for every larger one, a single perturbation carries `p / N` to
`q / N` in one turn whenever the flows of the list, one after the other, carry `p` to `q` inside the ball
of radius `M`. Nothing moves during the first sixth of the turn, nor during its second half. -/
theorem exists_curve (L : List (ℝ × ℝ → ℝ)) (hL : ∀ f ∈ L, Good f) (M : ℝ) :
    ∃ N₀ : ℕ, 0 < N₀ ∧ ∀ N : ℕ, N₀ ≤ N → ∃ K : Perturbation, ∀ p q : ℝ × ℝ, ‖p‖ ≤ M → Path M L p q →
      ∃ z : ℝ → ℂ, (∀ θ ∈ Icc Real.pi (2 * Real.pi), z θ = toC ((N : ℝ)⁻¹ • q)) ∧
        (∀ θ ∈ Icc 0 (Real.pi / 3), z θ = toC ((N : ℝ)⁻¹ • p)) ∧
        ∀ θ ∈ Icc 0 (2 * Real.pi), ‖z θ‖ ≤ 1 / 2 ∧ HasDerivAt z (K.Y (cexp (θ * I), z θ)) θ := by
  have hg : ∀ j, Good (L.getD j 0) := fun j => by
    by_cases hj : j < L.length
    · rw [show L.getD j 0 = L[j] by simp [List.getD, hj]]; exact hL _ (List.getElem_mem hj)
    · rw [show L.getD j 0 = 0 by simp [List.getD, not_lt.1 hj]]
      exact ⟨contDiff_const, HasCompactSupport.zero⟩
  obtain ⟨N₁, hN₁, H⟩ : ∃ N₁ : ℕ, 0 < N₁ ∧ ∀ N, N₁ ≤ N → ∃ K : Perturbation, K.κ = ham L.length (fun j => L.getD j 0) N := by
    obtain ⟨N₁, H⟩ := Filter.eventually_atTop.1 (exists_perturbation (n := L.length) hg)
    exact ⟨N₁ + 1, N₁.succ_pos, fun N hN => H N (by omega)⟩
  obtain ⟨N₂, hN₂⟩ := exists_nat_ge (4 * M)
  refine ⟨max N₁ N₂, lt_max_of_lt_left hN₁, fun N hN => ?_⟩
  obtain ⟨K, hK⟩ := H N ((le_max_left _ _).trans hN)
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hN₁.trans_le ((le_max_left _ _).trans hN)
  have hNM : 4 * M ≤ N := hN₂.trans (by exact_mod_cast (le_max_right _ _).trans hN)
  refine ⟨K, fun p q hp hpq => ?_⟩
  obtain ⟨P, γ, hP0, hPn, hP, hγ⟩ := Path.pieces hpq hp
  set n := L.length with hn
  have h0 := fun j hj => (hγ j hj).1
  have h1 := fun j hj => (hγ j hj).2.1
  have hd := fun j hj t ht => ((hγ j hj).2.2 t ht).1
  have hb := fun j hj t ht => ((hγ j hj).2.2 t ht).2
  have hπ := Real.pi_pos
  refine ⟨fun θ => toC ((N : ℝ)⁻¹ • curve n P γ θ), fun θ hθ => ?_, fun θ hθ => ?_, fun θ hθ => ⟨?_, ?_⟩⟩
  · have : curve n P γ θ = q := by
      have e : ∑ j ∈ Finset.range n, (γ j (σ n j θ) - P j) = P n - P 0 := by
        rw [← Finset.sum_range_sub]
        exact Finset.sum_congr rfl fun j hj => by
          rw [Finset.mem_range] at hj
          rw [σ_eq_one hj hθ.1 hθ.2, h1 j hj]
      rw [curve, e, ← hPn]; abel
    simp only [this]
  · have : curve n P γ θ = p := by
      rw [curve, hP0, Finset.sum_eq_zero, add_zero]
      intro j hj
      rw [Finset.mem_range] at hj
      rw [σ_eq_zero hj hθ.1 hθ.2, h0 j hj, sub_self]
    simp only [this]
  · refine (norm_toC_le _).trans ?_
    have := norm_curve_le hP h0 h1 hb hθ.1 hθ.2
    rw [norm_smul, norm_inv, Real.norm_eq_abs, abs_of_pos hN0, inv_mul_eq_div]
    have : ‖curve n P γ θ‖ / N ≤ 1 / 4 := by rw [div_le_iff₀ hN0]; linarith
    linarith
  · have hs : scale N (cexp (θ * I), toC ((N : ℝ)⁻¹ • curve n P γ θ)) = curve n P γ θ := by
      rw [scale_apply]
      ext <;> simp [hN0.ne']
    have h2 := (hasDerivAt_curve h0 h1 hd hθ.1 hθ.2).const_smul (N : ℝ)⁻¹
    have h3 := (equivRealProdCLM.symm : ℝ × ℝ →L[ℝ] ℂ).hasFDerivAt.comp_hasDerivAt θ h2
    rw [Perturbation.Y, hK, halfField_ham hg hN0.ne', hs]
    simp only [toC_eq]
    exact h3

end MathlibExt.SliceFlow

end
