/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.FluidDynamics.FrozenVortex.BoundedFlow
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# A bounded set of particles is moved by an ambient isotopy

Outside a large cube the velocity is replaced by its value at the nearest point of the cube. The new
field is bounded and Lipschitz, so its flow is an isotopy of the whole space, and it moves the
given particles in the same way as the fluid does.

Archimedean step: T3 ambient_isotopy
-/

namespace QOU.FluidDynamics.FrozenVortex

open Set Metric

variable {n : ℕ}

/-- The nearest point of the cube `[-R, R]ⁿ`, coordinate by coordinate. -/
noncomputable def clamp (R : ℝ) (x : Fin n → ℝ) : Fin n → ℝ := fun i => max (min (x i) R) (-R)

/-- **The ambient isotopy.** -/
theorem ambient_isotopy {a b : ℝ} (h0 : (0 : ℝ) ∈ Icc a b) {V : ℝ × (Fin n → ℝ) → Fin n → ℝ}
    (hV : ∀ s ∈ Icc a b, ∀ y, ContDiffAt ℝ 1 V (s, y)) (R : ℝ) :
    ∃ Ψ : Icc a b → (Fin n → ℝ) ≃ₜ (Fin n → ℝ),
      Continuous (fun p : Icc a b × (Fin n → ℝ) => Ψ p.1 p.2) ∧ (∀ x, Ψ ⟨0, h0⟩ x = x) ∧
      ∀ f : ℝ → Fin n → ℝ, (∀ s ∈ Icc a b, HasDerivAt f (V (s, f s)) s) →
        (∀ s ∈ Icc a b, ‖f s‖ ≤ R) → ∀ s : Icc a b, Ψ s (f 0) = f s := by
  rcases lt_or_ge R 0 with hR | hR
  · refine ⟨fun _ => Homeomorph.refl _, continuous_snd, fun _ => rfl, fun f _ h => ?_⟩
    exact absurd ((norm_nonneg _).trans (h 0 h0)) (not_le.2 hR)
  have cl : LipschitzWith 1 (clamp (n := n) R) := LipschitzWith.of_dist_le_mul fun x y => by
    rw [NNReal.coe_one, one_mul]
    refine (dist_pi_le_iff dist_nonneg).2 fun i => le_trans ?_ (dist_le_pi_dist x y i)
    rw [Real.dist_eq, Real.dist_eq]
    refine (abs_max_sub_max_le_abs _ _ _).trans ((abs_min_sub_min_le_max _ _ _ _).trans ?_)
    rw [sub_self, abs_zero, max_eq_left (abs_nonneg _)]
  have cm : ∀ x : Fin n → ℝ, clamp R x ∈ closedBall (0 : Fin n → ℝ) R := fun x => by
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg hR]
    exact fun i => abs_le.2 ⟨le_max_right _ _, max_le (min_le_right _ _) (by linarith)⟩
  have ce : ∀ x : Fin n → ℝ, ‖x‖ ≤ R → clamp R x = x := fun x hx => funext fun i => by
    have := abs_le.1 ((pi_norm_le_iff_of_nonneg hR).1 hx i)
    rw [clamp, min_eq_left this.2, max_eq_left this.1]
  have cpt : IsCompact (Icc a b ×ˢ closedBall (0 : Fin n → ℝ) R) :=
    isCompact_Icc.prod (isCompact_closedBall _ _)
  obtain ⟨K, hK⟩ := cpt.exists_bound_of_continuousOn (f := fderiv ℝ V) fun z hz =>
    ((hV z.1 hz.1 z.2).fderiv_right (m := 0) (by simp)).continuousAt.continuousWithinAt
  obtain ⟨L, hL⟩ := cpt.exists_bound_of_continuousOn (f := V) fun z hz =>
    (hV z.1 hz.1 z.2).continuousAt.continuousWithinAt
  have inr1 : ‖ContinuousLinearMap.inr ℝ ℝ (Fin n → ℝ)‖ ≤ 1 :=
    ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun v => by simp [Prod.norm_def]
  have lip : ∀ s ∈ Icc a b, LipschitzWith K.toNNReal fun x => V (s, clamp R x) := by
    intro s hs
    have l : LipschitzOnWith K.toNNReal (fun y => V (s, y)) (closedBall (0 : Fin n → ℝ) R) := by
      refine (convex_closedBall _ R).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
        (f' := fun y => (fderiv ℝ V (s, y)).comp (ContinuousLinearMap.inr ℝ ℝ _)) (fun y hy => ?_)
        fun y hy => ?_
      · have l : HasFDerivAt (fun y : Fin n → ℝ => (s, y)) (ContinuousLinearMap.inr ℝ ℝ _) y :=
          hasFDerivAt_prodMk_right s y
        have d := ((hV s hs y).differentiableAt (by simp)).hasFDerivAt.comp y l
        exact d.hasFDerivWithinAt
      · rw [← NNReal.coe_le_coe, coe_nnnorm]
        refine le_trans ?_ (Real.le_coe_toNNReal K)
        refine (ContinuousLinearMap.opNorm_comp_le _ _).trans ?_
        exact (mul_le_of_le_one_right (norm_nonneg _) inr1).trans (hK (s, y) ⟨hs, hy⟩)
    refine LipschitzWith.of_dist_le_mul fun x y => ?_
    refine (l.dist_le_mul _ (cm x) _ (cm y)).trans ?_
    refine mul_le_mul_of_nonneg_left ?_ K.toNNReal.2
    simpa using cl.dist_le_mul x y
  obtain ⟨Ψ, h1, h2, h3⟩ := bounded_flow (W := fun s x => V (s, clamp R x)) (L := L.toNNReal) lip
    (fun x s hs => by
      have c : ContinuousAt (fun r : ℝ => (r, clamp R x)) s :=
        continuousAt_id.prodMk continuousAt_const
      exact (ContinuousAt.comp (f := fun r : ℝ => (r, clamp R x)) (hV s hs _).continuousAt
        c).continuousWithinAt)
    (fun s hs x => (hL (s, clamp R x) ⟨hs, cm x⟩).trans (Real.le_coe_toNNReal L)) h0
  refine ⟨Ψ, h1, h2, fun f hf hb => h3 f fun s hs => ?_⟩
  change HasDerivWithinAt f (V (s, clamp R (f s))) _ _
  rw [ce _ (hb s hs)]
  exact (hf s hs).hasDerivWithinAt

end QOU.FluidDynamics.FrozenVortex
