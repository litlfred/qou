import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# `symbol_pos_of_ne`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 symbol_pos_of_ne
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Set Real

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- If the steps with positive weight generate the lattice, the symbol vanishes in the cube
`|k i| ≤ 1/2` only at `0`. -/
theorem symbol_pos_of_ne {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤) {k : ι → ℝ} (hk : ∀ i, |k i| ≤ 1 / 2)
    (h0 : k ≠ 0) : 0 < ∑ e ∈ S, w e * (1 - cos (2 * π * dot e k)) := by
  have hnn : ∀ e ∈ S, 0 ≤ w e * (1 - cos (2 * π * dot e k)) := fun e he =>
    mul_nonneg (hw e he) (by linarith [cos_le_one (2 * π * dot e k)])
  refine lt_of_le_of_ne (Finset.sum_nonneg hnn) fun h => h0 ?_
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h.symm
  have hint : ∀ e : ι → ℤ, ∃ n : ℤ, dot e k = n := by
    intro e
    have he : e ∈ AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} := by rw [hgen]; trivial
    induction he using AddSubgroup.closure_induction with
    | mem x hx =>
      have := (mul_eq_zero.1 (hz x hx.1)).resolve_left hx.2.ne'
      obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (sub_eq_zero.1 this).symm
      exact ⟨n, by
        have hp := pi_pos
        have : 2 * π * (dot x k - n) = 0 := by linarith
        have := (mul_eq_zero.1 this).resolve_left (by positivity)
        linarith⟩
    | zero => exact ⟨0, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨m, hm⟩ := hx; obtain ⟨n, hn⟩ := hy
      exact ⟨m + n, by rw [dot_add, hm, hn]; push_cast; ring⟩
    | neg x _ hx => obtain ⟨m, hm⟩ := hx; exact ⟨-m, by rw [dot_neg, hm]; push_cast; ring⟩
  funext i
  obtain ⟨n, hn⟩ := hint (Pi.single i 1)
  have : k i = n := by
    rw [← hn, dot, Finset.sum_eq_single i (fun j _ hj => by simp [Pi.single_eq_of_ne hj]) (by simp)]
    simp
  have h1 := hk i
  rw [this] at h1 ⊢
  have h2 : |n| < 1 := by
    have : (|n| : ℝ) < 1 := by linarith
    exact_mod_cast this
  simp [Int.abs_lt_one_iff.1 h2]

end LatticeGreenDecay
