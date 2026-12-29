import QOU.Transcendental.BringsSurface.CurveTriangulation.TendstoSegment
import QOU.Transcendental.MathlibExt.FreeQuotientSection.ExistsTendstoSection
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.ExtendFrom
import Mathlib.Topology.LocalAtTarget
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A fundamental triangle in Bring's curve

Archimedean step: T3 `IsModel.exists_fundamental`
-/

set_option autoImplicit false

namespace QOU.Brings.CurveChambers

open Filter Topology Equiv Set ComplexConjugate
open QOU.Brings.QuinticRoots QOU.Brings.TriangleFold QOU.Brings.TriangleSides

variable {X : Type*} [TopologicalSpace X] {E : X → Fin 5 → ℂ}

/-- **The fundamental triangle.** The fold has a continuous section over the whole closed triangle, with
values of nonnegative orientation. -/
theorem IsModel.exists_fundamental [CompactSpace X] [T2Space X] (h : IsModel E) :
    ∃ s : (Fin 3 → ℝ) → X, ContinuousOn s Tri ∧ ∀ t ∈ Tri, shape (E (s t)) = t ∧ 0 ≤ orient (E (s t)) := by
  obtain ⟨S⟩ := h.exists_symmetries
  have centre_mem : (fun _ => 1 / 3 : Fin 3 → ℝ) ∈ TriC ℝ := ⟨⟨fun _ => by norm_num, by simp⟩, fun _ => by norm_num⟩
  have tri_subset_closure : Tri ⊆ closure (TriC ℝ) := fun t ht => by
    refine mem_closure_of_tendsto (tendsto_segment t fun _ => 1 / 3) ?_
    filter_upwards [Ioo_mem_nhdsGT (zero_lt_one (α := ℝ))] with r hr
    exact mem_triC_of ht centre_mem hr.1 hr.2.le
  let Z := {x : X // 0 ≤ orient (E x)}
  haveI : CompactSpace Z := isCompact_iff_compactSpace.1 (isClosed_le continuous_const h.continuous_shape_orient.2).isCompact
  let T : Z → Fin 3 → ℝ := fun z => shape (E z.1)
  have hT : Continuous T := h.continuous_shape_orient.1.comp continuous_subtype_val
  -- the action on the part over the triangle without corners
  letI : MulAction (Perm (Fin 5)) X :=
    { smul := S.act
      one_smul := (h.act_laws S).1
      mul_smul := (h.act_laws S).2.1 }
  let Y := T ⁻¹' (TriC ℝ)
  let A : MulAction (Perm (Fin 5)) Y :=
    { smul := fun g y => ⟨⟨g • y.1.1, ((h.invariant_act S g y.1.1).2).symm ▸ y.1.2⟩, by
        show shape (E (g • y.1.1)) ∈ (TriC ℝ)
        rw [show shape (E (g • y.1.1)) = shape (E y.1.1) from (h.invariant_act S g y.1.1).1]; exact y.2⟩
      one_smul := fun y => Subtype.ext (Subtype.ext (one_smul _ y.1.1))
      mul_smul := fun g k y => Subtype.ext (Subtype.ext (mul_smul g k y.1.1)) }
  letI := A
  have hval : ∀ (g : Perm (Fin 5)) (y : Y), (g • y).1.1 = g • y.1.1 := fun _ _ => rfl
  haveI : ContinuousConstSMul (Perm (Fin 5)) Y := ⟨fun g => by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact ((h.continuous_symmetries S).1 g).comp (continuous_subtype_val.comp continuous_subtype_val)⟩
  let T' : Y → (TriC ℝ) := (TriC ℝ).restrictPreimage T
  have hsurj : Function.Surjective T' := by
    rintro ⟨t, ht⟩
    obtain ⟨x, hx, hxt⟩ := h.exists_shape ht.1
    exact ⟨⟨⟨x, hx⟩, by show shape (E x) ∈ (TriC ℝ); rw [hxt]; exact ht⟩, Subtype.ext hxt⟩
  have hq : IsQuotientMap T' :=
    (IsClosedMap.restrictPreimage hT.isClosedMap (TriC ℝ)).isQuotientMap hT.restrictPreimage hsurj
  have hfib : ∀ a b : Y, T' a = T' b ↔ ∃ g : Perm (Fin 5), g • b = a := by
    intro a b
    constructor
    · intro hab
      obtain ⟨g, hg⟩ := h.exists_act_eq S (x := a.1.1) (y := b.1.1) (congrArg Subtype.val hab) a.1.2 b.1.2
      exact ⟨g, Subtype.ext (Subtype.ext hg)⟩
    · rintro ⟨g, rfl⟩
      exact Subtype.ext ((h.invariant_act S g b.1.1).1)
  have hfree : ∀ (g : Perm (Fin 5)) (y : Y), g • y = y → g = 1 := fun g y hy =>
    h.free S y.2 (congrArg (fun z : Y => z.1.1) hy)
  haveI : LocallyPathConnectedSpace (TriC ℝ) := convex_triC.locPathConnectedSpace
  haveI : ContractibleSpace (TriC ℝ) := convex_triC.contractibleSpace ⟨_, centre_mem⟩
  obtain ⟨s₀, hs₀⟩ := MathlibExt.FreeQuotientSection.exists_section T' hq hfib hfree
  -- the section as a function on the plane
  obtain ⟨z₀, -⟩ : ∃ z : Z, True := ⟨(s₀ ⟨_, centre_mem⟩).1, trivial⟩
  let s₁ : (Fin 3 → ℝ) → Z := Function.extend (Subtype.val : TriC ℝ → Fin 3 → ℝ) (fun t => (s₀ t).1) fun _ => z₀
  have hs₁ : ∀ t : TriC ℝ, s₁ t = (s₀ t).1 := fun t => Subtype.val_injective.extend_apply _ _ t
  have hs₁c : ContinuousOn s₁ (TriC ℝ) := by
    rw [continuousOn_iff_continuous_restrict]
    refine (continuous_subtype_val.comp s₀.continuous).congr fun t => ?_
    exact (hs₁ t).symm
  have hs₁T : ∀ t ∈ (TriC ℝ), T (s₁ t) = t := fun t ht => by
    have := congrArg Subtype.val (hs₀ ⟨t, ht⟩)
    rw [hs₁ ⟨t, ht⟩]; exact this
  have hlim : ∀ t ∈ Tri, ∃ z, T z = t ∧ Tendsto s₁ (𝓝[(TriC ℝ)] t) (𝓝 z) := by
    intro t ht
    obtain ⟨x, hx, hxt⟩ := h.exists_shape ht
    refine MathlibExt.FreeQuotientSection.exists_tendsto_section T hT (TriC ℝ) s₁ hs₁c hs₁T t ?_ ⟨⟨x, hx⟩, hxt⟩ ?_
    · refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
      refine (Set.finite_range fun g : Perm (Fin 5) => g • x).subset ?_
      rintro _ ⟨z, hz, rfl⟩
      exact h.exists_act_eq S (x := z.1) (y := x) (hz.trans hxt.symm) z.2 hx
    · intro W hW
      obtain ⟨ε, hε, hεW⟩ := Metric.mem_nhds_iff.1 hW
      exact ⟨_, Metric.ball_mem_nhds t hε, hεW, ((convex_ball t ε).inter convex_triC).isPreconnected⟩
  refine ⟨fun t => (extendFrom (TriC ℝ) s₁ t).1, ?_, fun t ht => ?_⟩
  · exact continuous_subtype_val.comp_continuousOn
      (continuousOn_extendFrom tri_subset_closure fun t ht => (hlim t ht).imp fun _ hz => hz.2)
  · obtain ⟨z, hz, hz'⟩ := hlim t ht
    have he : extendFrom (TriC ℝ) s₁ t = z := extendFrom_eq (tri_subset_closure ht) hz'
    simp only [he]
    exact ⟨hz, z.2⟩

end QOU.Brings.CurveChambers
