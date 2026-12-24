import QOU.Transcendental.MathlibExt.CechChernGoodCoverLift.ExistsIsRealLiftOfNullHomotopicOverlaps
import QOU.Transcendental.MathlibExt.CechChernClassH2
import QOU.Transcendental.MathlibExt.CechChernClassH2.CechChernEqOneIff
import MathlibExt.CechH2ColimitAndBundleClassification
import QOU.Transcendental.MathlibExt.CechLocalLog
import QOU.Core.CutLimit
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.Basic

/-!
# `CechChernGoodCoverLift`, step 5 of 12: `exists_isRealLift_of_goodOverlapCover`

Split from `QOU.Transcendental.MathlibExt.CechChernGoodCoverLift` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 exists_isRealLift_of_goodOverlapCover
-/

set_option autoImplicit false


namespace CechChernGoodCoverLift

open CategoryTheory Opposite TopologicalSpace Complex Filter Topology
open _root_.CentralExtension
open CentralExtension.Cech
open CentralExtension.CechGerbe
open _root_.MathlibExt.CechH2ColimitAndBundleClassification
section GoodCoverRealLift
variable {X : Type} [TopologicalSpace X] {I : Type}

/-- **Good-Cover Existence of `IsRealLift` (`exists_isRealLift_of_goodOverlapCover`, Bean `qou-bvxd` 4a):**
On any cover `U` whose nonempty pairwise overlaps `U i ⊓ U j` are contractible, every `U(1)`
1-cocycle `γ` constructively admits `IsRealLift γ ξ` on `U`, discharging the lift hypothesis of
`CechChernClass.chernClass`. -/
theorem exists_isRealLift_of_goodOverlapCover {U : I → Opens X}
    (hU : IsGoodOverlapCover U)
    (γ : PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U) :
    ∃ ξ : PresheafOfGroups.OneCochain (contPresheaf X (Multiplicative ℝ)) U, IsRealLift γ ξ :=
  exists_isRealLift_of_nullHomotopicOverlaps hU.hasNullHomotopicOverlaps γ

end GoodCoverRealLift


/-! ## §2. Principal $U(1)$-Transition Cocycles (`CechH1 U Circle`) ↔ `CechChernClass` & `CechH2 U ℤ` -/


section PrincipalCircleChernBridge


variable {X : Type} [TopologicalSpace X] {I : Type}


/-- Exact bijection between principal $U(1)$-bundle `TransitionCocycle U Circle` and
`PresheafOfGroups.OneCocycle (contPresheaf X Circle) U`. -/
noncomputable def circleTransitionEquivOneCocycle (U : I → Opens X) :
    TransitionCocycle U _root_.Circle ≃
      PresheafOfGroups.OneCocycle (contPresheaf X _root_.Circle) U :=
  transitionCocycleEquivOneCocycle U _root_.Circle

/-- Inverse transport from `CechTwoCocycle U ℤ` to `TwoCocycle U (contPresheaf X (Multiplicative ℤ))`. -/
noncomputable def cechTwoCocycleIntToTwoCocycle {U : I → Opens X} (c : CechTwoCocycle U ℤ) :
    TwoCocycle U (contPresheaf X (Multiplicative ℤ)) where
  ev i j k _ a b d :=
    (Additive.toMul ((contMultIntEquivLocConst (U i ⊓ U j ⊓ U k)).symm (c.1 i j k))).comp
      ⟨Set.inclusion (le_inf (le_inf a.le b.le) d.le), continuous_inclusion _⟩
  ev_precomp _ _ _ _ _ _ _ _ _ := ContinuousMap.ext fun _ => rfl
  cocycle i j k l _ a b c₀ d := by
    apply ContinuousMap.ext
    intro x
    have h := (mem_cechTwoCocycle_iff c.1).mp c.2 i j k l x.1 (a.le x.2) (b.le x.2) (c₀.le x.2)
      (d.le x.2)
    exact Multiplicative.toAdd.injective h

/-- **Exact Bijection `H2 U (contPresheaf X (Multiplicative ℤ)) ≃ CechH2 U ℤ`:**
Identifies `CechGerbe.H2` of `C(-, ℤ)` with the additive Čech group `CechH2 U ℤ`. -/
noncomputable def cechGerbeH2IntEquivCechH2 (U : I → Opens X) :
    H2 U (contPresheaf X (Multiplicative ℤ)) ≃ CechH2 U ℤ where
  toFun := Quot.lift
    (fun c => cechH2Mk U ℤ (twoCocycleToCechTwoCocycleInt c))
    (by
      rintro c₁ c₂ ⟨α, hα⟩
      symm
      rw [← sub_eq_zero, ← map_sub, cechH2Mk_eq_zero_iff]
      refine ⟨fun i j =>
        contMultIntEquivLocConst (U i ⊓ U j) (Additive.ofMul (oneCochainIntOverlapFn α i j)), ?_⟩
      funext i j k; ext ⟨x, ⟨hi, hj⟩, hk⟩
      let T : Opens X := U i ⊓ U j ⊓ U k
      let pt : T := ⟨x, ⟨hi, hj⟩, hk⟩
      let a : T ⟶ U i := homOfLE ((inf_le_left : T ≤ U i ⊓ U j).trans inf_le_left)
      let b : T ⟶ U j := homOfLE ((inf_le_left : T ≤ U i ⊓ U j).trans inf_le_right)
      let d : T ⟶ U k := homOfLE (inf_le_right : T ≤ U k)
      have h := congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) =>
        Multiplicative.toAdd (sec F pt)) (hα i j k a b d)
      change Multiplicative.toAdd (sec (c₂.ev i j k a b d) pt) =
        Multiplicative.toAdd
          (sec (c₁.ev i j k a b d) pt *
            (sec (α.ev i j a b) pt * sec (α.ev j k b d) pt * (sec (α.ev i k a d) pt)⁻¹)) at h
      rw [toAdd_mul, toAdd_mul, toAdd_mul, toAdd_inv,
        sec_twoCochainInt_ev_eq c₂.toTwoCochain i j k a b d pt,
        sec_twoCochainInt_ev_eq c₁.toTwoCochain i j k a b d pt,
        sec_oneCochainInt_ev_eq α i j a b pt,
        sec_oneCochainInt_ev_eq α j k b d pt,
        sec_oneCochainInt_ev_eq α i k a d pt] at h
      simp only [cechD1_apply]
      change Multiplicative.toAdd (oneCochainIntOverlapFn α i j ⟨x, hi, hj⟩) +
          Multiplicative.toAdd (oneCochainIntOverlapFn α j k ⟨x, hj, hk⟩) -
          Multiplicative.toAdd (oneCochainIntOverlapFn α i k ⟨x, hi, hk⟩) =
        Multiplicative.toAdd (twoCochainIntOverlapFn c₂.toTwoCochain i j k ⟨x, ⟨hi, hj⟩, hk⟩) -
          Multiplicative.toAdd (twoCochainIntOverlapFn c₁.toTwoCochain i j k ⟨x, ⟨hi, hj⟩, hk⟩)
      linarith)
  invFun := Quotient.lift
    (fun c => (cechTwoCocycleIntToTwoCocycle c).class)
    (by
      intro c₁ c₂ hrel
      have hmem : -c₁ + c₂ ∈ CechTwoCoboundary U ℤ :=
        QuotientAddGroup.leftRel_apply.mp hrel
      obtain ⟨α, hα⟩ := hmem
      apply Quot.sound
      refine ⟨{ ev := fun i j _ a b =>
                  (Additive.toMul ((contMultIntEquivLocConst (U i ⊓ U j)).symm (α i j))).comp
                    ⟨Set.inclusion (le_inf a.le b.le), continuous_inclusion _⟩
                ev_precomp := fun _ _ _ _ _ _ _ => ContinuousMap.ext fun _ => rfl },
        fun i j k _ a b d => ContinuousMap.ext fun x => ?_⟩
      have hpt := congrArg
        (fun f : CechTwoCochain U ℤ => f i j k ⟨x.1, ⟨a.le x.2, b.le x.2⟩, d.le x.2⟩)
        (congrArg Subtype.val hα)
      simp only [cechD1ToCocycle, AddMonoidHom.coe_mk, ZeroHom.coe_mk, cechD1_apply,
        AddSubgroup.coe_add, AddSubgroup.coe_neg, Pi.add_apply, Pi.neg_apply,
        LocConstMap.add_apply, LocConstMap.neg_apply] at hpt
      apply Multiplicative.toAdd.injective
      change c₂.1 i j k ⟨x.1, ⟨a.le x.2, b.le x.2⟩, d.le x.2⟩ =
        c₁.1 i j k ⟨x.1, ⟨a.le x.2, b.le x.2⟩, d.le x.2⟩ +
          (α i j ⟨x.1, a.le x.2, b.le x.2⟩ + α j k ⟨x.1, b.le x.2, d.le x.2⟩ -
            α i k ⟨x.1, a.le x.2, d.le x.2⟩)
      linarith)
  left_inv := Quot.ind fun c => by
    change (cechTwoCocycleIntToTwoCocycle (twoCocycleToCechTwoCocycleInt c)).class = c.class
    apply congrArg TwoCocycle.class
    apply twoCocycle_ext
    ext i j k T a b d
    apply ContinuousMap.ext
    intro x
    have hT : T ≤ U i ⊓ U j ⊓ U k := le_inf (le_inf a.le b.le) d.le
    have e := c.ev_precomp i j k (homOfLE hT)
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_left))
      (homOfLE ((inf_le_left : U i ⊓ U j ⊓ U k ≤ U i ⊓ U j).trans inf_le_right))
      (homOfLE (inf_le_right : U i ⊓ U j ⊓ U k ≤ U k))
    exact congrArg (fun F : (contPresheaf X (Multiplicative ℤ)).obj (op T) => sec F x) e
  right_inv q := Quotient.inductionOn q fun c => by
    apply congrArg (cechH2Mk U ℤ)
    ext i j k x
    rfl

end PrincipalCircleChernBridge

end CechChernGoodCoverLift
