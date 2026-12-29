import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.IntegralCornerOne

/-!
# Stokes' theorem on a triangle

Archimedean step: T3 integral_curl_corner
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set

/-- **Stokes' theorem on the triangle** with the vertices `0, e₀, e₁`. -/
theorem integral_curl_corner {A B : (Fin 2 → ℝ) → ℂ} {U : Set (Fin 2 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 2 ⊆ U) (hA : ContDiffOn ℝ 1 A U)
    (hB : ContDiffOn ℝ 1 B U) :
    ∫ r in corner ℝ 2, (fderiv ℝ B r (Pi.single 0 1) - fderiv ℝ A r (Pi.single 1 1)) =
      (∫ t in (0 : ℝ)..1, (B ![1 - t, t] - A ![1 - t, t])) - (∫ t in (0 : ℝ)..1, B ![0, t]) + ∫ t in (0 : ℝ)..1, A ![t, 0] := by
  have hc : ∀ {g : (Fin 2 → ℝ) → ℂ} (i : Fin 2), ContDiffOn ℝ 1 g U → IntegrableOn (fun x => fderiv ℝ g x (Pi.single i 1)) (corner ℝ 2) := fun i hg =>
    (((hg.continuousOn_fderiv_of_isOpen hU le_rfl).clm_apply continuousOn_const).mono hS).integrableOn_compact (isCompact_corner _)
  have hmem : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a + b ≤ 1 → ![a, b] ∈ U := fun a b h0 h1 h2 =>
    hS ⟨fun j => by fin_cases j <;> assumption, by simpa [Fin.sum_univ_two] using h2⟩
  have hint : ∀ {g : (Fin 2 → ℝ) → ℂ} (φ : ℝ → Fin 2 → ℝ), ContDiffOn ℝ 1 g U → (∀ j, Continuous fun t => φ t j) → (∀ t ∈ Icc (0 : ℝ) 1, φ t ∈ U) →
      IntervalIntegrable (fun t => g (φ t)) volume 0 1 := fun φ hg h1 h2 =>
    ContinuousOn.intervalIntegrable (hg.continuousOn.comp (continuous_pi h1).continuousOn (by rwa [uIcc_of_le zero_le_one]))
  have m0 : ∀ t ∈ Icc (0 : ℝ) 1, ![1 - t, t] ∈ U := fun t ht => hmem _ _ (by linarith [ht.2]) ht.1 (by linarith)
  have m0' : ∀ t ∈ Icc (0 : ℝ) 1, ![t, 1 - t] ∈ U := fun t ht => hmem _ _ ht.1 (by linarith [ht.2]) (by linarith)
  have m1 : ∀ t ∈ Icc (0 : ℝ) 1, ![0, t] ∈ U := fun t ht => hmem _ _ le_rfl ht.1 (by linarith [ht.2])
  have m2 : ∀ t ∈ Icc (0 : ℝ) 1, ![t, 0] ∈ U := fun t ht => hmem _ _ ht.1 le_rfl (by linarith [ht.2])
  have i0 : ∀ (t : ℝ) (r : Fin 1 → ℝ), (0 : Fin 2).insertNth t r = ![t, r 0] := fun t r => by
    funext j; fin_cases j <;> rfl
  have i1 : ∀ (t : ℝ) (r : Fin 1 → ℝ), (1 : Fin 2).insertNth t r = ![r 0, t] := fun t r => by
    funext j; fin_cases j <;> rfl
  have e0 := integral_partial_corner (0 : Fin 2) hU hS hB
  have e1 := integral_partial_corner (1 : Fin 2) hU hS hA
  simp only [Fin.sum_univ_one, i0, i1, integral_corner_one, Matrix.cons_val_fin_one] at e0 e1
  rw [intervalIntegral.integral_sub (hint (fun t => ![1 - t, t]) hB (fun j => by fin_cases j <;> (dsimp; fun_prop)) m0)
    (hint (fun t => ![0, t]) hB (fun j => by fin_cases j <;> (dsimp; fun_prop)) m1)] at e0
  rw [intervalIntegral.integral_sub (hint (fun t => ![t, 1 - t]) hA (fun j => by fin_cases j <;> (dsimp; fun_prop)) m0')
    (hint (fun t => ![t, 0]) hA (fun j => by fin_cases j <;> (dsimp; fun_prop)) m2)] at e1
  have h3 : ∫ t in (0 : ℝ)..1, A ![t, 1 - t] = ∫ t in (0 : ℝ)..1, A ![1 - t, t] := by
    have := intervalIntegral.integral_comp_sub_left (a := 0) (b := 1) (fun t => A ![1 - t, t]) (1 : ℝ)
    simpa using this
  rw [integral_sub (hc 0 hB) (hc 1 hA), e0, e1, h3, intervalIntegral.integral_sub
    (hint (fun t => ![1 - t, t]) hB (fun j => by fin_cases j <;> (dsimp; fun_prop)) m0)
    (hint (fun t => ![1 - t, t]) hA (fun j => by fin_cases j <;> (dsimp; fun_prop)) m0)]
  ring

end QOU.HyperbolicVolume.Neumann
