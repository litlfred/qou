import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.ChartPush
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorSubmanifold

/-!
# A push for every compact set, from finitely many chart pushes

Toward the collar push of bean `qou-uw6b`. Assume every chart is a half-space chart,
`range I = {x | 0 ≤ x₂}`. Let `K` be a compact set of interior points (the loops).

`exists_chartPush_near`: near a boundary point `y` outside `K`, a chart push at `y` whose bump is
positive at `y` and whose box misses `K`. The bump is a `ContDiffBump` around the tangential part
of `φ y`; the box is small enough to lie in a ball inside the chart's target that the chart's
inverse sends off `K`.

`exists_pushOn_of_isCompact`: every compact `S` has a push into the interior that is the identity
near `K`. The boundary part `S \ U` is compact (the interior `U` is open), so finitely many of
these chart pushes cover it, and `PushOn.biUnion` composes them; points of `S` already in `U`
stay there by `keep`.

`link_interiorOpens_iff_of_halfSpace`: for two continuous loops in the interior, the linking
number in the interior submanifold equals the one in `M`.
-/

set_option autoImplicit false
open Set Filter Topology Metric
open scoped Manifold
open MathlibExt.KhesinCorrected MathlibExt.KhesinClosed.HalfSpacePush

namespace MathlibExt.KhesinClosed

local notation "e₂" => EuclideanSpace.single (2 : Fin 3) (1 : ℝ)

/-- The box of a bump supported in a ball around the tangential part of a boundary point `p`
lies in a ball around `p`. -/
lemma pushBox_subset_closedBall {ε c r : ℝ} {χ : E3 → ℝ} {p : E3} (hp : p 2 = 0)
    (hχ : tsupport χ ⊆ closedBall (tang p) r) :
    pushBox ε c χ ⊆ closedBall p (r + (ε + c * ε ^ 2)) := by
  rintro x ⟨h0, h1, h2⟩
  have hx : x - p = (tang x - tang p) + x 2 • e₂ := by
    simp only [tang, hp, zero_smul, sub_zero]; abel
  have hn : ‖x 2 • e₂‖ = x 2 := by
    rw [norm_smul, EuclideanSpace.norm_single, norm_one, mul_one, Real.norm_eq_abs,
      abs_of_nonneg h0]
  have ht := hχ h2
  rw [mem_closedBall, dist_eq_norm] at ht ⊢
  rw [hx]
  calc ‖tang x - tang p + x 2 • e₂‖
        ≤ ‖tang x - tang p‖ + ‖x 2 • e₂‖ := norm_add_le _ _
    _ ≤ r + (ε + c * ε ^ 2) := by rw [hn]; linarith

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M] [T2Space M]

/-- **A chart push near a boundary point**, positive at the point and the identity near `K`. -/
theorem exists_chartPush_near (hrange : range I = {x : E3 | 0 ≤ x 2}) {K : Set M}
    (hK : IsClosed K) {y : M} (hy : y ∉ interiorPoints I M) (hyK : y ∉ K) :
    ∃ (V : Set M) (Φ : M → M), IsOpen V ∧ y ∈ V ∧ PushOn I (interiorPoints I M) V K Φ := by
  set φ := extChartAt I y with hφ
  have hy2 : φ y 2 = 0 := by
    refine le_antisymm (not_lt.1 fun h => hy ?_)
      (two_nonneg_of_target hrange (mem_extChartAt_target y))
    exact interior_of_two_pos hrange (mem_extChartAt_source y) h
  have hV : φ.target ∩ φ.symm ⁻¹' Kᶜ ∈ 𝓝[range I] (φ y) := by
    refine inter_mem (extChartAt_target_mem_nhdsWithin y) ?_
    have := extChartAt_preimage_mem_nhdsWithin (I := I) (x := y) (s := univ) (t := Kᶜ)
      (by rw [nhdsWithin_univ]; exact hK.isOpen_compl.mem_nhds hyK)
    rwa [preimage_univ, univ_inter] at this
  obtain ⟨ρ, hρ, hball⟩ := Metric.mem_nhdsWithin_iff.1 hV
  let f : ContDiffBump (tang (φ y)) := ⟨ρ / 6, ρ / 3, by positivity, by linarith⟩
  set ε := min (1 / 4 : ℝ) (ρ / 3) with hεdef
  have hε : 0 < ε := lt_min (by norm_num) (by positivity)
  have hε1 : ε ≤ 1 / 4 := min_le_left _ _
  have hε2 : ε ≤ ρ / 3 := min_le_right _ _
  have hsub : pushBox ε 1 f ⊆ ball (φ y) ρ ∩ range I := by
    intro x hx
    refine ⟨?_, by rw [hrange]; exact hx.1⟩
    have := pushBox_subset_closedBall (r := ρ / 3) hy2
      (by rw [f.tsupport_eq]) hx
    rw [mem_closedBall] at this; rw [mem_ball]
    nlinarith
  have hbox : pushBox ε 1 f ⊆ φ.target := fun x hx => (hball (hsub hx)).1
  have hdisj : Disjoint K (chartBox (I := I) y ε 1 f) := by
    refine Set.disjoint_left.2 fun z hzK ⟨x, hx, hxz⟩ => ?_
    exact (hball (hsub hx)).2 (hxz ▸ hzK)
  refine ⟨{z | z ∈ φ.source ∧ 0 < f (tang (φ z))}, chartPush (I := I) y ε 1 f, ?_, ?_, ?_⟩
  · exact (continuousOn_extChartAt y).isOpen_inter_preimage (isOpen_extChartAt_source y)
      (isOpen_lt continuous_const
        ((f.contDiff (n := 0)).continuous.comp contDiff_tang.continuous))
  · exact ⟨mem_extChartAt_source y, f.pos_of_mem_ball (mem_ball_self (by positivity))⟩
  · exact pushOn_chartPush hrange hε one_pos (by linarith) f.contDiff f.hasCompactSupport
      (fun _ => f.nonneg) (fun _ => f.le_one) hbox hdisj

/-- **Every compact set has a push into the interior** that is the identity near the compact
set `K` of interior points. -/
theorem exists_pushOn_of_isCompact (hrange : range I = {x : E3 | 0 ≤ x 2}) {S K : Set M}
    (hS : IsCompact S) (hK : IsCompact K) (hKU : K ⊆ interiorPoints I M) :
    ∃ Φ : M → M, PushOn I (interiorPoints I M) S K Φ := by
  set U := interiorPoints I M
  have hT : IsCompact (S \ U) := hS.diff isOpen_interiorPoints
  have hloc : ∀ y ∈ S \ U, ∃ (V : Set M) (Φ : M → M), IsOpen V ∧ y ∈ V ∧ PushOn I U V K Φ :=
    fun y hy => exists_chartPush_near hrange hK.isClosed hy.2 fun h => hy.2 (hKU h)
  choose V Φ hVo hyV hP using hloc
  obtain ⟨t, ht⟩ := hT.elim_nhds_subcover' V fun y hy => (hVo y hy).mem_nhds (hyV y hy)
  obtain ⟨ψ, hψ⟩ := PushOn.biUnion t (fun i : ↥(S \ U) => V i i.2) (fun i => Φ i i.2)
    fun i _ => hP i i.2
  refine ⟨ψ, { hψ with into := fun x hx => ?_ }⟩
  by_cases hxU : x ∈ U
  · exact hψ.keep hxU
  · exact hψ.into x (ht ⟨hx, hxU⟩)

/-- **Linking in the interior equals linking in `M`**, for continuous loops in the interior of a
manifold whose charts are half-space charts. -/
theorem link_interiorOpens_iff_of_halfSpace (hrange : range I = {x : E3 | 0 ≤ x 2})
    (μ : ThreeForm I M) {a b : ℝ → interiorOpens I M} {n : ℤ}
    (ha : ContinuousOn (fun s => (a s : M)) (Icc 0 1))
    (hb : ContinuousOn (fun t => (b t : M)) (Icc 0 1)) :
    Link (restrictForm μ (interiorOpens I M)) a b n ↔
      Link μ (Subtype.val ∘ a) (Subtype.val ∘ b) n := by
  refine link_iff_of_pushOn (interiorOpens I M) μ fun S hS => ?_
  refine exists_pushOn_of_isCompact hrange hS
    ((isCompact_Icc.image_of_continuousOn ha).union (isCompact_Icc.image_of_continuousOn hb)) ?_
  rintro _ (⟨s, -, rfl⟩ | ⟨t, -, rfl⟩)
  · exact (a s).2
  · exact (b t).2

end MathlibExt.KhesinClosed
