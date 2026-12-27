/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.AlgClResidue
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormEqOneOfNear
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormNatCastPLtOne
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormPowSubPowLt
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormSubLtOfPow

/-!
# Units of `ℂ_p` have a residue in a finite field

Archimedean step: T3 `complex_residue`

Approximate `z` by an algebraic element and use that the Frobenius of the residue field is
injective.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

attribute [-instance] UniformSpace.Completion.instNorm UniformSpace.Completion.instDist
  UniformSpace.Completion.instMetricSpace
  UniformSpace.Completion.instNormedAddCommGroup UniformSpace.Completion.instNormedRing
  UniformSpace.Completion.instNormedCommRing
  UniformSpace.Completion.instNormedFieldOfCompletableTopField

variable {p : ℕ} [hp : Fact p.Prime]

/-- If `z` in `ℂ_p` has norm `1`, there is `k ≥ 1` with `‖z^{p^k} - z‖ < 1`. -/
theorem complex_residue (z : ℂ_[p]) (hz : ‖z‖ = 1) : ∃ k : ℕ, 1 ≤ k ∧ ‖z ^ p ^ k - z‖ < 1 := by
  have hpC : ‖(p : ℂ_[p])‖ < 1 := norm_natCast_p_lt_one (p := p)
  obtain ⟨w, hw⟩ : ∃ w : PadicAlgCl p, ‖z - (w : ℂ_[p])‖ < 1 := by
    have h1 := UniformSpace.Completion.denseRange_coe (α := PadicAlgCl p)
    obtain ⟨w, hw⟩ := h1.exists_mem_open (Metric.isOpen_ball (x := z) (ε := 1)) ⟨z, by simp⟩
    exact ⟨w, by rw [Metric.mem_ball, dist_comm, dist_eq_norm] at hw; exact hw⟩
  have hw1 : ‖(w : ℂ_[p])‖ = 1 := norm_eq_one_of_near (by rwa [norm_sub_rev]) hz
  obtain ⟨i, j, hij, h⟩ := algCl_residue w (by rwa [PadicComplex.norm_extends] at hw1)
  have h2 : ‖(w : ℂ_[p]) ^ p ^ i - (w : ℂ_[p]) ^ p ^ j‖ < 1 := by
    rw [← PadicComplex.norm_extends, PadicComplex.coe_eq, map_sub, map_pow, map_pow] at h
    exact h
  have hzw (n : ℕ) : ‖z ^ n - (w : ℂ_[p]) ^ n‖ < 1 := norm_pow_sub_pow_lt hz.le hw1.le hw n
  have h3 : ‖z ^ p ^ i - z ^ p ^ j‖ < 1 := by
    have e : z ^ p ^ i - z ^ p ^ j = (z ^ p ^ i - (w : ℂ_[p]) ^ p ^ i) +
        ((w : ℂ_[p]) ^ p ^ i - (w : ℂ_[p]) ^ p ^ j) + -(z ^ p ^ j - (w : ℂ_[p]) ^ p ^ j) := by ring
    rw [e]
    refine (IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt
      ((IsUltrametricDist.norm_add_le_max _ _).trans_lt (max_lt (hzw _) h2)) ?_)
    rw [norm_neg]; exact hzw _
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hij
  refine ⟨k + 1, by omega, ?_⟩
  clear h hij h2
  induction i with
  | zero => rw [norm_sub_rev]; simpa using h3
  | succ i ih =>
    refine ih (norm_sub_lt_of_pow hpC (by simp [hz]) (by simp [hz]) ?_)
    rw [← pow_mul, ← pow_mul, ← pow_succ, ← pow_succ]
    convert h3 using 5
    omega

end MathlibExt.ColemanPolylog
