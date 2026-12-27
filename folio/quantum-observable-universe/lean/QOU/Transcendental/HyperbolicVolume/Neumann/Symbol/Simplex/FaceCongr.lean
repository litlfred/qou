import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.FluxSimplex

/-!
# The term of a face only depends on the frame and the logarithms near the face

Archimedean step: T3 faceTerm_congr
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open Filter Topology MeasureTheory Set ExtendedBloch
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

variable {A : Type*}

/-- **The term of a face is local.** -/
theorem faceTerm_congr {x : A → Fin 2 → ℂ} {c : A → A → ℂ} {B B' : (Fin 2 → ℝ) → SL2C} {l l' : A → (Fin 2 → ℝ) → ℂ} {a b d : A}
    (hB : ∀ r ∈ corner ℝ 2, B' =ᶠ[𝓝 r] B) (ha : ∀ r ∈ corner ℝ 2, l' a =ᶠ[𝓝 r] l a) (hb : ∀ r ∈ corner ℝ 2, l' b =ᶠ[𝓝 r] l b)
    (hd : ∀ r ∈ corner ℝ 2, l' d =ᶠ[𝓝 r] l d) : faceTerm x c B' l' a b d = faceTerm x c B l a b d := by
  have h1 : faceInt B' (l' a) = faceInt B (l a) := setIntegral_congr_fun (isCompact_corner 2).isClosed.measurableSet fun r hr => by
    have e : ∀ v, diagAt B' r v = diagAt B r v := fun v => by
      have : ∀ i j, fderiv ℝ (fun q => B' q i j) r = fderiv ℝ (fun q => B q i j) r := fun i j =>
        EventuallyEq.fderiv_eq ((hB r hr).mono fun q hq => by show (B' q) i j = _; rw [hq])
      simp only [diagAt, this, (hB r hr).eq_of_nhds]
    simp only [e, (ha r hr).fderiv_eq]
  have hγ : Continuous fun t : ℝ => (![1 - t, t] : Fin 2 → ℝ) := continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)
  have h2 : edgeInt (l' a) (l' b) = edgeInt (l a) (l b) := by
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le zero_le_one] at ht
    have hm : (![1 - t, t] : Fin 2 → ℝ) ∈ corner ℝ 2 :=
      ⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩
    have e : ∀ {k k' : (Fin 2 → ℝ) → ℂ}, k' =ᶠ[𝓝 ![1 - t, t]] k → (fun t : ℝ => k' ![1 - t, t]) =ᶠ[𝓝 t] fun t => k ![1 - t, t] := fun h =>
      hγ.continuousAt.eventually h
    simp only [theta, (e (ha _ hm)).deriv_eq, (e (hb _ hm)).deriv_eq, (ha _ hm).eq_of_nhds, (hb _ hm).eq_of_nhds]
  have hm : (![0, 1] : Fin 2 → ℝ) ∈ corner ℝ 2 := ⟨fun j => by fin_cases j <;> simp, by simp [Fin.sum_univ_two]⟩
  have e : ∀ (e : Fin 2 → ℂ) (M : A → ℂ), coneTerm x c e M a b d = rog (coneZ x e a b d, coneA c M a b d, coneB c M a b d) + cls (pairSum c M a b d) :=
    fun _ _ => rfl
  rw [faceTerm, faceTerm, h1, h2, e, e, (hB _ hm).eq_of_nhds]
  simp only [coneA, coneB, pairSum, (ha _ hm).eq_of_nhds, (hb _ hm).eq_of_nhds, (hd _ hm).eq_of_nhds]

end QOU.HyperbolicVolume.Neumann
