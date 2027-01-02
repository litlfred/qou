import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralAffine
import QOU.Transcendental.HyperbolicVolume.Neumann.IntegralDiv

/-!
# The divergence theorem on a tetrahedron

Archimedean step: T3 integral_div_corner
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- **The divergence theorem on the tetrahedron** with the vertices `0, e₀, e₁, e₂`. -/
theorem integral_div_corner {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 3 ⊆ U)
    (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) U) :
    ∫ p in corner ℝ 3, div W p = (∫ r in corner ℝ 2, (W ![1 - r 0 - r 1, r 0, r 1] 0 + W ![1 - r 0 - r 1, r 0, r 1] 1 + W ![1 - r 0 - r 1, r 0, r 1] 2)) -
      (∫ r in corner ℝ 2, W ![0, r 0, r 1] 0) - (∫ r in corner ℝ 2, W ![r 0, 0, r 1] 1) - ∫ r in corner ℝ 2, W ![r 0, r 1, 0] 2 := by
  have hcU : ∀ i : Fin 3, IntegrableOn (fun x => fderiv ℝ (fun q => W q i) x (Pi.single i 1)) (corner ℝ 3) := fun i =>
    ((((hW i).continuousOn_fderiv_of_isOpen hU le_rfl).clm_apply continuousOn_const).mono hS).integrableOn_compact (isCompact_corner _)
  have hmem : ∀ x : Fin 3 → ℝ, 0 ≤ x 0 → 0 ≤ x 1 → 0 ≤ x 2 → x 0 + x 1 + x 2 ≤ 1 → x ∈ U := fun x h0 h1 h2 h3 =>
    hS ⟨fun j => by fin_cases j <;> assumption, by rwa [Fin.sum_univ_three]⟩
  have hr : ∀ r ∈ corner ℝ 2, 0 ≤ r 0 ∧ 0 ≤ r 1 ∧ r 0 + r 1 ≤ 1 := fun r h => ⟨h.1 0, h.1 1, by have := h.2; rwa [Fin.sum_univ_two] at this⟩
  have hint : ∀ (i : Fin 3) (φ : (Fin 2 → ℝ) → Fin 3 → ℝ), Continuous φ → (∀ r ∈ corner ℝ 2, φ r ∈ U) → IntegrableOn (fun r => W (φ r) i) (corner ℝ 2) :=
    fun i φ h1 h2 => ((hW i).continuousOn.comp h1.continuousOn h2).integrableOn_compact (isCompact_corner 2)
  have c0 : ∀ (i : Fin 3), IntegrableOn (fun r => W ![1 - r 0 - r 1, r 0, r 1] i) (corner ℝ 2) := fun i => hint i _ (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) fun r h => by
    obtain ⟨h0, h1, h2⟩ := hr r h
    exact hmem _ (by simp; linarith) h0 h1 (by simp; linarith)
  have c1 : ∀ (i : Fin 3), IntegrableOn (fun r => W ![0, r 0, r 1] i) (corner ℝ 2) := fun i => hint i _ (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) fun r h => by
    obtain ⟨h0, h1, h2⟩ := hr r h
    exact hmem _ (by simp) h0 h1 (by simpa using h2)
  have c2 : ∀ (i : Fin 3), IntegrableOn (fun r => W ![r 0, 0, r 1] i) (corner ℝ 2) := fun i => hint i _ (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) fun r h => by
    obtain ⟨h0, h1, h2⟩ := hr r h
    exact hmem _ h0 (by simp) h1 (by simpa using h2)
  have c3 : ∀ (i : Fin 3), IntegrableOn (fun r => W ![r 0, r 1, 0] i) (corner ℝ 2) := fun i => hint i _ (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) fun r h => by
    obtain ⟨h0, h1, h2⟩ := hr r h
    exact hmem _ h0 h1 (by simp) (by simpa using h2)
  have c4 : ∀ (i : Fin 3), IntegrableOn (fun r => W ![r 0, 1 - r 0 - r 1, r 1] i) (corner ℝ 2) := fun i => hint i _ (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) fun r h => by
    obtain ⟨h0, h1, h2⟩ := hr r h
    exact hmem _ h0 (by simp; linarith) h1 (by simp; linarith)
  have c5 : ∀ (i : Fin 3), IntegrableOn (fun r => W ![r 0, r 1, 1 - r 0 - r 1] i) (corner ℝ 2) := fun i => hint i _ (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) fun r h => by
    obtain ⟨h0, h1, h2⟩ := hr r h
    exact hmem _ h0 h1 (by simp; linarith) (by simp)
  -- the ends of the segments
  have i0 : ∀ (t : ℝ) (r : Fin 2 → ℝ), (0 : Fin 3).insertNth t r = ![t, r 0, r 1] := fun t r => by
    funext j; fin_cases j <;> rfl
  have i1 : ∀ (t : ℝ) (r : Fin 2 → ℝ), (1 : Fin 3).insertNth t r = ![r 0, t, r 1] := fun t r => by
    funext j; fin_cases j <;> rfl
  have i2 : ∀ (t : ℝ) (r : Fin 2 → ℝ), (2 : Fin 3).insertNth t r = ![r 0, r 1, t] := fun t r => by
    funext j; fin_cases j <;> rfl
  have e0 := integral_partial_corner (0 : Fin 3) hU hS (hW 0)
  have e1 := integral_partial_corner (1 : Fin 3) hU hS (hW 1)
  have e2 := integral_partial_corner (2 : Fin 3) hU hS (hW 2)
  simp only [Fin.sum_univ_two, i0, i1, i2, ← sub_sub] at e0 e1 e2
  rw [integral_sub (c0 0) (c1 0)] at e0
  rw [integral_sub (c4 1) (c2 1)] at e1
  rw [integral_sub (c5 2) (c3 2)] at e2
  have k1 : ∫ r in corner ℝ 2, W ![r 0, 1 - r 0 - r 1, r 1] 1 = ∫ r in corner ℝ 2, W ![1 - r 0 - r 1, r 0, r 1] 1 := by
    have h := integral_corner_two_comp (a := -1) (b := -1) (c := 0) (d := 1) (e := 1) (f := 0) (by norm_num) (by
      ext r
      constructor
      · rintro ⟨r', h, rfl⟩
        obtain ⟨h0, h1, h2⟩ := hr r' h
        exact ⟨fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_two]; simp; linarith⟩
      · intro h
        obtain ⟨h0, h1, h2⟩ := hr r h
        refine ⟨![1 - r 0 - r 1, r 1], ⟨fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_two]; simp; linarith⟩, ?_⟩
        funext j; fin_cases j <;> simp <;> ring) (fun r => W ![1 - r 0 - r 1, r 0, r 1] 1)
    rw [← h]
    refine setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r _ => ?_
    show _ = W ![1 - (1 + -1 * r 0 + -1 * r 1) - (0 + 0 * r 0 + 1 * r 1), 1 + -1 * r 0 + -1 * r 1, 0 + 0 * r 0 + 1 * r 1] 1
    congr 2 <;> ring_nf
  have k2 : ∫ r in corner ℝ 2, W ![r 0, r 1, 1 - r 0 - r 1] 2 = ∫ r in corner ℝ 2, W ![1 - r 0 - r 1, r 0, r 1] 2 := by
    have h := integral_corner_two_comp (a := 0) (b := 1) (c := -1) (d := -1) (e := 0) (f := 1) (by norm_num) (by
      ext r
      constructor
      · rintro ⟨r', h, rfl⟩
        obtain ⟨h0, h1, h2⟩ := hr r' h
        exact ⟨fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_two]; simp; linarith⟩
      · intro h
        obtain ⟨h0, h1, h2⟩ := hr r h
        refine ⟨![1 - r 0 - r 1, r 0], ⟨fun j => by fin_cases j <;> simp <;> linarith, by rw [Fin.sum_univ_two]; simp; linarith⟩, ?_⟩
        funext j; fin_cases j <;> simp <;> ring) (fun r => W ![1 - r 0 - r 1, r 0, r 1] 2)
    rw [← h]
    refine setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r _ => ?_
    show _ = W ![1 - (0 + 0 * r 0 + 1 * r 1) - (1 + -1 * r 0 + -1 * r 1), 0 + 0 * r 0 + 1 * r 1, 1 + -1 * r 0 + -1 * r 1] 2
    congr 2 <;> ring_nf
  have h5 : ∫ p in corner ℝ 3, div W p = (∫ x in corner ℝ 3, fderiv ℝ (fun q => W q 0) x (Pi.single 0 1)) +
      (∫ x in corner ℝ 3, fderiv ℝ (fun q => W q 1) x (Pi.single 1 1)) + ∫ x in corner ℝ 3, fderiv ℝ (fun q => W q 2) x (Pi.single 2 1) := by
    exact (integral_finset_sum _ fun i _ => hcU i).trans (Fin.sum_univ_three _)
  have h6 : ∫ r in corner ℝ 2, (W ![1 - r 0 - r 1, r 0, r 1] 0 + W ![1 - r 0 - r 1, r 0, r 1] 1 + W ![1 - r 0 - r 1, r 0, r 1] 2) =
      (∫ r in corner ℝ 2, W ![1 - r 0 - r 1, r 0, r 1] 0) + (∫ r in corner ℝ 2, W ![1 - r 0 - r 1, r 0, r 1] 1) +
        ∫ r in corner ℝ 2, W ![1 - r 0 - r 1, r 0, r 1] 2 :=
    (integral_add ((c0 0).add (c0 1)) (c0 2)).trans (congrArg (· + _) (integral_add (c0 0) (c0 1)))
  rw [h5, e0, e1, e2, k1, k2, h6]
  ring

end QOU.HyperbolicVolume.Neumann
