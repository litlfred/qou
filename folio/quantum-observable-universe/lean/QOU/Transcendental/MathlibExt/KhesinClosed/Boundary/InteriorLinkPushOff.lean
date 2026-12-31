import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorLinkRestrict

/-!
# Pushing a spanning disc into an open subset

Item 3 of bean `qou-uw6b`, the converse direction, second step, conditional on a push-off map.

Let `φ : M → M` be smooth (`C¹`) and injective, fix the loop `a` pointwise, and equal the
identity near every point of the loop `b`. Then `φ` carries a spanning disc for `a` to a
spanning disc for `a` with the same crossings with `b` and the same signs, so the linking
number is unchanged (`link_comp_pushOff`). If moreover `φ` maps `M` into the open set `U`, the
new disc lies in `U`, and the linking number in `M` is the linking number in `U`
(`link_restrict_of_pushOff`). With `link_val` this gives that the two linking numbers agree
(`link_iff_of_pushOff`).

The existence of such a `φ` for `U` the interior of a manifold with boundary, and loops in the
interior, is the collar theorem (Brown 1962) followed by a cut-off near the loops. It is
not proved here: it is the hypothesis.
-/

set_option autoImplicit false
open Set Filter Topology TopologicalSpace
open scoped Manifold
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A smooth injective map that fixes `a` and is the identity near `b` keeps the linking
number of `a` and `b`, through the moved disc. -/
theorem link_comp_pushOff (μ : ThreeForm I M) {a b : ℝ → M} {φ : M → M}
    (hφ : ContMDiff I I 1 φ) (hinj : Function.Injective φ)
    (ha : ∀ s ∈ Icc (0 : ℝ) 1, φ (a s) = a s)
    (hb : ∀ t ∈ Icc (0 : ℝ) 1, φ =ᶠ[𝓝 (b t)] id)
    {G : ℂ → M} {X : Finset (ℂ × ℝ)} (hG : IsDisc I G) (hS : Spans G a)
    (hX : MCross μ G b 1 X) :
    IsDisc I (φ ∘ G) ∧ Spans (φ ∘ G) a ∧ MCross μ (φ ∘ G) b 1 X ∧
      mSum μ (φ ∘ G) b X = mSum μ G b X := by
  have hφd : ∀ x, MDifferentiableAt I I φ x := fun x => hφ.mdifferentiableAt one_ne_zero
  have hs : ∀ p ∈ X, edgeSign μ (φ ∘ G) b p.1 p.2 = edgeSign μ G b p.1 p.2 := fun p hp => by
    have hin := hX.inner p hp
    have hcross : G p.1 = b p.2 :=
      (hX.mem p.1 (Metric.ball_subset_closedBall hin.1) p.2 (Ioo_subset_Icc_self hin.2)).2 hp
    have hfix := hb p.2 (Ioo_subset_Icc_self hin.2)
    have hGd := hG.mdiff hin.1
    have hd : mfderiv I I φ (G p.1) = ContinuousLinearMap.id ℝ E3 := by
      rw [hcross, hfix.mfderiv_eq, mfderiv_id]; rfl
    simp only [edgeSign]
    rw [mfderiv_comp p.1 (hφd _) hGd, hd]
    have hpt : φ (G p.1) = G p.1 := by rw [hcross]; exact hfix.eq_of_nhds
    simp only [Function.comp_apply, hpt]
    rfl
  refine ⟨⟨hφ.continuous.comp_continuousOn hG.cont, hφ.comp_contMDiffOn hG.smooth, ?_⟩,
    fun s hs' => by simp only [Function.comp_apply, hS s hs', ha s hs'],
    ⟨fun w hw t ht => ?_, hX.inner, hX.diff, fun p hp => by rw [hs p hp]; exact hX.sign p hp⟩,
    Finset.sum_congr rfl fun p hp => by rw [hs p hp]⟩
  · obtain ⟨C, hC, h⟩ := hG.bdry
    exact ⟨C, hC, fun s hs' => (hφd _).comp s (h s hs')⟩
  · have e : φ (b t) = b t := (hb t ht).eq_of_nhds
    rw [← hX.mem w hw t ht, Function.comp_apply]
    conv_lhs => rw [← e]
    exact hinj.eq_iff

variable (U : Opens M)

/-- **With a push-off into `U`, the linking number in `M` is the linking number in `U`.** -/
theorem link_restrict_of_pushOff (μ : ThreeForm I M) {a b : ℝ → U} {n : ℤ} {φ : M → M}
    (hφ : ContMDiff I I 1 φ) (hinj : Function.Injective φ) (hU : ∀ x, φ x ∈ U)
    (ha : ∀ s ∈ Icc (0 : ℝ) 1, φ (a s) = a s)
    (hb : ∀ t ∈ Icc (0 : ℝ) 1, φ =ᶠ[𝓝 (b t : M)] id)
    (h : Link μ (Subtype.val ∘ a) (Subtype.val ∘ b) n) : Link (restrictForm μ U) a b n := by
  obtain ⟨hab, G, X, hG, hS, hX, hn⟩ := h
  obtain ⟨hG', hS', hX', hsum⟩ := link_comp_pushOff μ hφ hinj ha hb hG hS hX
  exact link_restrict U μ hab hG' (fun w _ => hU (G w)) hS' hX' (hsum.trans hn)

/-- **With a push-off into `U`, the linking numbers in `U` and in `M` agree.** -/
theorem link_iff_of_pushOff (μ : ThreeForm I M) {a b : ℝ → U} {n : ℤ} {φ : M → M}
    (hφ : ContMDiff I I 1 φ) (hinj : Function.Injective φ) (hU : ∀ x, φ x ∈ U)
    (ha : ∀ s ∈ Icc (0 : ℝ) 1, φ (a s) = a s)
    (hb : ∀ t ∈ Icc (0 : ℝ) 1, φ =ᶠ[𝓝 (b t : M)] id) :
    Link (restrictForm μ U) a b n ↔ Link μ (Subtype.val ∘ a) (Subtype.val ∘ b) n :=
  ⟨link_val U μ, link_restrict_of_pushOff U μ hφ hinj hU ha hb⟩

end MathlibExt.KhesinClosed
