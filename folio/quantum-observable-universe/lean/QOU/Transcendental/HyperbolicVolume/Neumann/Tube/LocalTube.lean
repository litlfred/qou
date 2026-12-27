import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.CurveFrame
import QOU.BraidsAndKnots.NeumannFrames.AxisSqEqZero

/-!
# A smooth frame near a point of a singular curve

Archimedean step: T1 TurnSection.exists_localTube
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set Filter Topology
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **Near a point of a singular curve there is a smooth frame** that is the frame of the curve on the curve, and from which the section
differs by a rotation. -/
theorem TurnSection.exists_localTube (S : TurnSection Γ) (j : Fin S.r) (x : ℝ) :
    ∃ (U : Set (Fin 3 → ℝ)) (b : (Fin 3 → ℝ) → SL2C), IsOpen U ∧ S.E j x • origin ∈ U ∧ U ⊆ upperHalfSpace ∧
      (∀ a c, ∀ q ∈ U, ContDiffAt ℝ 2 (fun q => b q a c) q) ∧ (∀ q ∈ U, q ∈ S.link → S.IsCurveFrame q (b q)) ∧
      ∀ q ∈ U, q ∉ S.link → ∃ u : Circle, SameFrame (S.s q) (b q * rotation u) := by
  obtain ⟨C⟩ := S.chart j x
  have hpt : ∀ y ∈ C.Ψ.source, axisSq y = 0 → ∃ t : ℝ, y = ![t, 0, 0] := fun y _ h => by
    have h1 : y 1 = 0 ∧ y 2 = 0 := by
      simp only [axisSq] at h
      constructor <;> nlinarith [sq_nonneg (y 1), sq_nonneg (y 2)]
    exact ⟨y 0, by funext i; fin_cases i <;> simp [h1]⟩
  have hcur : ∀ t : ℝ, ![t, 0, 0] ∈ C.Ψ.source → C.Ψ ![t, 0, 0] = S.E j t • origin := fun t ht => by
    rw [← C.base _ ht]
    rcases C.curve t ht with e | e
    · rw [e]
    · rw [e, neg_smul_origin]
  refine ⟨C.Ψ.target, fun q => C.b (C.Ψ.symm q), C.Ψ.open_target, by rw [← hcur x C.mem]; exact C.Ψ.map_source C.mem, C.target,
    fun a c q hq => ?_, fun q hq hl => ?_, fun q hq hl => ?_⟩
  · have h1 := C.Ψ.map_target hq
    have h2 := (C.smooth _ h1).contDiffAt (C.Ψ.open_source.mem_nhds h1)
    have h3 : ContDiffAt ℝ 2 C.Ψ.symm q := C.Ψ.contDiffAt_symm
      (f₀' := (fderiv ℝ C.Ψ (C.Ψ.symm q)).toContinuousLinearEquivOfDetNeZero (C.det_pos _ h1).ne') hq
      (by simpa using (h2.differentiableAt (by norm_num)).hasFDerivAt) h2
    exact ContDiffAt.comp (g := fun y => C.b y a c) q ((C.b_smooth a c _ h1).contDiffAt (C.Ψ.open_source.mem_nhds h1)) h3
  · have h1 := C.Ψ.map_target hq
    have h2 : axisSq (C.Ψ.symm q) = 0 := (C.axis _ h1).1 (by rwa [C.Ψ.right_inv hq])
    obtain ⟨t, ht⟩ := hpt _ h1 h2
    rw [ht] at h1
    refine ⟨j, t, 1, one_mem _, ?_, ?_⟩
    · rw [one_smul, ← hcur t h1, ← ht, C.Ψ.right_inv hq]
    · rw [one_mul]
      show SameFrame (C.b (C.Ψ.symm q)) _
      rw [ht]
      exact C.curve t h1
  · have h1 := C.Ψ.map_target hq
    have h2 : axisSq (C.Ψ.symm q) ≠ 0 := fun h => hl (by rw [← C.Ψ.right_inv hq]; exact (C.axis _ h1).2 h)
    obtain ⟨u, -, hu⟩ := C.turn _ h1 h2
    rw [C.Ψ.right_inv hq] at hu
    exact ⟨u, hu⟩

end QOU.HyperbolicVolume.Neumann
