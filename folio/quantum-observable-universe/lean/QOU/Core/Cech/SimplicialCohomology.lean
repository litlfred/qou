import Mathlib.GroupTheory.QuotientGroup.Basic
import Mathlib.Tactic.Group
import Mathlib.Data.Finset.Insert

/-!
# Simplicial 2-cohomology of a finite complex

For a finite family of faces `F : Finset (Finset V)` and a commutative group `G`:
ordered simplices `Simp1 F`, `Simp2 F`, `Simp3 F`, the coboundaries `simpD1`, `simpD2`
with `simpD2 ∘ simpD1 = 1`, cocycles `SimplicialZ2 F G`, coboundaries
`SimplicialB2 F G`, the quotient `SimplicialH2 F G`, and its functoriality in `G`
(`SimplicialH2.map`). Finite combinatorics and group theory only.

This is the combinatorial side of the Čech–simplicial comparison. It was extracted
from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`); names and
namespace (`QOU.CentralExtension.Cech`) are unchanged. The geometric side (star
covers of a linear triangulation, the Lebesgue-number refinement, and the
identification `Ȟ² ≅ H²_simp`) stays in the source file: that is the family's one
archimedean step (T3, Čech ≅ simplicial on a good cover).

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.CentralExtension.Cech

/-! ## §1. Simplicial 2-Cohomology `SimplicialH2 F G` of a Finite Complex -/

section SimplicialComplex

/-- A finite vertex subset `S : Finset V` is a simplex of `F : Finset (Finset V)` if `S ⊆ f` for
some face `f ∈ F`. -/
def IsSimplex {V : Type} (F : Finset (Finset V)) (S : Finset V) : Prop :=
  ∃ f ∈ F, S ⊆ f

theorem isSimplex_mono {V : Type} {F : Finset (Finset V)} {S S' : Finset V}
    (hsub : S' ⊆ S) (hS : IsSimplex F S) : IsSimplex F S' := by
  obtain ⟨f, hf, hSf⟩ := hS
  exact ⟨f, hf, hsub.trans hSf⟩

/-- Ordered 1-simplices `(i, j)` of `F` (`{i, j}` lies in a face of `F`). -/
abbrev Simp1 {V : Type} [DecidableEq V] (F : Finset (Finset V)) : Type :=
  { p : V × V // IsSimplex F {p.1, p.2} }

/-- Ordered 2-simplices `(i, j, k)` of `F` (`{i, j, k}` lies in a face of `F`). -/
abbrev Simp2 {V : Type} [DecidableEq V] (F : Finset (Finset V)) : Type :=
  { t : V × V × V // IsSimplex F {t.1, t.2.1, t.2.2} }

/-- Ordered 3-simplices `(i, j, k, l)` of `F` (`{i, j, k, l}` lies in a face of `F`). -/
abbrev Simp3 {V : Type} [DecidableEq V] (F : Finset (Finset V)) : Type :=
  { q : V × V × V × V // IsSimplex F {q.1, q.2.1, q.2.2.1, q.2.2.2} }

section BoundaryFaces

variable {V : Type} [DecidableEq V] {F : Finset (Finset V)}

theorem simp2_face12 (t : Simp2 F) : IsSimplex F {t.1.1, t.1.2.1} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) t.2

theorem simp2_face23 (t : Simp2 F) : IsSimplex F {t.1.2.1, t.1.2.2} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) t.2

theorem simp2_face13 (t : Simp2 F) : IsSimplex F {t.1.1, t.1.2.2} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) t.2

theorem simp3_face234 (q : Simp3 F) : IsSimplex F {q.1.2.1, q.1.2.2.1, q.1.2.2.2} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) q.2

theorem simp3_face134 (q : Simp3 F) : IsSimplex F {q.1.1, q.1.2.2.1, q.1.2.2.2} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) q.2

theorem simp3_face124 (q : Simp3 F) : IsSimplex F {q.1.1, q.1.2.1, q.1.2.2.2} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) q.2

theorem simp3_face123 (q : Simp3 F) : IsSimplex F {q.1.1, q.1.2.1, q.1.2.2.1} :=
  isSimplex_mono (by intro x hx; simp at hx ⊢; tauto) q.2

end BoundaryFaces

section SimplicialCohomology

variable {V : Type} [DecidableEq V] (F : Finset (Finset V))
variable (G : Type) [CommGroup G]

/-- First simplicial coboundary `δ₁ : C¹(F; G) →* C²(F; G)`,
`(δ₁ w)(i, j, k) = w(i, j) * w(j, k) * w(i, k)⁻¹`. -/
def simpD1 : (Simp1 F → G) →* (Simp2 F → G) where
  toFun w t :=
    w ⟨(t.1.1, t.1.2.1), simp2_face12 t⟩ *
      w ⟨(t.1.2.1, t.1.2.2), simp2_face23 t⟩ *
      (w ⟨(t.1.1, t.1.2.2), simp2_face13 t⟩)⁻¹
  map_one' := by funext _; simp
  map_mul' u v := by
    funext t
    simp only [Pi.mul_apply, mul_inv]
    ac_rfl

/-- Second simplicial coboundary `δ₂ : C²(F; G) →* C³(F; G)`,
`(δ₂ c)(i, j, k, l) = c(j, k, l) * c(i, k, l)⁻¹ * c(i, j, l) * c(i, j, k)⁻¹`. -/
def simpD2 : (Simp2 F → G) →* (Simp3 F → G) where
  toFun c q :=
    c ⟨(q.1.2.1, q.1.2.2.1, q.1.2.2.2), simp3_face234 q⟩ *
      (c ⟨(q.1.1, q.1.2.2.1, q.1.2.2.2), simp3_face134 q⟩)⁻¹ *
      c ⟨(q.1.1, q.1.2.1, q.1.2.2.2), simp3_face124 q⟩ *
      (c ⟨(q.1.1, q.1.2.1, q.1.2.2.1), simp3_face123 q⟩)⁻¹
  map_one' := by funext _; simp
  map_mul' a b := by
    funext q
    simp only [Pi.mul_apply, mul_inv]
    ac_rfl

/-- **Simplicial cochain complex identity `δ₂ ∘ δ₁ = 1`.** -/
theorem simpD2_comp_simpD1 : (simpD2 F G).comp (simpD1 F G) = 1 := by
  ext w q
  simp only [MonoidHom.comp_apply, MonoidHom.one_apply, Pi.one_apply, simpD2, simpD1,
    MonoidHom.coe_mk, OneHom.coe_mk]
  let t123 : Simp2 F := ⟨(q.1.1, q.1.2.1, q.1.2.2.1), simp3_face123 q⟩
  let t234 : Simp2 F := ⟨(q.1.2.1, q.1.2.2.1, q.1.2.2.2), simp3_face234 q⟩
  let t134 : Simp2 F := ⟨(q.1.1, q.1.2.2.1, q.1.2.2.2), simp3_face134 q⟩
  let a := w ⟨(q.1.1, q.1.2.1), simp2_face12 t123⟩
  let b := w ⟨(q.1.2.1, q.1.2.2.1), simp2_face23 t123⟩
  let c := w ⟨(q.1.2.2.1, q.1.2.2.2), simp2_face23 t234⟩
  let d := w ⟨(q.1.1, q.1.2.2.1), simp2_face13 t123⟩
  let e := w ⟨(q.1.2.1, q.1.2.2.2), simp2_face13 t234⟩
  let f := w ⟨(q.1.1, q.1.2.2.2), simp2_face13 t134⟩
  change (b * c * e⁻¹) * (d * c * f⁻¹)⁻¹ * (a * e * f⁻¹) * (a * b * d⁻¹)⁻¹ = 1
  calc (b * c * e⁻¹) * (d * c * f⁻¹)⁻¹ * (a * e * f⁻¹) * (a * b * d⁻¹)⁻¹
      = (a * a⁻¹) * (b * b⁻¹) * (c * c⁻¹) * (d * d⁻¹) * (e * e⁻¹) * (f * f⁻¹) := by
        simp only [mul_inv, inv_inv]
        ac_rfl
    _ = 1 := by simp

/-- Subgroup of simplicial 2-cocycles `Z²(F; G) = ker δ₂`. -/
def SimplicialZ2 : Subgroup (Simp2 F → G) :=
  (simpD2 F G).ker

theorem mem_simplicialZ2_iff {c : Simp2 F → G} :
    c ∈ SimplicialZ2 F G ↔
      ∀ q : Simp3 F,
        c ⟨(q.1.1, q.1.2.1, q.1.2.2.1), simp3_face123 q⟩ *
          c ⟨(q.1.1, q.1.2.2.1, q.1.2.2.2), simp3_face134 q⟩ =
        c ⟨(q.1.2.1, q.1.2.2.1, q.1.2.2.2), simp3_face234 q⟩ *
          c ⟨(q.1.1, q.1.2.1, q.1.2.2.2), simp3_face124 q⟩ := by
  rw [SimplicialZ2, MonoidHom.mem_ker]
  constructor
  · intro hc q
    have hq := congrFun hc q
    simp only [simpD2, MonoidHom.coe_mk, OneHom.coe_mk, Pi.one_apply] at hq
    let x123 := c ⟨(q.1.1, q.1.2.1, q.1.2.2.1), simp3_face123 q⟩
    let x134 := c ⟨(q.1.1, q.1.2.2.1, q.1.2.2.2), simp3_face134 q⟩
    let x234 := c ⟨(q.1.2.1, q.1.2.2.1, q.1.2.2.2), simp3_face234 q⟩
    let x124 := c ⟨(q.1.1, q.1.2.1, q.1.2.2.2), simp3_face124 q⟩
    change x234 * x134⁻¹ * x124 * x123⁻¹ = 1 at hq
    change x123 * x134 = x234 * x124
    have hmul : (x234 * x134⁻¹ * x124 * x123⁻¹) * (x123 * x134) = x234 * x124 := by
      calc (x234 * x134⁻¹ * x124 * x123⁻¹) * (x123 * x134)
          = (x234 * x124) * (x134⁻¹ * x134) * (x123⁻¹ * x123) := by ac_rfl
        _ = x234 * x124 := by simp
    rw [hq, one_mul] at hmul
    exact hmul
  · intro hc
    funext q
    simp only [simpD2, MonoidHom.coe_mk, OneHom.coe_mk, Pi.one_apply]
    have hq := hc q
    calc c ⟨(q.1.2.1, q.1.2.2.1, q.1.2.2.2), simp3_face234 q⟩ *
          (c ⟨(q.1.1, q.1.2.2.1, q.1.2.2.2), simp3_face134 q⟩)⁻¹ *
          c ⟨(q.1.1, q.1.2.1, q.1.2.2.2), simp3_face124 q⟩ *
          (c ⟨(q.1.1, q.1.2.1, q.1.2.2.1), simp3_face123 q⟩)⁻¹
        = (c ⟨(q.1.2.1, q.1.2.2.1, q.1.2.2.2), simp3_face234 q⟩ *
            c ⟨(q.1.1, q.1.2.1, q.1.2.2.2), simp3_face124 q⟩) *
          (c ⟨(q.1.1, q.1.2.1, q.1.2.2.1), simp3_face123 q⟩ *
            c ⟨(q.1.1, q.1.2.2.1, q.1.2.2.2), simp3_face134 q⟩)⁻¹ := by
          simp only [mul_inv]
          ac_rfl
      _ = 1 := by rw [← hq, mul_inv_cancel]

/-- Coboundary map `δ₁` landing inside `SimplicialZ2 F G`. -/
def simpD1ToZ2 : (Simp1 F → G) →* SimplicialZ2 F G :=
  (simpD1 F G).codRestrict (SimplicialZ2 F G) fun w => by
    rw [SimplicialZ2, MonoidHom.mem_ker, ← MonoidHom.comp_apply, simpD2_comp_simpD1]
    rfl

/-- Subgroup of simplicial 2-coboundaries `B²(F; G) ≤ Z²(F; G)`. -/
def SimplicialB2 : Subgroup (SimplicialZ2 F G) :=
  (simpD1ToZ2 F G).range

/-- **Simplicial 2-cohomology group `SimplicialH2 F G := Z²(F; G) ⧸ B²(F; G)`.** -/
abbrev SimplicialH2 : Type :=
  SimplicialZ2 F G ⧸ SimplicialB2 F G

/-- Canonical quotient homomorphism `Z²(F; G) →* SimplicialH2 F G`. -/
def simplicialH2Mk : SimplicialZ2 F G →* SimplicialH2 F G :=
  QuotientGroup.mk' (SimplicialB2 F G)

theorem simplicialH2Mk_eq_iff {z₁ z₂ : SimplicialZ2 F G} :
    simplicialH2Mk F G z₁ = simplicialH2Mk F G z₂ ↔
      ∃ w : Simp1 F → G, ∀ t : Simp2 F, z₂.1 t = z₁.1 t * simpD1 F G w t := by
  rw [simplicialH2Mk, QuotientGroup.mk'_apply, QuotientGroup.mk'_apply, QuotientGroup.eq]
  change z₁⁻¹ * z₂ ∈ (simpD1ToZ2 F G).range ↔ _
  rw [MonoidHom.mem_range]
  constructor
  · rintro ⟨w, hw⟩
    refine ⟨w, fun t => ?_⟩
    have ht := congrFun (congrArg Subtype.val hw) t
    change simpD1 F G w t = (z₁.1 t)⁻¹ * z₂.1 t at ht
    rw [ht]
    group
  · rintro ⟨w, hw⟩
    refine ⟨w, Subtype.ext (funext fun t => ?_)⟩
    change simpD1 F G w t = (z₁.1 t)⁻¹ * z₂.1 t
    rw [hw t]
    group

/-- Functorial coefficient map `SimplicialH2 F G →* SimplicialH2 F H` along `φ : G →* H`. -/
def SimplicialH2.map {H : Type} [CommGroup H] (φ : G →* H) :
    SimplicialH2 F G →* SimplicialH2 F H :=
  QuotientGroup.lift (SimplicialB2 F G)
    ((simplicialH2Mk F H).comp
      { toFun := fun z => ⟨fun t => φ (z.1 t), by
          rw [mem_simplicialZ2_iff]
          intro q
          have hq := (mem_simplicialZ2_iff F G).mp z.2 q
          simpa only [← map_mul] using congrArg φ hq⟩
        map_one' := Subtype.ext (funext fun _ => map_one φ)
        map_mul' := fun a b => Subtype.ext (funext fun _ => map_mul φ _ _) })
    (by
      rintro _ ⟨w, rfl⟩
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply]
      symm
      rw [show (1 : SimplicialH2 F H) = simplicialH2Mk F H 1 from (map_one _).symm,
        simplicialH2Mk_eq_iff]
      refine ⟨fun p => φ (w p), fun t => ?_⟩
      change φ (simpD1 F G w t) = 1 * simpD1 F H (fun p => φ (w p)) t
      simp [simpD1, map_mul, map_inv])

end SimplicialCohomology

end SimplicialComplex

end QOU.CentralExtension.Cech
