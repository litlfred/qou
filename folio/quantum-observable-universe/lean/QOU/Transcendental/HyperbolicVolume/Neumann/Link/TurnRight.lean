import QOU.Core.SlTwoEntries
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection
import QOU.BraidsAndKnots.NeumannFrames.Stabilizer

/-!
# Turning a section away from its curves

Archimedean step: T1 TurnSection.exists_turnRight
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.SlTwoEntries
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

/-- **A section can be turned** by an invariant smooth unitary function that is `1` near the curves. -/
theorem TurnSection.exists_turnRight {Γ : Subgroup SL2C} (S : TurnSection Γ) {R : (Fin 3 → ℝ) → SL2C}
    (hR : ∀ p ∈ upperHalfSpace \ S.link, ∀ i j, ContDiffAt ℝ 2 (fun q => R q i j) p) (hu : ∀ p ∈ upperHalfSpace, R p • origin = origin)
    (hRΓ : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, R (γ • p) = R p) (h1 : ∀ p ∈ S.link, ∀ᶠ q in 𝓝 p, R q = 1) :
    ∃ S₁ : TurnSection Γ, S₁.link = S.link ∧ ∀ p, S₁.s p = S.s p * R p := by
  refine ⟨{ S with
            s := fun p => S.s p * R p
            base := fun p hp => by rw [mul_smul, hu p hp, S.base p hp]
            lift := fun p hp => ?_
            equivariant := fun γ hγ p hp => ?_
            chart := fun j x => ?_ }, rfl, fun p => rfl⟩
  · obtain ⟨β, hβ⟩ := S.lift p hp
    refine ⟨fun q => β q * R q, fun i j => ?_, hβ.same.mono fun q hq => hq.imp (fun e => by rw [e]) fun e => by rw [e, neg_mul]⟩
    simp only [mul_entry]
    exact ((hβ.contDiffAt i 0).mul (hR p hp 0 j)).add ((hβ.contDiffAt i 1).mul (hR p hp 1 j))
  · rw [hRΓ γ hγ p hp.1, ← mul_assoc]
    exact (S.equivariant γ hγ p hp).imp (fun e => by rw [e]) fun e => by rw [e, neg_mul]
  · obtain ⟨C⟩ := S.chart j x
    have hC : C.Ψ ![x, 0, 0] ∈ S.link := (C.axis _ C.mem).2 (by simp [axisSq])
    obtain ⟨O, hO1, hO, hO2⟩ := mem_nhds_iff.1 (h1 _ hC)
    obtain ⟨C', hC'⟩ := C.restr hO hO2 fun p _ => Iff.rfl
    exact ⟨{ C' with
             turn := fun y hy h0 => by
               obtain ⟨u, e1, e2⟩ := C'.turn y hy h0
               refine ⟨u, e1, ?_⟩
               rw [show R (C'.Ψ y) = 1 from hO1 (hC' y hy), mul_one]
               exact e2 }⟩

end QOU.HyperbolicVolume.Neumann
