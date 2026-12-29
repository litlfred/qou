import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.CechH1ClassTransitionEqOfEquivariantHom
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechPrincipalCircleClassification`, step 4 of 9: `isOpenCover_torsorSectionCover`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isOpenCover_torsorSectionCover
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace
open _root_.CentralExtension
open CentralExtension.CechGerbe
open StackGerbe

namespace CentralExtension.Cech


section SheafTorsorClassification

variable (X : Type) [TopologicalSpace X]
variable (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
variable {X G}


/-- The section cover covers `X`, because `P` is locally non-empty. -/
theorem isOpenCover_torsorSectionCover (P : ContMulSheafTorsor X G) :
    IsOpenCover X (torsorSectionCover P) := by
  intro x
  obtain ⟨V, _, ⟨s⟩, hx⟩ := P.torsor.locallyNonempty (⊤ : Opens X) x trivial
  exact ⟨⟨V, s⟩, hx⟩

/-- The tautological section of `P` over each member `(V, s)` of the section cover: `s` itself. -/
def torsorSectionSec (P : ContMulSheafTorsor X G) (i : (torsorSectionCover P).ι) :
    P.carrier.obj (op ((torsorSectionCover P).obj i)) :=
  i.2

/-- **Exact Bijection `cechH1EquivSheafTorsor` (`Bean qou-bvxd` 4c):**
for any topological space `X` and topological group `G`, the open-cover colimit
`CechH1 (contPresheaf X G) (IsOpenCover X)` is in canonical bijection with isomorphism classes of
multiplicative `C(-, G)`-torsor sheaves `SheafTorsorIsoClass X G`. -/
noncomputable def cechH1EquivSheafTorsor (X : Type) [TopologicalSpace X]
    (G : Type) [TopologicalSpace G] [Group G] [IsTopologicalGroup G] :
    CechH1 (contPresheaf X G) (IsOpenCover X) ≃ SheafTorsorIsoClass X G where
  toFun := Quot.lift
    (fun x => Quotient.mk (sheafTorsorIsoSetoid X G) (contTorsor x.adm x.c))
    (by
      intro x y hs
      apply Quotient.sound
      cases hs with
      | refine x 𝒱 h𝒱 ρ =>
        let P := contTorsor x.adm x.c
        let s' : ∀ j : 𝒱.ι, P.carrier.obj (op (𝒱.obj j)) := fun j =>
          P.carrier.map (ρ.f j).op (cocycleSection (ofOneCocycle x.c) (ρ.r j))
        have htr_eq : toOneCocycle (transition P s') = pullOneCocycle x.cov.obj ρ.r ρ.f x.c := by
          apply oneCocycle_ext'
          ext j j' V a b
          change (transition P s').ev j j' a b = x.c.ev (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')
          apply torsorQuot_eq P
          dsimp only [s']
          erw [← ConcreteCategory.comp_apply, ← ConcreteCategory.comp_apply, ← Functor.map_comp,
            ← Functor.map_comp, ← op_comp, ← op_comp]
          exact (contTorsor_transition x.adm x.c (ρ.r j) (ρ.r j') (a ≫ ρ.f j) (b ≫ ρ.f j')).symm
        show SheafTorsorIsoRel X G _ _
        first | exact sheafTorsorIsoRel_descent P h𝒱 s' | simpa [htr_eq, Function.comp_def] using sheafTorsorIsoRel_descent P h𝒱 s' | (convert sheafTorsorIsoRel_descent P h𝒱 s' using 2 <;> simp [htr_eq, Function.comp_def])
      | coh 𝒰 h𝒰 c₁ c₂ hrel =>
        obtain ⟨h, hh⟩ := hrel
        let P := contTorsor h𝒰 c₁
        let s' : ∀ i : 𝒰.ι, P.carrier.obj (op (𝒰.obj i)) := fun i =>
          P.torsor.action.smul (op (𝒰.obj i)) (h i) (cocycleSection (ofOneCocycle c₁) i)
        have htr_eq : toOneCocycle (transition P s') = c₂ := by
          apply oneCocycle_ext'
          ext i j V a b
          change (transition P s').ev i j a b = c₂.ev i j a b
          apply torsorQuot_eq P
          dsimp only [s']
          rw [P.torsor.action.map_smul, P.torsor.action.map_smul,
            ← P.isMulAction.mul_smul, hh i j a b]
          have hmul :
              ((contPresheaf X G).map a.op (h i) * c₁.ev i j a b *
                  ((contPresheaf X G).map b.op (h j))⁻¹) *
                (contPresheaf X G).map b.op (h j) =
              (contPresheaf X G).map a.op (h i) * c₁.ev i j a b := by
            group
          erw [hmul]
          rw [P.isMulAction.mul_smul, ← contTorsor_transition h𝒰 c₁ i j a b]
          exact rfl
        show SheafTorsorIsoRel X G _ _
        simpa only [htr_eq] using sheafTorsorIsoRel_descent P h𝒰 s')
  invFun := Quotient.lift
    (fun P => cechH1Class (torsorSectionCover P) (isOpenCover_torsorSectionCover P)
      (toOneCocycle (transition P (torsorSectionSec P))))
    (by
      rintro P Q ⟨φ⟩
      exact cechH1Class_transition_eq_of_equivariantHom φ
        (isOpenCover_torsorSectionCover P) (torsorSectionSec P)
        (isOpenCover_torsorSectionCover Q) (torsorSectionSec Q))
  left_inv := Quot.ind fun x => by
    let P := contTorsor x.adm x.c
    change cechH1Class (torsorSectionCover P) (isOpenCover_torsorSectionCover P)
      (toOneCocycle (transition P (torsorSectionSec P))) = cechH1Class x.cov x.adm x.c
    have hid : (equivariantHom P.torsor.action P.torsor.action).obj (op (⊤ : Opens X)) :=
      ⟨𝟙 _, id_mem_equivariantHom P.torsor.action (op (⊤ : Opens X))⟩
    have heq := cechH1Class_transition_eq_of_equivariantHom hid
      (isOpenCover_torsorSectionCover P) (torsorSectionSec P)
      x.adm (cocycleSection (ofOneCocycle x.c))
    rwa [toOneCocycle_transition_cocycleSection x.adm x.c] at heq
  right_inv := fun q => Quotient.inductionOn q fun P => by
    symm
    apply Quotient.sound
    exact sheafTorsorIsoRel_descent P (isOpenCover_torsorSectionCover P) (torsorSectionSec P)

end SheafTorsorClassification

/-! ## §3. The paracompact Čech first Chern class, choice-free

On a paracompact Hausdorff space every `U(1)` 1-cocycle has a real lift on an open refinement,
and every such lift computes the same class in `Ȟ²(X; C(-, ℤ))` (`exists_unique_cechChern`). The
Chern class is stated here as that functional relation, `IsChernOf x c` on cocycles and
`IsChernClass z c` on `Ȟ¹`, with existence and uniqueness, multiplicativity and exactness. No
value is extracted from the `∃!`: a Lean function `Ȟ¹ → Ȟ²` would need `Classical.choose` on it,
and nothing downstream needs one. Every proof below obtains a lift from an existence statement
and computes with it. -/

section ParacompactChernHom

variable (X : Type) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]

/-- **`c` is the Čech first Chern class of the `U(1)` cocycle `x`**: every real lift of `x` on an
open refinement computes `c`. -/
def IsChernOf (x : CoverOneCocycle (contPresheaf X _root_.Circle) (IsOpenCover X))
    (c : CechH2 (contPresheaf X (Multiplicative ℤ)) (IsOpenCover X)) : Prop :=
  ∀ (𝒱 : Cover.{0} (⊤ : Opens X)) (h𝒱 : IsOpenCover X 𝒱) (ρ : 𝒱.Refines x.cov)
    (ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) 𝒱.obj)
    (hξ : IsRealLift (pullOneCocycle x.cov.obj ρ.r ρ.f x.c) ξ),
    c = cechChern 𝒱 h𝒱 _ ξ hξ


end ParacompactChernHom
end CentralExtension.Cech
