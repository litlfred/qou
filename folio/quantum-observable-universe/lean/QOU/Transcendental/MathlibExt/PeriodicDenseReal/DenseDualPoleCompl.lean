import QOU.Transcendental.MathlibExt.PeriodicDenseReal
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import MathlibExt.PeriodicDense

/-!
# `PeriodicDenseReal`, step 2 of 3: `dense_dualPole_compl`

Split from `QOU.Transcendental.MathlibExt.PeriodicDenseReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dense_dualPole_compl
-/

set_option autoImplicit false

open Complex

namespace PeriodicDenseReal

open _root_.PeriodicDense


/-- **The dual pole lattice complement is dense** (the `hibinv` discreteness
input, bean `qou-q95i`). The zero set of the dual quasi-period prefactor
`1 + exp(2π(z + i/2b)/b)` is exactly where `exp(2π(z + i/2b)/b) = -1`; by
`Complex.exp_eq_exp_iff_exists_int` this pins `z` to the discrete lattice
`{ (πi + n·2πi)·b/(2π) − i/2b : n ∈ ℤ }`, so the zero set is **countable** and its
complement — the set on which `CyclicDilogPentagon.ratio_ibinv_periodic`'s guard
`hpre` holds — is **dense** in `ℂ`. Combined with `periodic_of_continuous_of_eqOn_dense`
(and the `qou-2cvs` continuity endowment) this discharges the `hibinv` input of
`FaddeevRigidityReduction` from the everywhere-periodicity side. -/
theorem dense_dualPole_compl {b : ℂ} (hb : b ≠ 0) :
    Dense {z : ℂ |
      (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) ≠ 0} := by
  have hπ : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have h2pi : (2 : ℂ) * (Real.pi : ℂ) ≠ 0 := by simp [hπ]
  -- The zero set injects into the discrete lattice `f '' ℤ`, hence is countable.
  have hsub :
      {z : ℂ | (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) = 0}
        ⊆ Set.range (fun n : ℤ =>
            ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)) * b
              / (2 * (Real.pi : ℂ)) - I / (2 * b)) := by
    intro z hz
    simp only [Set.mem_setOf_eq] at hz
    have hexp : Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) = -1 := by
      linear_combination hz
    rw [← Complex.exp_pi_mul_I, Complex.exp_eq_exp_iff_exists_int] at hexp
    obtain ⟨n, hn⟩ := hexp
    refine ⟨n, ?_⟩
    show ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)) * b
        / (2 * (Real.pi : ℂ)) - I / (2 * b) = z
    rw [div_eq_iff hb] at hn
    have hz2 : z + I / (2 * b)
        = ((Real.pi : ℂ) * I + (n : ℂ) * (2 * (Real.pi : ℂ) * I)) * b
            / (2 * (Real.pi : ℂ)) := by
      rw [eq_div_iff h2pi]; linear_combination hn
    rw [← hz2]; ring
  have hcount := (Set.countable_range _).mono hsub
  have hgoal :
      {z : ℂ | (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) ≠ 0}
        = {z : ℂ | (1 : ℂ) + Complex.exp (2 * (Real.pi : ℂ) * (z + I / (2 * b)) / b) = 0}ᶜ := by
    ext z; simp only [Set.mem_setOf_eq, Set.mem_compl_iff, ne_eq]
  rw [hgoal]
  exact dense_compl_of_countable hcount


end PeriodicDenseReal
