import MathlibExt.BlockHomology
import MathlibExt.HigherKGroup
import MathlibExt.HomologyEquivalence
import MathlibExt.RationalHurewicz
import QOU.Transcendental.MathlibExt.PlusFundamentalGroup

/-!
# RationalPlus: `isConnectedAt_singVertex`

* `isConnectedAt_singVertex`
* `subsingleton_kanPi_zero`
-/

open CategoryTheory Opposite Simplicial TensorProduct SSet groupHomology

universe u

namespace TopCat

variable {X : TopCat.{u}}

theorem isConnectedAt_singVertex [PathConnectedSpace X] (x : X) : IsConnectedAt (singVertex x) :=
  fun v => by
    let t₀ : simplex.{u} 0 := push (SimplexCategory.const ⦋1⦌ ⦋0⦌ 0) (segPoint 0)
    have hv : singVertex (ofSing v t₀) = v := sing_ext fun t => congrArg (ofSing v) (Subsingleton.elim _ _)
    obtain ⟨γ⟩ := PathConnectedSpace.joined (ofSing v t₀) x
    refine ⟨mkSing (γ.toContinuousMap.comp (coordI 0)), ?_, ?_⟩
    · refine Eq.trans (sing_ext fun t => ?_) hv
      have h : coordI 0 (push (SimplexCategory.δ 0) t) = 0 :=
        Subtype.ext (congrArg NNReal.toReal (push_δ_self (0 : Fin 2) t))
      exact (congrArg γ h).trans γ.source
    · refine sing_ext fun t => ?_
      have h : coordI 0 (push (SimplexCategory.δ 1) t) = 1 := by
        have e := coord_one_dim (push (SimplexCategory.δ 1) t)
        have h1 : ((push (SimplexCategory.δ 1) t).down.1 1 : ℝ) = 0 :=
          congrArg NNReal.toReal (push_δ_self (1 : Fin 2) t)
        rw [h1, add_zero] at e
        exact Subtype.ext e
      exact (congrArg γ h).trans γ.target

theorem subsingleton_kanPi_zero [SimplyConnectedSpace X] (x : X) :
    Subsingleton (KanPi (singVertex x) 0) := by
  have : Subsingleton (FundamentalGroup X x) :=
    ⟨fun a b => Iso.ext (Subsingleton.elim (α := Path.Homotopic.Quotient x x) a.hom b.hom)⟩
  have : Subsingleton (HomotopyGroup.Pi 1 X x) :=
    (HomotopyGroup.pi1EquivFundamentalGroup (X := X) (x := x)).subsingleton
  exact (piIso 0 X x).symm.toEquiv.subsingleton

end TopCat
