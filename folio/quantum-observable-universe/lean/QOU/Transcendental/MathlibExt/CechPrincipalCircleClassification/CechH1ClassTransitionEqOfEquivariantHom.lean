import QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification.ToOneCocycleTransitionCocycleSection
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep
import QOU.Transcendental.MathlibExt.CechChernRefinementIndep.ExistsUniqueCechChern
import QOU.Transcendental.MathlibExt.ContSheafTorsor
import QOU.Core.Cech.ColimitH1
import QOU.Core.Cech.OpenCocycleAlgebra
import QOU.Core.Cech.OpenColimitAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechPrincipalCircleClassification`, step 3 of 9: `cechH1Class_transition_eq_of_equivariantHom`

Split from `QOU.Transcendental.MathlibExt.CechPrincipalCircleClassification` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cechH1Class_transition_eq_of_equivariantHom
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


/-- Given an `A`-equivariant morphism `φ : P|_{⊤} ⟶ Q|_{⊤}` and trivializing sections `(𝒰₁, s₁)` of
`P` and `(𝒰₂, s₂)` of `Q`, their transition cocycles represent the exact same class in `CechH1`. -/
theorem cechH1Class_transition_eq_of_equivariantHom
    {P Q : ContMulSheafTorsor X G}
    (φ : (equivariantHom P.torsor.action Q.torsor.action).obj (op (⊤ : Opens X)))
    {𝒰₁ : Cover.{0} (⊤ : Opens X)} (h₁ : IsOpenCover X 𝒰₁)
    (s₁ : ∀ i : 𝒰₁.ι, P.carrier.obj (op (𝒰₁.obj i)))
    {𝒰₂ : Cover.{0} (⊤ : Opens X)} (h₂ : IsOpenCover X 𝒰₂)
    (s₂ : ∀ j : 𝒰₂.ι, Q.carrier.obj (op (𝒰₂.obj j))) :
    cechH1Class (Cov := IsOpenCover X) 𝒰₁ h₁ (toOneCocycle (transition P s₁)) =
      cechH1Class 𝒰₂ h₂ (toOneCocycle (transition Q s₂)) := by
  rw [cechH1Class_eq_iff]
  let 𝒲 := Cover.inter 𝒰₁ 𝒰₂
  have h𝒲 : IsOpenCover X 𝒲 := isOpenCover_inter h₁ h₂
  let σ₁ := Cover.interLeft 𝒰₁ 𝒰₂
  let σ₂ := Cover.interRight 𝒰₁ 𝒰₂
  let φV : ∀ V : Opens X, P.carrier.obj (op V) → Q.carrier.obj (op V) := fun V =>
    φ.1.app (op (Over.mk (homOfLE le_top : V ⟶ ⊤)))
  have hφ_nat : ∀ {V' V : Opens X} (k : V' ⟶ V) (p : P.carrier.obj (op V)),
      φV V' (P.carrier.map k.op p) = Q.carrier.map k.op (φV V p) := by
    intro V' V k p
    exact CategoryTheory.types_congr_hom (φ.1.naturality (Over.homMk k (Subsingleton.elim _ _) :
      Over.mk (homOfLE le_top : V' ⟶ ⊤) ⟶ Over.mk (homOfLE le_top : V ⟶ ⊤)).op) p
  have hφ_smul : ∀ (V : Opens X) (a : (contPresheaf X G ⋙ forget GrpCat).obj (op V))
      (p : P.carrier.obj (op V)),
      φV V (P.torsor.action.smul (op V) a p) = Q.torsor.action.smul (op V) a (φV V p) :=
    fun V a p => φ.2 (op (Over.mk (homOfLE le_top : V ⟶ ⊤))) a p
  -- Flip symmetry: show `OneCocycleRel (pull σ₂ (transition Q s₂)) (pull σ₁ (transition P s₁))`,
  -- then apply `oneCocycleRel_symm`!
  refine ⟨𝒲, h𝒲, σ₁, σ₂, oneCocycleRel_symm ?_⟩
  let g : ∀ p : 𝒲.ι, (contPresheaf X G).obj (op (𝒲.obj p)) := fun p =>
    torsorQuot Q (Q.carrier.map (σ₂.f p).op (s₂ p.2))
      (φV (𝒲.obj p) (P.carrier.map (σ₁.f p).op (s₁ p.1)))
  refine ⟨g, fun p q T a b => ?_⟩
  -- Need: `(transition P s₁).ev p.1 q.1 (a ≫ σ₁.f p) (b ≫ σ₁.f q) =
  --        a^* (g p) * (transition Q s₂).ev p.2 q.2 (a ≫ σ₂.f p) (b ≫ σ₂.f q) * (b^* (g q))⁻¹`
  -- Wait: check action! Let `u = φV T (P.map (a ≫ σ₁.f p) (s₁ p.1))` and `v = φV T (P.map (b ≫ σ₁.f q) (s₁ q.1))`.
  -- By `transition_spec P s₁` + `hφ_smul`, `Q.smul (trans_P) v = u`!
  -- Also `v = a_Q? No: v = Q.map b (φV (𝒲 q) (P.map (σ₁.f q) (s₁ q.1))) = Q.smul (b^* (g q)) (Q.map (b ≫ σ₂.f q) (s₂ q.2))`!
  -- And `u = Q.smul (a^* (g p)) (Q.map (a ≫ σ₂.f p) (s₂ p.2)) = Q.smul (a^* (g p) * trans_Q) (Q.map (b ≫ σ₂.f q) (s₂ q.2))`!
  -- Comparing actions on `Q.map (b ≫ σ₂.f q) (s₂ q.2)`:
  -- `trans_P * b^* (g q) = a^* (g p) * trans_Q`, so `trans_P = a^* (g p) * trans_Q * (b^* (g q))⁻¹`!
  let baseQ : Q.carrier.obj (op T) := Q.carrier.map (b ≫ σ₂.f q).op (s₂ q.2)
  have hact_eq :
      Q.torsor.action.smul (op T)
        ((pullOneCocycle 𝒰₁.obj σ₁.r σ₁.f (toOneCocycle (transition P s₁))).ev p q a b *
          (contPresheaf X G).map b.op (g q))
        baseQ =
      Q.torsor.action.smul (op T)
        ((contPresheaf X G).map a.op (g p) *
          (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b)
        baseQ := by
    rw [Q.isMulAction.mul_smul, Q.isMulAction.mul_smul]
    -- Simplify `b^* (g q) • baseQ`:
    have hgq : Q.torsor.action.smul (op T) ((contPresheaf X G).map b.op (g q)) baseQ =
        φV T (P.carrier.map (b ≫ σ₁.f q).op (s₁ q.1)) := by
      dsimp only [baseQ]
      rw [op_comp, Functor.map_comp_apply]
      erw [← Q.torsor.action.map_smul b.op (g q) (Q.carrier.map (σ₂.f q).op (s₂ q.2))]
      rw [torsorQuot_spec Q, ← hφ_nat b, ← Functor.map_comp_apply, ← op_comp]
    -- Simplify `trans_Q • baseQ`:
    have htrQ : Q.torsor.action.smul (op T)
        ((pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b) baseQ =
        Q.carrier.map (a ≫ σ₂.f p).op (s₂ p.2) :=
      transition_spec Q s₂ p.2 q.2 (a ≫ σ₂.f p) (b ≫ σ₂.f q)
    rw [hgq, htrQ, ← hφ_smul T]
    erw [transition_spec P s₁ p.1 q.1 (a ≫ σ₁.f p) (b ≫ σ₁.f q)]
    simp only [op_comp, Functor.map_comp_apply]
    erw [← Q.torsor.action.map_smul a.op (g p) (Q.carrier.map (σ₂.f p).op (s₂ p.2))]
    rw [torsorQuot_spec Q, ← hφ_nat a]
    rfl
  have heq_mul :
      (pullOneCocycle 𝒰₁.obj σ₁.r σ₁.f (toOneCocycle (transition P s₁))).ev p q a b *
        (contPresheaf X G).map b.op (g q) =
      (contPresheaf X G).map a.op (g p) *
        (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b := by
    let rhs := (contPresheaf X G).map a.op (g p) *
      (pullOneCocycle 𝒰₂.obj σ₂.r σ₂.f (toOneCocycle (transition Q s₂))).ev p q a b
    have h1 := torsorQuot_eq Q hact_eq
    have h2 : torsorQuot Q baseQ (Q.torsor.action.smul (op T) rhs baseQ) = rhs :=
      torsorQuot_eq Q rfl
    exact h1.symm.trans h2
  exact eq_mul_inv_of_mul_eq heq_mul

/-- **The cover of `X` by all local sections of `P`**: one member `V` for each pair `(V, s)` with `s`
a section of `P` over `V`. It is canonical: no section and no neighbourhood is chosen. -/
def torsorSectionCover (P : ContMulSheafTorsor X G) : Cover.{0} (⊤ : Opens X) where
  ι := Σ V : Opens X, P.carrier.obj (op V)
  obj i := i.1
  arr _ := homOfLE le_top


end SheafTorsorClassification
end CentralExtension.Cech
