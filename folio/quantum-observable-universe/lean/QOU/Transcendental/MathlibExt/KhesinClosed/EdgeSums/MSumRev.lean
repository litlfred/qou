import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgeSums.MSumJn

/-!
# Crossing numbers and winding numbers add up over edges: `mSum_rev`

One step towards `windingNo_bdry`; see `EdgeSums.lean`.

Archimedean step: T1 mSum_rev
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

section cross

variable {μ : ThreeForm I M} {G : ℂ → M} {e e' : ℝ → M} {X X' Y : Finset (ℂ × ℝ)}

/-- Crossings of the reversed curve. -/
theorem mSum_rev (h : MCross μ G e 1 X) (hY : MCross μ G (rev 1 e) 1 Y) :
    mSum μ G (rev 1 e) Y = -mSum μ G e X := by
  let f : ℂ × ℝ → ℂ × ℝ := fun p => (p.1, 1 - p.2)
  have hff : ∀ p, f (f p) = p := fun p => Prod.ext rfl (sub_sub_cancel 1 p.2)
  have hvel : ∀ t, MDifferentiableAt 𝓘(ℝ, ℝ) I e (1 - t) → ∀ w,
      edgeSign μ G (rev 1 e) w t = -edgeSign μ G e w (1 - t) := fun t ht w => by
    have h1 : HasDerivAt (fun s : ℝ => 1 - s) (-1 : ℝ) t := by
      simpa using (hasDerivAt_id t).const_sub 1
    have h2 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => 1 - s) t :=
      mdifferentiableAt_iff_differentiableAt.2 h1.differentiableAt
    have h3 := congrArg (fun T => T (1 : ℝ)) (mfderiv_comp t ht h2)
    have h5 : mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => 1 - s) t (1 : ℝ) = (-1 : ℝ) := by
      rw [mfderiv_eq_fderiv_model]; exact h1.deriv
    have h6 : (vel (I := I) (rev 1 e) t : KhesinCorrected.E3) =
        (-1 : ℝ) • (vel (I := I) e (1 - t) : KhesinCorrected.E3) := by
      refine h3.trans ?_
      change mfderiv 𝓘(ℝ, ℝ) I e (1 - t)
        (mfderiv 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun s : ℝ => 1 - s) t (1 : ℝ)) = _
      rw [h5]
      have h7 := map_smul (mfderiv 𝓘(ℝ, ℝ) I e (1 - t)) (-1 : ℝ) (1 : ℝ)
      have h8 : (-1 : ℝ) • (1 : ℝ) = -1 := by simp
      rw [h8] at h7
      exact h7
    have h9 : ∀ (x : M) (p q r : KhesinCorrected.E3) (c : ℝ),
        triple μ x p q (c • r) = c * triple μ x p q r := fun x p q r c => by
      have h2 := (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ).map_update_smul ![p, q, r] 2 c r
      have h3 : ∀ z : KhesinCorrected.E3, Function.update ![p, q, r] 2 z = ![p, q, z] :=
        fun z => by funext i; fin_cases i <;> rfl
      exact (congrArg (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) (h3 (c • r))).symm.trans
        (h2.trans (congrArg (fun v => c • (μ x : KhesinCorrected.E3 [⋀^Fin 3]→L[ℝ] ℝ) v) (h3 r)))
    refine (congrArg (fun v => SignType.sign (triple μ (G w) (mfderiv 𝓘(ℝ, ℂ) I G w (1 : ℂ))
      (mfderiv 𝓘(ℝ, ℂ) I G w Complex.I) v)) h6).trans ?_
    beta_reduce
    refine (congrArg SignType.sign (h9 _ _ _ _ _)).trans ?_
    rw [sign_mul, sign_neg (by norm_num : (-1 : ℝ) < 0), edgeSign]
    exact neg_one_mul _
  have hmem : ∀ p, p ∈ Y ↔ f p ∈ X := fun p => by
    have key : ∀ (e₁ e₂ : ℝ → M) (X₁ X₂ : Finset (ℂ × ℝ)), MCross μ G e₁ 1 X₁ →
        MCross μ G e₂ 1 X₂ → (∀ t, e₁ (1 - t) = e₂ t) → ∀ p ∈ X₂, f p ∈ X₁ :=
      fun e₁ e₂ X₁ X₂ h₁ h₂ he p hp => by
        have a1 := h₂.inner p hp
        have a2 := Metric.ball_subset_closedBall a1.1
        refine (h₁.mem _ a2 (1 - p.2) ⟨by linarith [a1.2.2], by linarith [a1.2.1]⟩).1 ?_
        rw [he]
        exact (h₂.mem _ a2 _ (Ioo_subset_Icc_self a1.2)).2 hp
    refine ⟨key e (rev 1 e) X Y h hY (fun t => rfl) p, fun hp => ?_⟩
    have := key (rev 1 e) e Y X hY h (fun t => congrArg e (sub_sub_cancel 1 t)) _ hp
    rwa [hff] at this
  have hYX : Y = X.image f := by
    ext p
    rw [hmem, Finset.mem_image]
    exact ⟨fun hp => ⟨_, hp, hff p⟩, by rintro ⟨q, hq, rfl⟩; rwa [hff]⟩
  rw [mSum, hYX, Finset.sum_image fun p _ q _ hpq => by rw [← hff p, hpq, hff], mSum,
    ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun p hp => ?_
  have h1 : 1 - (1 - p.2) = p.2 := sub_sub_cancel 1 p.2
  change (edgeSign μ G (rev 1 e) p.1 (1 - p.2) : ℤ) = _
  rw [hvel (1 - p.2) (by rw [h1]; exact h.diff p hp), h1]
  generalize edgeSign μ G e p.1 p.2 = τ
  cases τ <;> rfl

end cross

end MathlibExt.KhesinClosed
