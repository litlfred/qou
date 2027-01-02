import QOU.BraidsAndKnots.NeumannFrames.FlatOrigin
import QOU.BraidsAndKnots.NeumannFrames.Transl

/-!
# The linear frame as a function of the point

`lin p` is the linear frame at the point `p` of the upper half-space. A translation carries it to the linear frame.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- The linear frame at the point `p`. -/
noncomputable def lin (p : Fin 3 → ℝ) : SL2C := if h : 0 < p 2 then linearFrame (p 0) (p 1) (p 2) h else 1

theorem lin_eq {p : Fin 3 → ℝ} (h : 0 < p 2) : lin p = linearFrame (p 0) (p 1) (p 2) h := dif_pos h

theorem lin_mk {x y t : ℝ} (h : 0 < t) : lin ![x, y, t] = linearFrame x y t h := lin_eq (p := ![x, y, t]) h

theorem lin_origin {p : Fin 3 → ℝ} (h : p ∈ upperHalfSpace) : lin p • origin = p := by
  have h' : 0 < p 2 := h
  rw [lin_eq h', linearFrame_origin]
  funext i; fin_cases i <;> rfl

theorem transl_smul (σ : ℂ) {p : Fin 3 → ℝ} (h : p ∈ upperHalfSpace) : transl σ • p = ![p 0 + σ.re, p 1 + σ.im, p 2] := by
  obtain ⟨t0, t1, t2, -⟩ := transl_entries σ
  obtain ⟨h1, h2⟩ := smul_of_upper t2 h
  rw [t0, t1, one_mul, one_mul] at h1
  rw [t0, map_one, one_mul] at h2
  funext i
  fin_cases i
  · exact congrArg Complex.re h1
  · exact congrArg Complex.im h1
  · exact h2

theorem lin_transl (σ : ℂ) {p : Fin 3 → ℝ} (h : p ∈ upperHalfSpace) : lin (transl σ • p) = transl σ * lin p := by
  have hp : 0 < p 2 := h
  rw [transl_smul σ h, lin_mk hp, lin_eq hp]
  obtain ⟨r, hr, hr2, a0, a1, a2, a3⟩ := exists_linearFrame_entries (p 0 + σ.re) (p 1 + σ.im) hp
  obtain ⟨r', hr', hr2', b0, b1, b2, b3⟩ := exists_linearFrame_entries (p 0) (p 1) hp
  obtain ⟨t0, t1, t2, t3⟩ := transl_entries σ
  have e : r = r' := by
    have h1 : (r - r') * (r + r') = 0 := by linear_combination hr2 - hr2'
    exact sub_eq_zero.1 ((mul_eq_zero.1 h1).resolve_right (by positivity))
  subst e
  have hr0 : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  refine sl_ext fun i j => ?_
  rw [mul_entry]
  fin_cases i <;> fin_cases j <;> simp only [Fin.mk_one, Fin.zero_eta, a0, a1, a2, a3, b0, b1, b2, b3, t0, t1, t2, t3]
  · ring
  · have := Complex.re_add_im σ
    push_cast; linear_combination (r : ℂ)⁻¹ * this
  · ring
  · ring

end QOU.HyperbolicVolume.Neumann
