import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspData
import QOU.BraidsAndKnots.NeumannFrames.FrameFieldTranslate
import QOU.BraidsAndKnots.NeumannFrames.UnitaryOrigin
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.ContDiffLin
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspDirection
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspModel

/-!
# The frame field in a cusp

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 CuspData.exists_cusp_field
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoEntries
open QOU.Core.QuaternionPoincare

attribute [local instance] mobiusAction

/-- The lift of the curve in the cusp `i`, in the coordinates of the cusp. It is empty if the sign is trivial. -/
def CuspData.axis {Γ : Subgroup SL2C} (C : CuspData Γ) (i : Fin C.n) : Set (Fin 3 → ℝ) := {p | 0 < C.Y i ∧ p ∈ cuspAxis (C.T i) (C.Y i)}

/-- A singular chart of a frame field at the curve in a cusp, in the coordinates of the cusp. -/
def CuspData.IsCuspChart {Γ : Subgroup SL2C} (C : CuspData Γ) (i : Fin C.n) (F : (Fin 3 → ℝ) → SL2C) (w : (Fin 3 → ℝ) → ℂ) : Prop :=
  ContDiffOn ℝ (⊤ : ℕ∞) w upperHalfSpace ∧ (∀ p ∈ upperHalfSpace, w p = 0 ↔ p ∈ C.axis i) ∧
    (∀ (h5 : 0 < 5 * C.T i) (x : ℝ), 0 < (star (deriv (fun t => w ((linearFrame x 0 (5 * C.T i) h5 * flat * boost₂ t) • origin)) 0) *
      deriv (fun t => w ((linearFrame x 0 (5 * C.T i) h5 * flat * boost₃ t) • origin)) 0).im) ∧
    ∀ p ∈ upperHalfSpace \ C.axis i, p 2 < 15 * C.T i → ∃ u : Circle, (u : ℂ) ^ 2 * ‖w p‖ = w p ∧ F p = C.g i * lin p * flat * rotation u

/-- **The frame field in a cusp**, as a function of the coordinates of the cusp. -/
theorem CuspData.exists_cusp_field {Γ : Subgroup SL2C} (C : CuspData Γ) (i : Fin C.n) : ∃ F : (Fin 3 → ℝ) → SL2C,
    (∀ p ∈ upperHalfSpace, F p • origin = C.g i • p) ∧ SmoothOn F {p | 0 < p 2 ∧ p 2 < 5 * C.T i} ∧
    (∀ γ ∈ Γ, ∀ σ, SameFrame (γ * C.g i) (C.g i * transl σ) → ∀ p : Fin 3 → ℝ, 0 < p 2 → p 2 < 5 * C.T i → F (transl σ • p) = γ * F p) ∧
    (∀ γ ∈ Γ, ∀ σ, SameFrame (γ * C.g i) (C.g i * transl σ) → ∀ p ∈ upperHalfSpace \ C.axis i, SameFrame (F (transl σ • p)) (γ * F p)) ∧
    (∀ p ∈ upperHalfSpace \ C.axis i, ∃ (U : Set (Fin 3 → ℝ)) (β : (Fin 3 → ℝ) → SL2C), IsOpen U ∧ p ∈ U ∧ SmoothOn β U ∧
      ∀ q ∈ U, SameFrame (F q) (β q)) ∧
    (∀ p : Fin 3 → ℝ, 20 * C.T i ≤ p 2 → SameFrame (F p) (C.g i * lin p)) ∧ (0 < C.Y i → ∃ w, C.IsCuspChart i F w) := by
  have hT := C.T_pos i
  have hmulS : ∀ {U : Set (Fin 3 → ℝ)} {m : (Fin 3 → ℝ) → SL2C}, U ⊆ upperHalfSpace → SmoothOn m U → SmoothOn (fun p => C.g i * lin p * m p) U :=
    fun {U m} hU hm => by
      have h1 : SmoothOn (fun p => C.g i * lin p) U := fun a b => by
        simp only [mul_entry]
        exact (contDiffOn_const.mul ((contDiffOn_lin 0 b).mono hU)).add (contDiffOn_const.mul ((contDiffOn_lin 1 b).mono hU))
      intro a b
      simp only [mul_entry (C.g i * lin _) (m _)]
      exact ((h1 a 0).mul (hm 0 b)).add ((h1 a 1).mul (hm 1 b))
  rcases le_or_gt (C.Y i) 0 with hY | hY
  · refine ⟨fun p => C.g i * lin p, fun p hp => by rw [mul_smul, lin_origin hp], ?_, fun γ hγ σ h p h1 _ => ?_, fun γ hγ σ h p hp => ?_, fun p hp => ?_,
      fun p _ => Or.inl rfl, fun h => (hY.not_gt h).elim⟩
    · intro a b
      simp only [mul_entry]
      exact (contDiffOn_const.mul ((contDiffOn_lin 0 b).mono fun p hp => hp.1)).add (contDiffOn_const.mul ((contDiffOn_lin 1 b).mono fun p hp => hp.1))
    · rcases C.sign i γ hγ σ h with ⟨-, h2⟩ | ⟨h2, -⟩
      · show C.g i * lin (transl σ • p) = γ * (C.g i * lin p)
        rw [lin_transl σ h1, ← mul_assoc, ← mul_assoc, h2]
      · exact (hY.not_gt h2).elim
    · show SameFrame (C.g i * lin (transl σ • p)) (γ * (C.g i * lin p))
      rw [lin_transl σ hp.1, ← mul_assoc, ← mul_assoc]
      exact h.symm.mul_right _
    · refine ⟨upperHalfSpace, _, isOpen_upperHalfSpace, hp.1, ?_, fun q _ => Or.inl rfl⟩
      intro a b
      simp only [mul_entry]
      exact (contDiffOn_const.mul (contDiffOn_lin 0 b)).add (contDiffOn_const.mul (contDiffOn_lin 1 b))
  obtain ⟨w, hw, hw0, hw1, hw2, hw3⟩ := exists_turn_function hT hY
  obtain ⟨m, hmu, hms, hme, hme', hml, hm1, hmt⟩ := exists_cusp_model hT hY hw hw0 hw1 hw2 hw3
  have hax : ∀ p, p ∈ C.axis i ↔ p ∈ cuspAxis (C.T i) (C.Y i) := fun p => ⟨fun h => h.2, fun h => ⟨hY, h⟩⟩
  have hU : ∀ {p}, p ∈ upperHalfSpace \ C.axis i → p ∈ upperHalfSpace \ cuspAxis (C.T i) (C.Y i) := fun {p} hp => ⟨hp.1, fun h => hp.2 ((hax p).2 h)⟩
  refine ⟨fun p => C.g i * lin p * m p, fun p hp => by rw [mul_smul, (hmu p).smul_origin, mul_smul, lin_origin hp], hmulS (fun p hp => hp.1) hms,
    fun γ hγ σ h p h1 h2 => ?_, fun γ hγ σ h p hp => ?_, fun p hp => ?_, fun p hp => ?_, fun _ => ⟨w, hw, fun p hp => (hw0 p hp).trans (hax p).symm,
      fun h5 x => cusp_direction hY h5 hw1 x, fun p hp ht => ?_⟩⟩
  · show C.g i * lin (transl σ • p) * m (transl σ • p) = γ * (C.g i * lin p * m p)
    rw [lin_transl σ h1]
    have hq := transl_smul σ (p := p) h1
    rcases C.sign i γ hγ σ h with ⟨h2, -⟩ | ⟨-, a, n, h3, -, h4⟩
    · exact (hY.ne' h2).elim
    · obtain ⟨k1, k2⟩ := hme p (transl σ • p) h1 h2 (by rw [hq]; rfl) n (by rw [hq, ← h3]; rfl)
      rcases h4 with ⟨hn, h4⟩ | ⟨hn, h4⟩
      · rw [k1 hn, ← mul_assoc, ← h4]; simp only [mul_assoc]
      · rw [k2 hn, ← mul_assoc, mul_neg, ← neg_mul, ← neg_mul, ← h4]; simp only [mul_assoc]
  · show SameFrame (C.g i * lin (transl σ • p) * m (transl σ • p)) (γ * (C.g i * lin p * m p))
    rw [lin_transl σ hp.1]
    have hq := transl_smul σ (p := p) hp.1
    rcases C.sign i γ hγ σ h with ⟨h2, -⟩ | ⟨-, a, n, h3, -, -⟩
    · exact (hY.ne' h2).elim
    · have h5 := (hme' p (hU hp) (transl σ • p) (by rw [hq]; rfl) ⟨n, by rw [hq, ← h3]; rfl⟩).mul_left (C.g i * (transl σ * lin p))
      refine h5.trans ?_
      have h6 := (h.symm.mul_right (lin p)).mul_right (m p)
      simp only [mul_assoc] at h6 ⊢
      exact h6
  · obtain ⟨U, β, hUo, hpU, hβ, hs⟩ := hml p (hU hp)
    exact ⟨U ∩ upperHalfSpace, fun q => C.g i * lin q * β q, hUo.inter isOpen_upperHalfSpace, ⟨hpU, hp.1⟩,
      hmulS inter_subset_right fun a b => (hβ a b).mono inter_subset_left, fun q hq => (hs q hq.1).mul_left _⟩
  · have := (hm1 p hp).mul_left (C.g i * lin p)
    rwa [mul_one] at this
  · obtain ⟨u, h1, h2⟩ := hmt p (hU hp) ht
    exact ⟨u, h1, by show C.g i * lin p * m p = _; rw [h2, ← mul_assoc]⟩

end QOU.HyperbolicVolume.Neumann
