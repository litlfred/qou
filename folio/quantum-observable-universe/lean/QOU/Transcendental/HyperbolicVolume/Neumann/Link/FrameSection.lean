import QOU.Transcendental.HyperbolicVolume.Neumann.FrameLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.ExistsChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection

/-!
# A special singular frame field is a section that turns around its link

Archimedean step: T1 FrameField.exists_turnSection
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **The section of a frame field.** -/
theorem FrameField.exists_turnSection {Γ : Subgroup SL2C} (S : FrameField Γ) :
    ∃ R : TurnSection Γ, R.s = S.s ∧ R.link = S.link ∧ R.torsion = ∑ j, (S.curve j).torsion := by
  have h2 : ((2 : ℕ∞) : WithTop ℕ∞) ≤ ((⊤ : ℕ∞) : WithTop ℕ∞) := WithTop.coe_le_coe.2 le_top
  have hF : ∀ j a b, ContDiff ℝ 2 fun x => (S.curve j).frame x a b := fun j a b => ((S.curve j).smooth a b).of_le h2
  refine ⟨{ r := S.r
            E := fun j => (S.curve j).frame
            smooth := hF
            deck := fun j => (S.curve j).deck
            deck_mem := fun j => (S.curve j).deck_mem
            closed := fun j => (S.curve j).closed
            embedded := fun j k x y γ hγ e => ?_
            s := S.s
            link := S.link
            mem_link := S.mem_link
            base := S.base
            lift := fun p hp => (S.exists_isLift hp).imp fun β hβ => hβ.1
            equivariant := S.equivariant
            chart := fun j x => ?_ }, rfl, rfl, rfl⟩
  · obtain ⟨h1, m, h3, -⟩ := S.embedded j k x y γ hγ e
    exact ⟨h1, m, h3⟩
  · obtain ⟨U, β, w, u1, u2, u3, u4, u5, u6, u7, u8, u9⟩ := S.singular j x
    obtain ⟨t1, t2⟩ := (S.curve j).tangent x
    exact exists_turnChart (hF j) (fun y => (S.mem_link _).2 ⟨j, y, 1, Γ.one_mem, (one_smul _ _).symm⟩) t1 t2 u1 u2 (fun a b => (u3 a b).of_le h2)
      (u4.of_le h2) u5 u6 u7 u8 u9

end QOU.HyperbolicVolume.Neumann
