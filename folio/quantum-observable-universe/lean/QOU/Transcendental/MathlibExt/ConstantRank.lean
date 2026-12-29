import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.LocallyConvex.HahnBanach
import QOU.Transcendental.MathlibExt.ConstantRank.ContinuousAtCompProd

/-!
# The image of a map of constant rank

Let `f` be a `C¹` map between finite-dimensional real vector spaces. If the derivative of `f` has
the same rank near a point `a`, and this rank is less than the dimension of the target, then `a` has
a compact neighbourhood whose image has empty interior (`exists_compact_interior_image_eq_empty`).

Take the projection `P` onto the image of the derivative at `a`, and a projection `q` onto its
kernel. The map `(P ∘ f, q)` has an invertible derivative at `a`, so it is a chart near `a`. In this
chart, a vector tangent to the second factor has no component in the image of `P`. The rank is
constant, so the derivative of `f` kills this vector. So `f` depends only on the first factor, and
its image is the image of a map from a space of smaller dimension. That image has measure zero.

Archimedean step: T3 `MathlibExt.ConstantRank.exists_compact_interior_image_eq_empty`
-/

namespace MathlibExt.ConstantRank

open Filter Topology Module MeasureTheory

variable {V E : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]

/-- **The image of a map of constant rank.** -/
theorem exists_compact_interior_image_eq_empty {f : V → E} {a : V} (hf : ContDiffAt ℝ 1 f a)
    (hr : finrank ℝ (LinearMap.range (fderiv ℝ f a).toLinearMap) < finrank ℝ E)
    (hc : ∀ᶠ b in 𝓝 a, finrank ℝ (LinearMap.range (fderiv ℝ f b).toLinearMap) =
      finrank ℝ (LinearMap.range (fderiv ℝ f a).toLinearMap)) :
    ∃ K : Set V, IsCompact K ∧ K ∈ 𝓝 a ∧ interior (f '' K) = ∅ := by
  set D := fderiv ℝ f a with hD
  set R := LinearMap.range D.toLinearMap with hRdef
  set N := LinearMap.ker D.toLinearMap with hNdef
  obtain ⟨P, hP⟩ := Submodule.ClosedComplemented.of_finiteDimensional R
  obtain ⟨q, hq⟩ := Submodule.ClosedComplemented.of_finiteDimensional N
  let g : V → R × N := fun b => (P (f b), q b)
  let g' : V → V →L[ℝ] R × N := fun b => (P.comp (fderiv ℝ f b)).prod q
  have hf1 : ∀ᶠ b in 𝓝 a, DifferentiableAt ℝ f b :=
    (hf.eventually (by simp)).mono fun b hb => hb.differentiableAt one_ne_zero
  have hg' : ∀ᶠ b in 𝓝 a, HasFDerivAt g (g' b) b := hf1.mono fun b hb =>
    (P.hasFDerivAt.comp b hb.hasFDerivAt).prodMk q.hasFDerivAt
  have hinj : Function.Injective (g' a) := (injective_iff_map_eq_zero _).mpr fun v hv => by
    have h1 : P (D v) = 0 := congrArg Prod.fst hv
    have h2 : q v = 0 := congrArg Prod.snd hv
    have h3 : P (D v) = ⟨D v, LinearMap.mem_range_self _ v⟩ := hP ⟨D v, _⟩
    have h4 : D v = 0 := congrArg Subtype.val (h3.symm.trans h1)
    have h5 : q v = ⟨v, h4⟩ := hq ⟨v, h4⟩
    exact congrArg Subtype.val (h5.symm.trans h2)
  have hdim : finrank ℝ V = finrank ℝ (R × N) := by
    rw [finrank_prod, LinearMap.finrank_range_add_finrank_ker]
  let e : V ≃L[ℝ] R × N :=
    (LinearEquiv.ofInjectiveOfFinrankEq (g' a).toLinearMap hinj hdim).toContinuousLinearEquiv
  have he : (e : V →L[ℝ] R × N) = g' a := ContinuousLinearMap.ext fun v => rfl
  have hstrict : HasStrictFDerivAt g (e : V →L[ℝ] R × N) a := by
    rw [he]
    exact (P.hasStrictFDerivAt.comp a (hf.hasStrictFDerivAt one_ne_zero)).prodMk q.hasStrictFDerivAt
  let Φ := hstrict.toOpenPartialHomeomorph g
  have hΦa : a ∈ Φ.source := hstrict.mem_toOpenPartialHomeomorph_source
  have hΦ : ∀ b, Φ b = g b := fun b => rfl
  have hcont : ContinuousAt g' a :=
    continuousAt_comp_prod P q (ContDiffAt.fderiv_right (m := 0) hf (by simp)).continuousAt
  have hequiv : ∀ᶠ b in 𝓝 a, ∃ u : V ≃L[ℝ] R × N, (u : V →L[ℝ] R × N) = g' b :=
    hcont.eventually (by rw [← he]; exact ContinuousLinearEquiv.nhds e)
  -- a ball in the chart where everything holds
  have hall := (hf1.and (hg'.and (hequiv.and hc)))
  have hsymm : Tendsto Φ.symm (𝓝 (g a)) (𝓝 a) := Φ.tendsto_symm hΦa
  have hball := (hsymm.eventually hall).and (Φ.open_target.mem_nhds (Φ.map_source hΦa))
  obtain ⟨r, hr0, hB⟩ := Metric.eventually_nhds_iff_ball.mp hball
  have hker : ∀ p ∈ Metric.ball (g a) r, ∃ h' : R × N →L[ℝ] V, HasFDerivAt Φ.symm h' p ∧
      ∀ k, fderiv ℝ f (Φ.symm p) (h' (0, k)) = 0 := fun p hp => by
    obtain ⟨⟨k1, k2, ⟨u, hu⟩, k4⟩, k5⟩ := hB p hp
    set b := Φ.symm p with hb
    refine ⟨u.symm, Φ.hasFDerivAt_symm k5 (by rw [hu]; exact k2), fun k => ?_⟩
    set v := u.symm (0, k) with hv
    have h1 : g' b v = (0, k) := by rw [← hu]; exact u.apply_symm_apply _
    have h2 : P (fderiv ℝ f b v) = 0 := congrArg Prod.fst h1
    let Pb : LinearMap.range (fderiv ℝ f b).toLinearMap →ₗ[ℝ] R :=
      P.toLinearMap ∘ₗ Submodule.subtype _
    have hs : Function.Surjective Pb := fun y => by
      refine ⟨⟨fderiv ℝ f b (u.symm (y, 0)), LinearMap.mem_range_self _ _⟩, ?_⟩
      have : g' b (u.symm (y, 0)) = (y, 0) := by rw [← hu]; exact u.apply_symm_apply _
      exact congrArg Prod.fst this
    have hi := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank k4).mpr hs
    have h3 : Pb ⟨fderiv ℝ f b v, LinearMap.mem_range_self _ _⟩ = Pb 0 := by
      rw [map_zero]; exact h2
    exact congrArg Subtype.val (hi h3)
  -- `f` depends only on the first factor
  have hconst : ∀ p ∈ Metric.ball (g a) r, f (Φ.symm p) = f (Φ.symm (p.1, (g a).2)) := by
    intro p hp
    have hp' := hp
    rw [← ball_prod_same] at hp'
    have hmem : ∀ k ∈ Metric.ball (g a).2 r, (p.1, k) ∈ Metric.ball (g a) r := fun k hk => by
      rw [← ball_prod_same]; exact ⟨hp'.1, hk⟩
    have hd : ∀ k ∈ Metric.ball (g a).2 r, HasFDerivWithinAt (fun k => f (Φ.symm (p.1, k)))
        (0 : N →L[ℝ] E) (Metric.ball (g a).2 r) k := fun k hk => by
      obtain ⟨h', h1, h2⟩ := hker _ (hmem k hk)
      have h3 := (hB _ (hmem k hk)).1.1.hasFDerivAt.comp (p.1, k) h1
      have h4 : HasFDerivAt (fun k : N => (p.1, k)) (ContinuousLinearMap.inr ℝ R N) k :=
        (hasFDerivAt_const p.1 k).prodMk (hasFDerivAt_id k)
      have h5 := HasFDerivAt.comp k h3 h4
      refine HasFDerivAt.hasFDerivWithinAt (h5.congr_fderiv ?_)
      ext1 k'
      exact h2 k'
    have hn := (convex_ball (g a).2 r).norm_image_sub_le_of_norm_hasFDerivWithin_le (C := 0) hd
      (fun k _ => by simp) (Metric.mem_ball_self hr0) hp'.2
    rw [zero_mul] at hn
    exact sub_eq_zero.mp (norm_le_zero_iff.mp hn)
  have hUo : {b | b ∈ Φ.source ∧ g b ∈ Metric.ball (g a) r} ∈ 𝓝 a := by
    filter_upwards [Φ.open_source.mem_nhds hΦa,
      hstrict.continuousAt.eventually (Metric.ball_mem_nhds (g a) hr0)] with b h1 h2
    exact ⟨h1, h2⟩
  obtain ⟨K, hK, hKU, hKc⟩ := local_compact_nhds hUo
  refine ⟨K, hKc, hK, Set.subset_eq_empty (interior_mono ?_)
    (interior_image_eq_empty (R := R) (s := Metric.ball (g a).1 r) hr P
      (φ := fun y => f (Φ.symm (y, (g a).2))) fun y hy => ?_)⟩
  · rintro _ ⟨b, hb, rfl⟩
    obtain ⟨h1, h2⟩ := hKU hb
    have h3 := h2
    rw [← ball_prod_same] at h3
    refine ⟨((g b).1 : E), ?_, ?_⟩
    · rw [Set.mem_preimage, hP]; exact h3.1
    · change f (Φ.symm (P ((g b).1 : E), (g a).2)) = f b
      rw [hP, ← hconst _ h2, ← hΦ, Φ.left_inv h1]
  · have hm : (y, (g a).2) ∈ Metric.ball (g a) r := by
      rw [← ball_prod_same]; exact ⟨hy, Metric.mem_ball_self hr0⟩
    obtain ⟨h', h1, -⟩ := hker _ hm
    have h3 := (hB _ hm).1.1.hasFDerivAt.comp (y, (g a).2) h1
    have h4 : HasFDerivAt (fun y : R => (y, (g a).2)) (ContinuousLinearMap.inl ℝ R N) y :=
      (hasFDerivAt_id y).prodMk (hasFDerivAt_const (g a).2 y)
    exact (HasFDerivAt.comp y h3 h4).differentiableAt

end MathlibExt.ConstantRank
