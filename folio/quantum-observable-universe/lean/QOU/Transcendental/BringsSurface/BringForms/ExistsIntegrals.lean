/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ActIntegral
import QOU.Transcendental.BringsSurface.BringForms.ExistsEllipticMaps

/-!
# The coordinate forms have primitives along each map from the triangle

A primitive of the form of `x₄` modulo a lattice lifts along a map `f` from the triangle. The
transposition of `xⱼ` and `x₄` gives the primitives of the other forms.

Archimedean step: T2 `BringSetup.exists_integrals`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.exists_integrals {Λ : AddSubgroup ℂ} (hΛ : IsDiscreteGroup Λ) {u : X.X → ℂ}
    (hu : IsTorusMap Λ (form B.F B.r coeffB) u) {f : Tri → X.X} (hf : Continuous f) (t₀ : Tri) :
    ∃ G : Fin 5 → Tri → ℂ, (∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) f (G j)) ∧
      ∀ j, G j t₀ = 0 := by
  have hc : Convex ℝ Tri := convex_stdSimplex ℝ (Fin 3)
  haveI : LocPathConnectedSpace Tri := hc.locPathConnectedSpace
  haveI : ContractibleSpace Tri := hc.contractibleSpace ⟨t₀, t₀.2⟩
  have key : ∀ j, ∃ G : Tri → ℂ, IsPrimAlong (form B.F B.r (Pi.single j 1)) f G := fun j => by
    set g : Perm (Fin 5) := swap j 4 with hg
    have hc : Continuous fun z => B.S.act g (f z) :=
      (B.diff g).continuous.comp hf
    obtain ⟨G, -, hG, -⟩ := hu.exists_lift hΛ hc
    have h1 := IsPrimAlong.pullback (f := f) (B.diff g) hG
    have h2 : (fun x => (form B.F B.r coeffB (B.S.act g x)).comp
        (mfderiv 𝓘(ℂ) 𝓘(ℂ) (B.S.act g) x)) =
        ((Perm.sign g : ℤ) : ℂ) • form B.F B.r (coeffB ∘ g) := B.pull g coeffB
    rw [h2] at h1
    have h3 := h1.lin h1 (2 * ((Perm.sign g : ℤ) : ℂ)) 0
    have h5 : ((Perm.sign g : ℤ) : ℂ) * ((Perm.sign g : ℤ) : ℂ) = 1 := by
      rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]; simp
    suffices h8 : (2 * ((Perm.sign g : ℤ) : ℂ)) • ((Perm.sign g : ℤ) : ℂ) •
        form B.F B.r (coeffB ∘ g) +
        (0 : ℂ) • ((Perm.sign g : ℤ) : ℂ) • form B.F B.r (coeffB ∘ g) =
        form B.F B.r (Pi.single j 1) by
      rw [h8] at h3
      exact ⟨_, h3⟩
    have h6 : ∀ i, coeffB (g i) = if i = j then 1 / 2 else 0 := fun i => by
      by_cases e : i = j
      · rw [if_pos e, e, hg, swap_apply_left]; rfl
      · rw [if_neg e]
        have h7 : g i ≠ 4 := fun h => e (by
          rw [hg, swap_apply_eq_iff, swap_apply_right] at h; exact h)
        revert h7
        generalize g i = k
        fin_cases k <;> simp [coeffB]
    funext x
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show 2 * ((Perm.sign g : ℤ) : ℂ) * (((Perm.sign g : ℤ) : ℂ) *
      (((∑ i, coeffB (g i) * B.F x x i) * B.r x) * 1)) + 0 * _ =
      ((∑ i, (Pi.single j 1 : Fin 5 → ℂ) i * B.F x x i) * B.r x) * 1
    simp only [h6, Pi.single_apply, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
    linear_combination (B.F x x j * B.r x) * h5
  choose G hG using key
  exact ⟨fun j z => G j z + -G j t₀, fun j => (hG j).add_const _, fun j => add_neg_cancel _⟩

/-- The primitives of the coordinate forms that vanish at one point add up to `0`. -/
theorem BringSetup.sum_integrals {Z : Type*} [TopologicalSpace Z] [PreconnectedSpace Z] {f : Z →
    X.X}
    (hf : Continuous f) {z₀ : Z} {G : Fin 5 → Z → ℂ}
    (hG : ∀ j, IsPrimAlong (form B.F B.r (Pi.single j 1)) f (G j)) (h0 : ∀ j, G j z₀ = 0) (z : Z) :
    ∑ j, G j z = 0 := by
  have h1 := IsPrimAlong.sum hG fun _ => 1
  have h2 : ∑ j : Fin 5, (1 : ℂ) • form B.F B.r (Pi.single j 1) = 0 := by
    rw [← B.form_eq_sum fun _ => 1]
    funext x
    refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
    show ((∑ i, 1 * B.F x x i) * B.r x) * 1 = 0
    simp only [one_mul]
    rw [(B.curve x).1, zero_mul, zero_mul]
  have h3 : IsPrimAlong (0 : ∀ x : X.X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) f fun _ => 0 := fun z =>
    ⟨fun _ => 0, Filter.Eventually.of_forall fun x => hasMFDerivAt_const (0 : ℂ) x,
      Filter.Eventually.of_forall fun _ => rfl⟩
  rw [h2] at h1
  have h4 := h1.sub_eq hf h3 z z₀
  simpa [h0] using h4

end RiemannSurfaceField
