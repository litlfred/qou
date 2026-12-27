import QOU.Transcendental.Confinement.SU3UnitaryDesign

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Haar mean and mean square of `Re tr (g B)` on `SU(3)`

For an operator `B` on the colour space, `Re tr (g B)` has Haar mean `0` and mean square
`‖B‖² / 6`, with `‖B‖² = Re tr (B* B)` (`trace_moments`). Haar measure enters only through a
`GroupMean`: a normalised positive functional that is invariant under left multiplication. The average
over the 27 elements of `exists_design` already has these two values at every `g`.

Archimedean step: T3 `trace_moments`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset UnitaryDesign

/-- A normalised positive functional on the continuous functions of a group, invariant under left
multiplication. -/
structure GroupMean {G : Type*} [Group G] [TopologicalSpace G] (m : C(G, ℝ) →+ ℝ) : Prop where
  nonneg : ∀ f : C(G, ℝ), (∀ x, 0 ≤ f x) → 0 ≤ m f
  smul : ∀ (k : ℝ) (f : C(G, ℝ)), m (k • f) = k * m f
  one : m 1 = 1
  shift : ∀ (a : G) (f f' : C(G, ℝ)), (∀ g, f' g = f (a * g)) → m f' = m f

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- The real part of the trace of `g B` as a function of `g`; it is additive in `B`. -/
noncomputable def reTrMul (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]
    [CompleteSpace V] [FiniteDimensional ℂ V] : (V →L[ℂ] V) →+ C(SU V, ℝ) where
  toFun B := ⟨fun g => (LinearMap.trace ℂ V ((op g * B : V →L[ℂ] V) : V →ₗ[ℂ] V)).re, by
    have h : Continuous ((LinearMap.trace ℂ V).comp
        (ContinuousLinearMap.coeLM ℂ : (V →L[ℂ] V) →ₗ[ℂ] (V →ₗ[ℂ] V))) :=
      LinearMap.continuous_of_finiteDimensional _
    have hc : Continuous (op : SU V → V →L[ℂ] V) :=
      continuous_subtype_val.comp continuous_subtype_val
    exact Complex.continuous_re.comp (h.comp (hc.mul continuous_const))⟩
  map_zero' := by
    ext g
    change (LinearMap.trace ℂ V ((op g * 0 : V →L[ℂ] V) : V →ₗ[ℂ] V)).re = 0
    rw [mul_zero, ContinuousLinearMap.coe_zero, map_zero, Complex.zero_re]
  map_add' A B := by
    ext g
    change (LinearMap.trace ℂ V ((op g * (A + B) : V →L[ℂ] V) : V →ₗ[ℂ] V)).re =
      (LinearMap.trace ℂ V _).re + (LinearMap.trace ℂ V _).re
    rw [mul_add, ContinuousLinearMap.coe_add, map_add, Complex.add_re]

/-- **Haar mean and mean square of the trace.** -/
theorem trace_moments (h3 : Module.finrank ℂ V = 3) {m : C(SU V, ℝ) →+ ℝ} (hm : GroupMean m)
    (B : V →L[ℂ] V) :
    m (reTrMul V B) = 0 ∧ m (reTrMul V B * reTrMul V B) = (opTrace h3).hs B / 6 := by
  obtain ⟨d, hd⟩ := exists_design (V := V) h3
  choose γ hγ using hd
  have hcard : (0 : ℝ) < Fintype.card (ZMod 3 × ZMod 3 × ZMod 3) := Nat.cast_pos.2 Fintype.card_pos
  -- averaging over the design does not change the mean
  have avg : ∀ (f : C(SU V, ℝ)) (c : ℝ),
      (∀ g, ∑ i, f (γ i * g) = Fintype.card (ZMod 3 × ZMod 3 × ZMod 3) * c) → m f = c := by
    intro f c hf
    let F : ZMod 3 × ZMod 3 × ZMod 3 → C(SU V, ℝ) := fun i =>
      ⟨fun g => f (γ i * g), f.continuous.comp (continuous_const.mul continuous_id)⟩
    have e1 : ∑ i, F i = (Fintype.card (ZMod 3 × ZMod 3 × ZMod 3) * c) • (1 : C(SU V, ℝ)) := by
      ext g
      rw [ContinuousMap.coe_sum, Finset.sum_apply]
      change ∑ i, f (γ i * g) = _ * c * 1
      rw [hf, mul_one]
    have e2 := congrArg m e1
    rw [map_sum, sum_congr rfl fun i _ => hm.shift (γ i) f (F i) fun _ => rfl, sum_const,
      card_univ, nsmul_eq_mul, hm.smul, hm.one, mul_one] at e2
    exact mul_left_cancel₀ hcard.ne' e2
  have sh : ∀ i g, reTrMul V B (γ i * g) = ((opTrace h3).τ (d.h i * (op g * B))).re := fun i g => by
    change (LinearMap.trace ℂ V ((op (γ i) * op g * B : V →L[ℂ] V) : V →ₗ[ℂ] V)).re = _
    rw [hγ, mul_assoc]; rfl
  refine ⟨avg _ _ fun g => ?_, avg _ _ fun g => ?_⟩
  · rw [sum_congr rfl fun i _ => sh i g, d.sum_re, mul_zero]
  · have : ∀ i, (reTrMul V B * reTrMul V B) (γ i * g) =
        ((opTrace h3).τ (d.h i * (op g * B))).re ^ 2 := fun i => by rw [sq, ← sh]; rfl
    rw [sum_congr rfl fun i _ => this i, d.sum_re_sq,
      (opTrace h3).hs_unitary_mul (show star (op g) * op g = 1 from (unitary.mem_iff.1 g.1.2).1)]

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
