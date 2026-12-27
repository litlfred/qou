import QOU.Transcendental.MathlibExt.KhesinClosed.Link.RingFract
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorSubmanifold

/-!
# Linking numbers in an open subset agree with linking numbers in the manifold

Item 3 of bean `qou-uw6b` (the boundary case of the closed Khesin proof), forward direction.

Let `U` be an open subset of `M`, and restrict the volume form `μ` to `U`. If two loops in `U`
have linking number `n` in `U` (through some disc in `U`), then the same loops, viewed in `M`,
have linking number `n` in `M`: the same disc works, it meets the second loop in the same
points, and each crossing has the same sign. The sign is unchanged because the inclusion of an
open subset has the identity as its derivative (`mfderiv_subtype_val`), so the two tangent
vectors of the disc and the velocity of the loop are the same vectors in `M`.

The main case is the interior `interiorOpens I M` of a manifold with boundary
(`link_val_interiorOpens`).

The converse (a linking number in `M` is attained by a disc inside the interior) is not proved
here: it needs a spanning disc that avoids the boundary, which is a separate geometric input.
-/

set_option autoImplicit false
open Set Filter Topology TopologicalSpace
open scoped Manifold
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

section Inclusion

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H' : Type*} [TopologicalSpace H']
  {J : ModelWithCorners ℝ E H'} {N : Type*} [TopologicalSpace N] [ChartedSpace H' N]

/-- The inclusion of an open subset has the identity as its derivative. -/
theorem hasMFDerivAt_subtype_val (U : Opens N) (x : U) :
    HasMFDerivAt J J (Subtype.val : U → N) x (ContinuousLinearMap.id ℝ E) := by
  refine ⟨continuous_subtype_val.continuousAt, ?_⟩
  have hpt : extChartAt J x x = extChartAt J x.val x.val := rfl
  refine (hasFDerivWithinAt_id (𝕜 := ℝ) (extChartAt J x x) (range J)).congr_of_eventuallyEq ?_ ?_
  · have h1 : ∀ᶠ y in 𝓝[range J] (extChartAt J x x), (chartAt H' x.val).symm (J.symm y)
        = Subtype.val ((chartAt H' x).symm (J.symm y)) := by
      have := (Opens.chartAt_subtype_val_symm_eventuallyEq (H := H') U (x := x))
      have ht : Tendsto J.symm (𝓝[range J] (extChartAt J x x)) (𝓝 (chartAt H' x.val x.val)) := by
        rw [← J.symm_map_nhdsWithin_range]; exact tendsto_map
      exact ht.eventually this
    have h2 : ∀ᶠ y in 𝓝[range J] (extChartAt J x x), y ∈ (extChartAt J x.val).target := by
      rw [hpt]; exact extChartAt_target_mem_nhdsWithin x.val
    filter_upwards [h1, h2] with y hy1 hy2
    simp only [writtenInExtChartAt, Function.comp_apply, extChartAt_coe_symm, id] at *
    rw [← hy1]
    exact (extChartAt J x.val).right_inv hy2
  · simp only [writtenInExtChartAt, Function.comp_apply, extChartAt_coe_symm, extChartAt_coe]
    rw [J.left_inv, (chartAt H' x).left_inv (mem_chart_source H' x)]; rfl

theorem mfderiv_subtype_val (U : Opens N) (x : U) :
    mfderiv J J (Subtype.val : U → N) x = ContinuousLinearMap.id ℝ E :=
  (hasMFDerivAt_subtype_val U x).mfderiv

theorem mdifferentiableAt_subtype_val (U : Opens N) (x : U) :
    MDifferentiableAt J J (Subtype.val : U → N) x :=
  (hasMFDerivAt_subtype_val U x).mdifferentiableAt

end Inclusion

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The restriction of a three-form to an open subset. -/
def restrictForm (μ : ThreeForm I M) (U : Opens M) : ThreeForm I U :=
  fun x => μ x.val

variable (U : Opens M)

/-- Composing with the inclusion does not change the derivative of a map into `U`. -/
lemma mfderiv_val_comp {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : F → U} {w : F} (hf : MDifferentiableAt 𝓘(ℝ, F) I f w) (v : F) :
    mfderiv 𝓘(ℝ, F) I (Subtype.val ∘ f) w v = mfderiv 𝓘(ℝ, F) I f w v := by
  rw [mfderiv_comp w (mdifferentiableAt_subtype_val U (f w)) hf, mfderiv_subtype_val]
  rfl

lemma isDisc_val {G : ℂ → U} (hG : IsDisc I G) : IsDisc I (Subtype.val ∘ G) where
  cont := continuous_subtype_val.comp_continuousOn hG.cont
  smooth := contMDiff_subtype_val.comp_contMDiffOn hG.smooth
  bdry := by
    obtain ⟨C, hC, h⟩ := hG.bdry
    exact ⟨C, hC, fun s hs => (mdifferentiableAt_subtype_val U _).comp s (h s hs)⟩

lemma edgeSign_val (μ : ThreeForm I M) {G : ℂ → U} {e : ℝ → U} {w : ℂ} {t : ℝ}
    (hG : MDifferentiableAt 𝓘(ℝ, ℂ) I G w) (he : MDifferentiableAt 𝓘(ℝ, ℝ) I e t) :
    edgeSign μ (Subtype.val ∘ G) (Subtype.val ∘ e) w t = edgeSign (restrictForm μ U) G e w t := by
  simp only [edgeSign, vel]
  rw [mfderiv_val_comp U hG, mfderiv_val_comp U hG, mfderiv_val_comp U he]
  rfl

lemma mCross_val (μ : ThreeForm I M) {G : ℂ → U} {e : ℝ → U} {L : ℝ} {X : Finset (ℂ × ℝ)}
    (hG : IsDisc I G) (h : MCross (restrictForm μ U) G e L X) :
    MCross μ (Subtype.val ∘ G) (Subtype.val ∘ e) L X ∧
      mSum μ (Subtype.val ∘ G) (Subtype.val ∘ e) X = mSum (restrictForm μ U) G e X := by
  have hs : ∀ p ∈ X, edgeSign μ (Subtype.val ∘ G) (Subtype.val ∘ e) p.1 p.2
      = edgeSign (restrictForm μ U) G e p.1 p.2 := fun p hp =>
    edgeSign_val U μ (hG.mdiff (h.inner p hp).1) (h.diff p hp)
  refine ⟨⟨fun w hw t ht => ?_, h.inner, fun p hp => ?_, fun p hp => ?_⟩, ?_⟩
  · exact Subtype.val_injective.eq_iff.trans (h.mem w hw t ht)
  · exact (mdifferentiableAt_subtype_val U _).comp p.2 (h.diff p hp)
  · rw [hs p hp]; exact h.sign p hp
  · exact Finset.sum_congr rfl fun p hp => by rw [hs p hp]

/-- **Linking numbers in an open subset are linking numbers in the manifold.** -/
theorem link_val (μ : ThreeForm I M) {a b : ℝ → U} {n : ℤ}
    (h : Link (restrictForm μ U) a b n) : Link μ (Subtype.val ∘ a) (Subtype.val ∘ b) n := by
  obtain ⟨hab, G, X, hG, hS, hX, hn⟩ := h
  obtain ⟨hX', hsum⟩ := mCross_val U μ hG hX
  refine ⟨fun s hs t ht hst => hab s hs t ht (Subtype.ext hst), Subtype.val ∘ G, X,
    isDisc_val U hG, fun s hs => congrArg Subtype.val (hS s hs), hX', ?_⟩
  rw [hsum, hn]

/-- **Linking numbers in the interior of a manifold with boundary are linking numbers in the
manifold.** -/
theorem link_val_interiorOpens [IsManifold I 1 M] (μ : ThreeForm I M)
    {a b : ℝ → interiorOpens I M} {n : ℤ}
    (h : Link (restrictForm μ (interiorOpens I M)) a b n) :
    Link μ (Subtype.val ∘ a) (Subtype.val ∘ b) n :=
  link_val _ μ h

end MathlibExt.KhesinClosed
