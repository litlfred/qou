import MathlibExt.HigherKGroup
import QOU.Transcendental.MathlibExt.CoveringDeck
import QOU.Transcendental.MathlibExt.PlusCovering
import QOU.Transcendental.MathlibExt.SingularPi

/-!
# The fundamental group of the plus construction, and `K₁`

The fundamental group of `BP⁺` is `P ⧸ N`, for the largest perfect subgroup `N` of `P`
(`plusSpace.piOneEquiv`). For a ring `R` this gives `π₁(BGL(R)⁺) = GL(R) ⧸ E(R)`
(`KTheory.kOneEquiv`): Quillen's `K₁(R)` is the group `K₁(R)` of Bass.
-/

open CategoryTheory SSet Topology

universe u

namespace TopCat.coneCover

variable {A P Q : Type u} [Group A] [Group P] [Group Q] {π : P →* Q}
  (a : A →* P) (h : ∀ x, π (a x) = 1)

/-- The action of `Q` on the covering. -/
@[reducible] noncomputable def deckAction : MulAction Q (coneCover a h) where
  smul s := act (deck a h s)
  one_smul x := by
    change act (deck a h 1) x = x
    rw [map_one]; rfl
  mul_smul s t x := by
    change act (deck a h (s * t)) x = _
    rw [map_mul]; rfl

/-- The base point of the covering. -/
noncomputable def basePt : coneCover a h :=
  (toTop.map (nerveCover.ofKer π) ≫ incl a h) (classifyingSpace.pt π.ker)

theorem proj_basePt : proj a h (basePt a h) = mappingCone.incl (classifyingSpace.map a)
    (classifyingSpace.pt P) := by
  have e₁ : incl a h ≫ proj a h =
      toTop.map (nerveCover.proj π) ≫ mappingCone.incl (classifyingSpace.map a) :=
    doubleCylinder.incl_map ..
  have e₂ : toTop.map (nerveCover.ofKer π) ≫ toTop.map (nerveCover.proj π) =
      classifyingSpace.map π.ker.subtype := (toTop.map_comp _ _).symm
  have e₃ : (toTop.map (nerveCover.ofKer π) ≫ incl a h) ≫ proj a h =
      classifyingSpace.map π.ker.subtype ≫ mappingCone.incl (classifyingSpace.map a) := by
    rw [Category.assoc, e₁, reassoc_of% e₂]
  exact (ConcreteCategory.congr_hom e₃ (classifyingSpace.pt π.ker)).trans
    (congrArg (mappingCone.incl (classifyingSpace.map a)) (classifyingSpace.map_pt _))

/-- **The fundamental group of the mapping cone**, if the covering is simply connected. -/
noncomputable def piOneEquiv [SimplyConnectedSpace (coneCover a h)] :
    Q ≃* KanPi (singVertex (proj a h (basePt a h))) 0 :=
  letI := deckAction a h
  haveI : ContinuousConstSMul Q (coneCover a h) :=
    ⟨fun s => (show coneCover a h ⟶ coneCover a h from deck a h s).hom.continuous⟩
  deckEquiv (p := proj a h) (proj_eq_iff a h) (basePt a h) (isCoveringMap_proj a h) fun s x hs => by
    obtain ⟨U, -, hx, H⟩ := exists_isOpen a h x
    by_contra hne
    exact H s hne x hx ((congrArg (· ∈ U) hs).mpr hx)

end TopCat.coneCover

namespace plusSpace

open TopCat

/-- **The fundamental group of `BP⁺`** is the quotient of `P` by its largest perfect subgroup. -/
noncomputable def piOneEquiv (P : Type u) [Group P] :
    HomotopyGroup.Pi 1 (plusSpace P) (pt P) ≃* P ⧸ (AcyclicCover.proj P).range :=
  (piIso 0 (plusSpace P) (pt P)).trans <|
    (kanIso (Iso.refl (plusSpace P)) (coneCover.proj_basePt _ (AcyclicCover.mk_proj P)) 0).symm.trans
      (coneCover.piOneEquiv (AcyclicCover.proj P) (AcyclicCover.mk_proj P)).symm

end plusSpace

namespace KTheory

/-- **Quillen's `K₁(R) = π₁(BGL(R)⁺)` is `GL(R) ⧸ E(R)`**, for every ring `R`. -/
noncomputable def kOneEquiv (R : Type u) [Ring R] : KGroupSucc R 0 ≃* KOne R :=
  (plusSpace.piOneEquiv (stableGL R)).trans
    (QuotientGroup.quotientMulEquivOfEq (range_proj_stableGL R))

end KTheory
