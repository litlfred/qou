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
    (hB : ∀ r ∈ corner ℝ 2 \ {0}, B' =ᶠ[𝓝 r] B) (ha : ∀ r ∈ corner ℝ 2 \ {0}, l' a =ᶠ[𝓝 r] l a)
    (hb : ∀ t ∈ Icc (0 : ℝ) 1, l' b =ᶠ[𝓝 ![1 - t, t]] l b) (hd : ∀ t ∈ Icc (0 : ℝ) 1, l' d =ᶠ[𝓝 ![1 - t, t]] l d) : faceTerm x c B' l' a b d = faceTerm x c B l a b d := by
  have h1 : faceInt B' (l' a) = faceInt B (l a) := by
    have hae : corner ℝ 2 =ᵐ[volume] (corner ℝ 2 \ {0} : Set (Fin 2 → ℝ)) := (diff_null_ae_eq_self (measure_singleton _)).symm
    rw [faceInt, faceInt, setIntegral_congr_set hae, setIntegral_congr_set hae]
    refine setIntegral_congr_fun ((isCompact_corner 2).isClosed.measurableSet.diff (measurableSet_singleton 0)) fun r hr => ?_
    have e : ∀ v, diagAt B' r v = diagAt B r v := fun v => by
      have : ∀ i j, fderiv ℝ (fun q => B' q i j) r = fderiv ℝ (fun q => B q i j) r := fun i j =>
        EventuallyEq.fderiv_eq ((hB r hr).mono fun q hq => by show (B' q) i j = _; rw [hq])
      simp only [diagAt, this, (hB r hr).eq_of_nhds]
    simp only [e, (ha r hr).fderiv_eq]
  have hγ : Continuous fun t : ℝ => (![1 - t, t] : Fin 2 → ℝ) := continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)
  have h2 : edgeInt (l' a) (l' b) = edgeInt (l a) (l b) := by
    refine intervalIntegral.integral_congr fun t ht => ?_
    rw [uIcc_of_le zero_le_one] at ht
    have hm : (![1 - t, t] : Fin 2 → ℝ) ∈ corner ℝ 2 \ {0} :=
      ⟨⟨fun j => by fin_cases j <;> [exact sub_nonneg.2 ht.2; exact ht.1], by simp [Fin.sum_univ_two]⟩, fun e => by
        have e0 : 1 - t = 0 := congrFun e 0
        have e1 : t = 0 := congrFun e 1
        rw [e1] at e0; norm_num at e0⟩
    have e : ∀ {k k' : (Fin 2 → ℝ) → ℂ}, k' =ᶠ[𝓝 ![1 - t, t]] k → (fun t : ℝ => k' ![1 - t, t]) =ᶠ[𝓝 t] fun t => k ![1 - t, t] := fun h =>
      hγ.continuousAt.eventually h
    simp only [theta, (e (ha _ hm)).deriv_eq, (e (hb t ht)).deriv_eq, (ha _ hm).eq_of_nhds, (hb t ht).eq_of_nhds]
  have hm : (![0, 1] : Fin 2 → ℝ) ∈ corner ℝ 2 \ {0} := ⟨⟨fun j => by fin_cases j <;> simp, by simp [Fin.sum_univ_two]⟩, fun e => one_ne_zero (congrFun e 1)⟩
  have h01 : (![1 - 1, 1] : Fin 2 → ℝ) = ![0, 1] := by rw [sub_self]
  have hb1 := (hb 1 ⟨zero_le_one, le_rfl⟩).eq_of_nhds
  have hd1 := (hd 1 ⟨zero_le_one, le_rfl⟩).eq_of_nhds
  rw [h01] at hb1 hd1
  have e : ∀ (e : Fin 2 → ℂ) (M : A → ℂ), coneTerm x c e M a b d = rog (coneZ x e a b d, coneA c M a b d, coneB c M a b d) + cls (pairSum c M a b d) :=
    fun _ _ => rfl
  rw [faceTerm, faceTerm, h1, h2, e, e, (hB _ hm).eq_of_nhds]
  simp only [coneA, coneB, pairSum, (ha _ hm).eq_of_nhds, hb1, hd1]

end QOU.HyperbolicVolume.Neumann
