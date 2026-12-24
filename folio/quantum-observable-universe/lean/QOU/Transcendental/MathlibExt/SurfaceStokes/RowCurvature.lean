import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportContinuousOn
import QOU.Transcendental.MathlibExt.SurfaceStokes.InverseContinuousOn

/-!
# Row integrals of the curvature

The holonomy `boundary` around `[0, 1] × [0, t]`, the curvature `curv` of `a ds + b dt`, and the
integral `rowCurv` over the row at height `t` of the curvature carried to the corner `(0, 0)`.
The row integral is continuous in `t`.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 continuousOn_rowCurv
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology MeasureTheory

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- The holonomy around the boundary of `[0, 1] × [0, t]`: along the bottom, up the right side,
back along height `t`, down the left side. -/
noncomputable def boundary (H : ℝ → ℝ → A) (V₀ V₁ : ℝ → A) (t : ℝ) : A :=
  H 1 0 * V₁ t * Ring.inverse (H 1 t) * Ring.inverse (V₀ t)

/-- Curvature of `a ds + b dt`, given `∂ₜ a = a'` and `∂ₛ b = b'`. -/
def curv (a b a' b' : ℝ → ℝ → A) (s t : ℝ) : A :=
  b' s t - a' s t + (a s t * b s t - b s t * a s t)

/-- The curvature at height `t`, carried to the corner `(0, 0)` and integrated along the row. -/
noncomputable def rowCurv (H : ℝ → ℝ → A) (V₀ : ℝ → A) (F : ℝ → ℝ → A) (t : ℝ) : A :=
  ∫ s in (0 : ℝ)..1, V₀ t * H s t * F s t * Ring.inverse (V₀ t * H s t)

section
variable [CompleteSpace A] {a b a' b' : ℝ → ℝ → A} {H : ℝ → ℝ → A} {V₀ V₁ : ℝ → A}
  (ha : ContinuousOn (fun p : ℝ × ℝ => a p.1 p.2) (I ×ˢ I))
  (hb : ContinuousOn (fun p : ℝ × ℝ => b p.1 p.2) (I ×ˢ I))
  (ha' : ContinuousOn (fun p : ℝ × ℝ => a' p.1 p.2) (I ×ˢ I))
  (hb' : ContinuousOn (fun p : ℝ × ℝ => b' p.1 p.2) (I ×ˢ I))
  (hda : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (a s) (a' s t) I t)
  (hH : ∀ t ∈ I, IsTransport (fun s => a s t) (fun s => H s t))
  (hV₀ : IsTransport (b 0) V₀)
  (hu : ∀ t ∈ I, ∀ s ∈ I, IsUnit (H s t))
  (hu₀ : ∀ t ∈ I, IsUnit (V₀ t))

include hb ha' hb' ha hda hH hV₀ hu hu₀ in
theorem continuousOn_rowCurv : ContinuousOn (rowCurv H V₀ (curv a b a' b')) I := by
  have hHc := continuousOn_transport ha ha' hda hH hu
  have hW : ContinuousOn (fun p : ℝ × ℝ => V₀ p.2 * H p.1 p.2) (I ×ˢ I) :=
    (hV₀.continuousOn.comp continuousOn_snd fun p hp => hp.2).mul hHc
  have hc : ContinuousOn (fun p : ℝ × ℝ => V₀ p.2 * H p.1 p.2 * curv a b a' b' p.1 p.2
      * Ring.inverse (V₀ p.2 * H p.1 p.2)) (I ×ˢ I) :=
    (hW.mul ((hb'.sub ha').add ((ha.mul hb).sub (hb.mul ha)))).mul
      (continuousOn_ringInverse hW fun p hp => (hu₀ _ hp.2).mul (hu _ hp.2 _ hp.1))
  obtain ⟨B, hB⟩ := (isCompact_Icc.prod isCompact_Icc).exists_bound_of_continuousOn hc
  intro t₀ ht₀
  refine intervalIntegral.continuousWithinAt_of_dominated_interval (bound := fun _ => B)
    ?_ ?_ intervalIntegrable_const ?_
  · filter_upwards [self_mem_nhdsWithin] with t ht
    refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_uIoc
    rw [uIoc_of_le zero_le_one]
    exact hc.comp (f := fun s => (s, t)) (by fun_prop) fun s hs => ⟨Ioc_subset_Icc_self hs, ht⟩
  · filter_upwards [self_mem_nhdsWithin] with t ht
    refine ae_of_all _ fun s hs => ?_
    rw [uIoc_of_le zero_le_one] at hs
    exact hB (s, t) ⟨Ioc_subset_Icc_self hs, ht⟩
  · refine ae_of_all _ fun s hs => ?_
    rw [uIoc_of_le zero_le_one] at hs
    exact hc.comp (f := fun t => (s, t)) (by fun_prop)
      (fun t ht => ⟨Ioc_subset_Icc_self hs, ht⟩) t₀ ht₀

end

end SurfaceStokes
