import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorLink

/-!
# A disc inside an open subset computes the linking number there

Item 3 of bean `qou-uw6b`, the converse direction, first step. If two loops lie in an open
subset `U` of `M`, and their linking number `n` in `M` is computed by a spanning disc whose
closed disc lies in `U`, then their linking number in `U` (for the restricted form) is also
`n` (`link_restrict`). Together with `link_val` this says the linking number in `U` and in `M`
agree whenever the spanning disc can be chosen inside `U`.

What is still open is the second step: that a spanning disc can always be moved off the
boundary when `U` is the interior. That needs a deformation fixing the loops whose effect on
the crossing signs is controlled, and is not proved here.
-/

set_option autoImplicit false
open Set Filter Topology TopologicalSpace
open scoped Manifold
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] (U : Opens M)

section Codomain

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- A map into `U` is smooth where its composite with the inclusion is. -/
lemma contMDiffWithinAt_of_val_comp {f : F → U} {s : Set F} {x : F} {n : WithTop ℕ∞}
    (h : ContMDiffWithinAt 𝓘(ℝ, F) I n (Subtype.val ∘ f) s x) :
    ContMDiffWithinAt 𝓘(ℝ, F) I n f s x := by
  rw [contMDiffWithinAt_iff] at h ⊢
  exact ⟨IsInducing.subtypeVal.continuousWithinAt_iff.mpr h.1, h.2⟩

/-- A map into `U` is differentiable where its composite with the inclusion is. -/
lemma mdifferentiableAt_of_val_comp {f : F → U} {x : F}
    (h : MDifferentiableAt 𝓘(ℝ, F) I (Subtype.val ∘ f) x) :
    MDifferentiableAt 𝓘(ℝ, F) I f x := by
  rw [mdifferentiableAt_iff] at h ⊢
  exact ⟨IsInducing.subtypeVal.continuousAt_iff.mpr h.1, h.2⟩

end Codomain

lemma ring_mem_closedBall (s : ℝ) : ring 0 1 s ∈ Metric.closedBall (0 : ℂ) 1 := by
  simp only [ring, Metric.mem_closedBall, dist_zero_right, zero_add, Complex.ofReal_one, one_mul,
    Circle.norm_coe, le_refl]

/-- The crossing sign only depends on the disc near the crossing. -/
lemma edgeSign_congr (μ : ThreeForm I M) {G₁ G₂ : ℂ → M} {e : ℝ → M} {w : ℂ} (t : ℝ)
    (h : G₁ =ᶠ[𝓝 w] G₂) : edgeSign μ G₁ e w t = edgeSign μ G₂ e w t := by
  simp only [edgeSign]
  rw [h.mfderiv_eq, h.eq_of_nhds]
  rfl

/-- **A disc inside `U` computes the linking number in `U`.** -/
theorem link_restrict (μ : ThreeForm I M) {a b : ℝ → U} {n : ℤ} {G : ℂ → M}
    {X : Finset (ℂ × ℝ)} (hab : Apart (Subtype.val ∘ a) (Subtype.val ∘ b)) (hG : IsDisc I G)
    (hGU : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, G w ∈ U) (hS : Spans G (Subtype.val ∘ a))
    (hX : MCross μ G (Subtype.val ∘ b) 1 X) (hn : mSum μ G (Subtype.val ∘ b) X = n) :
    Link (restrictForm μ U) a b n := by
  classical
  let G' : ℂ → U := fun w => if h : G w ∈ U then ⟨G w, h⟩ else a 0
  have hval : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, (G' w : M) = G w := fun w hw => by
    simp only [G', dif_pos (hGU w hw)]
  have hnear : ∀ w ∈ Metric.ball (0 : ℂ) 1, Subtype.val ∘ G' =ᶠ[𝓝 w] G := fun w hw =>
    Filter.mem_of_superset (Metric.isOpen_ball.mem_nhds hw)
      fun y hy => hval y (Metric.ball_subset_closedBall hy)
  have hbdry : ∃ C : Set ℝ, C.Countable ∧ ∀ s ∈ Icc (0 : ℝ) 1 \ C,
      MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => G' (ring 0 1 s)) s := by
    obtain ⟨C, hC, h⟩ := hG.bdry
    refine ⟨C, hC, fun s hs => mdifferentiableAt_of_val_comp U ?_⟩
    exact (h s hs).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun s' => hval _ (ring_mem_closedBall s'))
  have hG' : IsDisc I G' :=
    { cont := IsInducing.subtypeVal.continuousOn_iff.mpr (hG.cont.congr fun w hw => hval w hw)
      smooth := fun w hw => contMDiffWithinAt_of_val_comp U
        ((hG.smooth w hw).congr (fun y hy => hval y (Metric.ball_subset_closedBall hy))
          (hval w (Metric.ball_subset_closedBall hw)))
      bdry := hbdry }
  have hb : ∀ p ∈ X, MDifferentiableAt 𝓘(ℝ, ℝ) I b p.2 := fun p hp =>
    mdifferentiableAt_of_val_comp U (hX.diff p hp)
  have hs : ∀ p ∈ X,
      edgeSign (restrictForm μ U) G' b p.1 p.2 = edgeSign μ G (Subtype.val ∘ b) p.1 p.2 :=
    fun p hp => by
      rw [← edgeSign_val U μ (hG'.mdiff (hX.inner p hp).1) (hb p hp)]
      exact edgeSign_congr μ p.2 (hnear p.1 (hX.inner p hp).1)
  refine ⟨fun s hs t ht hst => hab s hs t ht (congrArg Subtype.val hst), G', X, hG',
    fun s hs => Subtype.ext ((hval _ (ring_mem_closedBall s)).trans (hS s hs)), ⟨?_, hX.inner,
    hb, fun p hp => by rw [hs p hp]; exact hX.sign p hp⟩, ?_⟩
  · intro w hw t ht
    rw [← Subtype.val_injective.eq_iff, hval w hw]
    exact hX.mem w hw t ht
  · rw [← hn]
    exact Finset.sum_congr rfl fun p hp => by rw [hs p hp]

/-- The same for the interior of a manifold with boundary. -/
theorem link_restrict_interiorOpens [IsManifold I 1 M] (μ : ThreeForm I M)
    {a b : ℝ → interiorOpens I M} {n : ℤ} {G : ℂ → M} {X : Finset (ℂ × ℝ)}
    (hab : Apart (Subtype.val ∘ a) (Subtype.val ∘ b)) (hG : IsDisc I G)
    (hGU : ∀ w ∈ Metric.closedBall (0 : ℂ) 1, G w ∈ interiorOpens I M)
    (hS : Spans G (Subtype.val ∘ a)) (hX : MCross μ G (Subtype.val ∘ b) 1 X)
    (hn : mSum μ G (Subtype.val ∘ b) X = n) :
    Link (restrictForm μ (interiorOpens I M)) a b n :=
  link_restrict _ μ hab hG hGU hS hX hn

end MathlibExt.KhesinClosed
