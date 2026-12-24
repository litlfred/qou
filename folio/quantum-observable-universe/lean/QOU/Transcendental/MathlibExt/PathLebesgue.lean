import Mathlib.CategoryTheory.Groupoid.Subgroupoid
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas

/-!
# A Lebesgue-number lemma for subgroupoids of the fundamental groupoid

Let `S` be a subgroupoid of the fundamental groupoid of `X`, and `R i` open sets.  If every path
lying inside a single `R i` has its class in `S`, then so does every path whose points all lie in
`⋃ R i` (`Subgroupoid.mem_of_locally`).

The proof subdivides `[0,1]` at a Lebesgue number of the cover `γ⁻¹(R i)`.  Sub-paths are the
images of straight segments of `[0,1]`; since `[0,1]` is simply connected, any two of them with
the same ends are homotopic, so no explicit reparametrisation is needed.

Archimedean step: T3 `subPath_trans`. The remaining 1 statement(s) of this file are one per module in the `PathLebesgue/` chain; import `QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally` for all of them.

-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory Set unitInterval Metric

/-- The straight segment from `s` to `t` in `[0,1]`. -/
def segI (s t : I) : Path s t where
  toFun u := ⟨(1 - (u : ℝ)) * s + u * t, by
    constructor
    · exact add_nonneg (mul_nonneg (sub_nonneg.2 u.2.2) s.2.1) (mul_nonneg u.2.1 t.2.1)
    · nlinarith [u.2.1, u.2.2, s.2.1, s.2.2, t.2.1, t.2.2]⟩
  continuous_toFun := Continuous.subtype_mk (by fun_prop) _
  source' := by ext; simp
  target' := by ext; simp

lemma segI_apply (s t u : I) : (segI s t u : ℝ) = (1 - (u : ℝ)) * s + u * t := rfl

instance : SimplyConnectedSpace I :=
  haveI : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace (nonempty_Icc.2 zero_le_one)
  inferInstance

variable {X : Type*} [TopologicalSpace X]

/-- The class of a path as an arrow of the fundamental groupoid. -/
def pathHom {x y : X} (p : Path x y) : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y := ⟦p⟧

/-- The sub-path of `f` from `f s` to `f t`. -/
def subPath (f : C(I, X)) (s t : I) : Path (f s) (f t) := (segI s t).map f.continuous

theorem subPath_trans (f : C(I, X)) (s t u : I) :
    ((subPath f s t).trans (subPath f t u)).Homotopic (subPath f s u) := by
  unfold subPath
  rw [← Path.map_trans]
  exact (SimplyConnectedSpace.paths_homotopic _ _).map f


/-- Two paths in a subspace `T` with all points in a simply connected `s ⊆ T` are homotopic. -/
theorem homotopic_of_mem {E : Type*} [TopologicalSpace E] {T s : Set E} (hsT : s ⊆ T)
    [SimplyConnectedSpace s] {x y : T} (p q : Path x y) (hp : ∀ t, (p t : E) ∈ s)
    (hq : ∀ t, (q t : E) ∈ s) : p.Homotopic q := by
  have hx : (x : E) ∈ s := by simpa using hp 0
  have hy : (y : E) ∈ s := by simpa using hp 1
  let lift : ∀ r : Path x y, (∀ t, (r t : E) ∈ s) → Path (⟨x, hx⟩ : s) ⟨y, hy⟩ := fun r hr =>
    { toFun := fun t => ⟨r t, hr t⟩
      continuous_toFun := (continuous_subtype_val.comp r.continuous).subtype_mk _
      source' := Subtype.ext (by simp)
      target' := Subtype.ext (by simp) }
  let ι : C(s, T) := ⟨fun z => ⟨z.1, hsT z.2⟩, continuous_subtype_val.subtype_mk _⟩
  have h := (SimplyConnectedSpace.paths_homotopic (lift p hp) (lift q hq)).map ι
  have e1 : (lift p hp).map ι.continuous = p := Path.ext rfl
  have e2 : (lift q hq).map ι.continuous = q := Path.ext rfl
  rwa [e1, e2] at h

/-- The conjugate of a subgroupoid by a family of anchors `α x : b x ⟶ x`. -/
def Subgroupoid.conjAnchor {G : Type*} [Groupoid G] (S : Subgroupoid G) (b : G → G)
    (α : ∀ x, b x ⟶ x) : Subgroupoid G where
  arrows x y := {p | α x ≫ p ≫ Groupoid.inv (α y) ∈ S.arrows (b x) (b y)}
  inv := by
    intro x y p hp
    simp only [Set.mem_setOf_eq] at hp ⊢
    have := S.inv hp
    simp only [Groupoid.inv_eq_inv] at this ⊢
    convert this using 1
    simp [Category.assoc]
  mul := by
    intro x y z p hp q hq
    simp only [Set.mem_setOf_eq] at hp hq ⊢
    have := S.mul hp hq
    simp only [Groupoid.inv_eq_inv] at this ⊢
    convert this using 1
    simp [Category.assoc]

namespace Subgroupoid

/-- Membership depends only on the underlying map of a path. -/
theorem mem_of_coe_eq (S : Subgroupoid (FundamentalGroupoid X)) {x y x' y' : X} (p : Path x y)
    (q : Path x' y') (hx : x = x') (hy : y = y') (h : ⇑p = ⇑q)
    (hp : (⟦p⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈ S.arrows _ _) :
    (⟦q⟧ : FundamentalGroupoid.mk x' ⟶ FundamentalGroupoid.mk y') ∈ S.arrows _ _ := by
  subst hx hy
  rwa [show q = p from Path.ext h.symm]


end Subgroupoid
end MathlibExt
