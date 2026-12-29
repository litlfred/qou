/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.Complex.Basic
import MathlibExt.BringLineStabilizer

/-!
# The points of Bring's half-plane

The matrix `τ P` is in Bring's half-plane if and only if `Im τ > 0`.
-/

set_option autoImplicit false

open Complex (I)

open scoped ComplexOrder

open SiegelUpperHalfSpace BringPolarizationForm BringSiegelFixedLine BringLineStabilizer

namespace MathlibExt.BringPeriodStabilizer

theorem smul_polEnd_mem_halfPlane_iff {τ : ℂ} : τ • polEnd ∈ halfPlane I ↔ 0 < τ.im := by
  constructor
  · intro hτ
    have h1 := (smul_polEnd_mem_siegelSet_iff I τ).1 hτ.1 eOne fun e => by
      have := congrFun e 0
      simp [eOne] at this
    have h2 : stdH (eOne : Fin 4 → ℂ) (polEnd eOne) = 4 := by
      simp [stdH, dot4, polEnd, polC, eOne]; norm_num
    rw [h2, Complex.lt_def] at h1
    have h3 := h1.1
    simp at h3
    linarith
  · intro h
    refine (mem_halfPlane_iff I _).2 ⟨τ, rfl, (smul_polEnd_mem_siegelSet_iff I τ).2 fun v hv => ?_⟩
    have hs : ∀ z : ℂ, star z * z = ((Complex.normSq z : ℝ) : ℂ) := fun z =>
      Complex.normSq_eq_conj_mul_self.symm
    obtain ⟨i, hi⟩ : ∃ i, v i ≠ 0 := by
      by_contra h2
      push_neg at h2
      exact hv (funext h2)
    have h3 := Complex.normSq_pos.2 hi
    have h4 : ∃ r : ℝ, 0 < r ∧ stdH v (polEnd v) = (r : ℂ) := by
      rw [stdH_polC_self]
      simp only [hs]
      refine ⟨Complex.normSq (v 0) + Complex.normSq (v 1) + Complex.normSq (v 2) +
          Complex.normSq (v 3) +
        (Complex.normSq (v 0 + v 1) + Complex.normSq (v 0 + v 2) + Complex.normSq (v 0 - v 3) +
          Complex.normSq (v 1 - v 2) + Complex.normSq (v 1 + v 3) + Complex.normSq (v 2 + v 3)), ?_,
        by push_cast; rfl⟩
      have n := fun z => Complex.normSq_nonneg z
      have n0 := n (v 0)
      have n1 := n (v 1)
      have n2 := n (v 2)
      have n3 := n (v 3)
      have hsum : 0 < Complex.normSq (v 0) + Complex.normSq (v 1) + Complex.normSq (v 2) +
          Complex.normSq (v 3) := by
        fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] at h3 <;> linarith
      linarith [n (v 0 + v 1), n (v 0 + v 2), n (v 0 - v 3), n (v 1 - v 2), n (v 1 + v 3),
          n (v 2 + v 3)]
    obtain ⟨r, hr, e⟩ := h4
    have h5 : I * ((star τ - τ) * stdH v (polEnd v)) = ((2 * τ.im * r : ℝ) : ℂ) := by
      rw [e]
      refine Complex.ext ?_ ?_ <;> simp
      ring
    rw [h5]
    exact Complex.zero_lt_real.2 (by positivity)

end MathlibExt.BringPeriodStabilizer
