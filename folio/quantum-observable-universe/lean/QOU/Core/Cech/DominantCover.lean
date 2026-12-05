import MathlibExt.CechColimitConverse
import QOU.Core.Cech.CoefficientChange

/-!
# Čech `H²` of a cover with a dominant member

In a thin category (for example `Opens X`), a 2-cocycle of a commutative
presheaf of groups on a family with a **dominant** member `U o` (every `U i`
maps to `U o`) is a coboundary, with the textbook witness `α_ij := c_ijo`. In the
colimit `Ȟ²` this makes the class of any cocycle on such a cover trivial, and if
every admissible cover has a dominant member, `Ȟ²` is a single point.

Pure algebra on a thin category: no topology, no analysis.

Extracted from `QOU.Transcendental.BraidKnotOctonion.CechDominantCover` by the
per-theorem transcendental strangler (owner 2026-12-04, bean `qou-tnz4`). Names
and namespace (`QOU.CentralExtension.CechGerbe`) are unchanged.

* `TwoCocycle.rel_one_of_dominant`, `cechClass_eq_one_of_dominant`,
  `Cover.refinesDominant`, `eq_cechClass_one_of_forall_dominant`.

No `sorry`, no axiom, no empirical input.
-/

universe w' w v u

namespace QOU.CentralExtension.CechGerbe

open CategoryTheory Opposite

variable {C : Type u} [Category.{v} C] [Quiver.IsThin C]

section Dominant

variable {I : Type w'} {U : I → C} {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}}

/-- **A cocycle on a family with a dominant member is a coboundary.** In a thin
category, if every `U i` maps to `U o`, then `c` is cohomologous to the trivial
cocycle, via `α_ij := c_ijo`. -/
theorem TwoCocycle.rel_one_of_dominant (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (c : TwoCocycle U 𝒜) (o : I) (s : ∀ i, U i ⟶ U o) :
    TwoCocycle.Rel TwoCocycle.one c := by
  let α : PresheafOfGroups.OneCochain 𝒜 U :=
    { ev := fun i j _ a b => c.ev i j o a b (a ≫ s i)
      ev_precomp := fun i j _ _ φ a b => by
        rw [c.ev_precomp, Category.assoc] }
  refine ⟨α, fun i j k T a b d => ?_⟩
  letI : CommGroup (𝒜.obj (op T)) := { (inferInstance : Group _) with mul_comm := hcomm _ }
  have hb : b ≫ s j = a ≫ s i := Subsingleton.elim _ _
  have hd : d ≫ s k = a ≫ s i := Subsingleton.elim _ _
  show c.ev i j k a b d = 1 * (c.ev i j o a b (a ≫ s i) * c.ev j k o b d (b ≫ s j) *
    (c.ev i k o a d (a ≫ s i))⁻¹)
  have hcoc := c.cocycle i j k o a b d (a ≫ s i)
  rw [hb, one_mul, eq_mul_inv_iff_mul_eq, mul_comm (c.ev i j o _ _ _), hcoc]

end Dominant

section Colimit

variable {X : C} {𝒜 : Cᵒᵖ ⥤ GrpCat.{w}} {Cov : Cover.{w'} X → Prop}

/-- In the colimit `Ȟ²`, a cocycle on an admissible cover with a member `𝒰.obj o`
receiving a map from `X` has trivial class. -/
theorem cechClass_eq_one_of_dominant (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) (o : 𝒰.ι) (t : X ⟶ 𝒰.obj o) (c : TwoCocycle 𝒰.obj 𝒜) :
    cechClass 𝒰 h𝒰 c = cechClass 𝒰 h𝒰 TwoCocycle.one :=
  (cechClass_eq_of_rel 𝒰 h𝒰 (TwoCocycle.rel_one_of_dominant hcomm c o
    (fun i => 𝒰.arr i ≫ t))).symm

/-- Any cover refines a cover with a member receiving a map from `X`. -/
def Cover.refinesDominant (𝒱 𝒰 : Cover.{w'} X) (o : 𝒰.ι) (t : X ⟶ 𝒰.obj o) :
    𝒱.Refines 𝒰 where
  r _ := o
  f j := 𝒱.arr j ≫ t
  w _ := Subsingleton.elim _ _

/-- **`Ȟ²` is a point when every admissible cover has a dominant member.** -/
theorem eq_cechClass_one_of_forall_dominant
    (hcomm : ∀ (T : Cᵒᵖ) (x y : 𝒜.obj T), x * y = y * x)
    (hdom : ∀ 𝒰 : Cover.{w'} X, Cov 𝒰 → ∃ o, Nonempty (X ⟶ 𝒰.obj o))
    (x : CechH2 𝒜 Cov) (𝒰 : Cover.{w'} X) (h𝒰 : Cov 𝒰) :
    x = cechClass 𝒰 h𝒰 TwoCocycle.one := by
  induction x using Quot.ind with
  | mk y =>
    obtain ⟨𝒱, h𝒱, c⟩ := y
    obtain ⟨o, ⟨t⟩⟩ := hdom 𝒱 h𝒱
    obtain ⟨o', ⟨t'⟩⟩ := hdom 𝒰 h𝒰
    change cechClass 𝒱 h𝒱 c = _
    rw [cechClass_eq_one_of_dominant hcomm 𝒱 h𝒱 o t c,
      cechClass_one_pull 𝒰 𝒱 h𝒰 h𝒱 (Cover.refinesDominant 𝒱 𝒰 o' t')]

end Colimit

end QOU.CentralExtension.CechGerbe
