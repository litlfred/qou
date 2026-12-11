import QOU.Observations.CasimirModeCountFunctor
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul

/-!
# Archimedean Calculus Gradient Theorems for `CasimirEpsilonVacuum` & `PlateModeCountFunctor`

Proves `energyPerArea_deriv` (`∂_d (-p²/(720 d³)) = p²/(240 d⁴)`) and its specialization at
`p = Real.pi` (`energyPerArea_deriv_pi`, `force_per_area_of_functor`).
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals

/-- **Conditional Casimir-energy gradient** for period symbol `p : ℝ`:
`deriv (CasimirEpsilonVacuum.energyPerArea (p := p)) d = p ^ 2 / (240 * d ^ 4)` for `0 < d`. -/
theorem energyPerArea_deriv (p : ℝ)
    [VacuumEpsilon] [CasimirEpsilonVacuum p]
    (d : ℝ) (hd : 0 < d) :
    deriv (CasimirEpsilonVacuum.energyPerArea (p := p)) d = p ^ 2 / (240 * d ^ 4) := by
  -- Ref: [casimir1948] https://dwc.knaw.nl/DL/publications/PU00018547.pdf
  -- Ref: [leitner2026] appendix-surreals/casimir-epsilon-vacuum.md
  have hd_ne : d ≠ 0 := ne_of_gt hd
  have hd3_ne : d ^ 3 ≠ 0 := pow_ne_zero 3 hd_ne
  have heq : Set.EqOn (CasimirEpsilonVacuum.energyPerArea (p := p))
      (fun x : ℝ => -(p ^ 2) / (720 * x ^ 3))
      (Set.Ioi (0 : ℝ)) := by
    intro x hx
    exact CasimirEpsilonVacuum.energyPerArea_eq (p := p) x hx
  have hopen : IsOpen (Set.Ioi (0 : ℝ)) := isOpen_Ioi
  have hd_mem : d ∈ Set.Ioi (0 : ℝ) := hd
  rw [Filter.EventuallyEq.deriv_eq
      (heq.eventuallyEq_of_mem (hopen.mem_nhds hd_mem))]
  have hpow : HasDerivAt (fun x : ℝ => x ^ 3)
      ((3 : ℕ) * d ^ ((3 : ℕ) - 1)) d :=
    hasDerivAt_pow 3 d
  have hpow' : HasDerivAt (fun x : ℝ => x ^ 3) (3 * d ^ 2) d := by
    simpa using hpow
  have hinv : HasDerivAt (fun x : ℝ => (x ^ 3)⁻¹)
      (-(3 * d ^ 2) / (d ^ 3) ^ 2) d :=
    hpow'.inv hd3_ne
  have hfinal : HasDerivAt
      (fun x : ℝ => -(p ^ 2) / 720 * (x ^ 3)⁻¹)
      (-(p ^ 2) / 720 * (-(3 * d ^ 2) / (d ^ 3) ^ 2)) d :=
    hinv.const_mul (-(p ^ 2) / 720)
  have hfun_eq : (fun x : ℝ => -(p ^ 2) / (720 * x ^ 3))
      = fun x : ℝ => -(p ^ 2) / 720 * (x ^ 3)⁻¹ := by
    funext x; field_simp
  rw [hfun_eq, hfinal.deriv]
  have hd6_pos : (0 : ℝ) < (d ^ 3) ^ 2 := pow_pos (pow_pos hd 3) 2
  have hd6_ne : (d ^ 3) ^ 2 ≠ 0 := ne_of_gt hd6_pos
  field_simp
  ring

/-- Archimedean specialization of `energyPerArea_deriv` at `p = Real.pi`. -/
theorem energyPerArea_deriv_pi
    [VacuumEpsilon] [CasimirEpsilonVacuum Real.pi]
    (d : ℝ) (hd : 0 < d) :
    deriv (CasimirEpsilonVacuum.energyPerArea (p := Real.pi)) d =
      Real.pi ^ 2 / (240 * d ^ 4) :=
  energyPerArea_deriv Real.pi d hd

/-- Force per unit area from `PlateModeCountFunctor Real.pi`. -/
theorem force_per_area_of_functor [VacuumEpsilon] [PlateModeCountFunctor Real.pi]
    (d : ℝ) (hd : 0 < d) :
    deriv (CasimirEpsilonVacuum.energyPerArea (p := Real.pi)) d =
      Real.pi ^ 2 / (240 * d ^ 4) :=
  energyPerArea_deriv Real.pi d hd

end QOU.AppendixSurreals
