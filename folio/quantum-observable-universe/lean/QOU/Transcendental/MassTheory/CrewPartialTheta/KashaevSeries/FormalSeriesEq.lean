import BraidKnotOctonion.QHabiroTorusKnot
import BraidKnotOctonion.JonquiereCyclotomicTateRationality
import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem12
import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem14

/-!
# Resurgence of partial theta series: the series of the Kashaev invariant: `formalSeries_eq`

A step of `KashaevSeries`.

Archimedean step: T2 formalSeries_eq
-/

set_option autoImplicit false

open Finset MathlibExt.TorusJones MathlibExt.PartialTheta MathlibExt.MedianSum QOU.BraidKnot.QHabiro
open Complex Filter Topology
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t : ℕ}

/-- The exponent of the prefactor. -/
def preExp (s t : ℕ) (e : ℤ) : ℚ := (s * t - s - t) ^ 2 / (4 * s * t) + e - genus s t

/-- The series `F(x) = e^{-c/x} Φ(e^{-1/x})` in the variable `1/x`. -/
noncomputable def kashaevSeries (x : Habiro) (c : ℚ) : PowerSeries ℂ :=
  PowerSeries.map (algebraMap ℚ ℂ) (PowerSeries.rescale (-1) (expc c * toExp (jet x)))

/-- The function `-χ/2`. -/
noncomputable def halfChi (s t : ℕ) : ℤ → ℂ := ggen (2 * s * t) (res₁ s t) (res₂ s t) (-1 / 2)

theorem formalSeries_eq (h : Good s t) (x : Habiro) (e : ℤ)
    (hx : expc e * toExp (jet x) = PowerSeries.map (Polynomial.evalRingHom 0) (jonesSeries s t)) :
    kashaevSeries x (preExp s t e) = formalSeries (2 * s * t) (4 * s * t) (halfChi s t) := by
  have hs : (s : ℚ) ≠ 0 := by have := h.one_lt; exact_mod_cast (show s ≠ 0 by omega)
  have ht : (t : ℚ) ≠ 0 := by have := h.lt; exact_mod_cast (show t ≠ 0 by omega)
  have hM : (2 * s * t : ℚ) ≠ 0 := by positivity
  ext n
  have h1 := h.jonesSeries_zero n
  rw [spec, ← hx, ← mul_assoc, ← expc_add, show ((s * t - s - t) ^ 2 / (4 * s * t) - genus s t + e :
    ℚ) = preExp s t e by rw [preExp]; ring] at h1
  have hn : ((2 * n + 2) * n.factorial * (4 * s * t) ^ n : ℚ) ≠ 0 := by
    have : (n.factorial : ℚ) ≠ 0 := by exact_mod_cast n.factorial_ne_zero
    positivity
  rw [mul_comm, ← eq_div_iff hn] at h1
  rw [kashaevSeries, PowerSeries.coeff_map, PowerSeries.coeff_rescale, h1, formalSeries,
    PowerSeries.coeff_mk, bernSum]
  have h2 : ∀ r : ℚ, ((Polynomial.map (algebraMap ℚ ℝ) (Polynomial.bernoulli (2 * n + 2))).eval
      (r : ℝ)) = ((Polynomial.bernoulli (2 * n + 2)).eval r : ℚ) := fun r => by
    have := Polynomial.eval_map_algebraMap (R := ℚ) (B := ℝ) (Polynomial.bernoulli (2 * n + 2)) (r
        : ℝ)
    rw [this, show (r : ℝ) = algebraMap ℚ ℝ r from rfl, Polynomial.aeval_algebraMap_apply]
    simp
  set H : ℤ → ℂ := fun m => (((Polynomial.bernoulli (2 * n + 2)).eval
    ((m : ℚ) / (2 * s * t)) : ℚ) : ℂ) with hH
  have h3 := sum_ggen_periods (c := (-1 / 2 : ℂ)) h.res₁_pos h.res_lt h.res₂_lt 1 H fun m => by
    simp only [hH]
    rw [show (((((2 * s * t : ℕ) : ℤ) * (1 : ℕ) - m : ℤ) : ℚ) / (2 * s * t)) =
      1 - (m : ℚ) / (2 * s * t) by push_cast; field_simp,
      QOU.BraidKnot.JonquiereCyclotomicTateRationality.bernoulli_eval_one_sub]
    rw [show 2 * n + 2 = 2 * (n + 1) by ring, pow_mul]; simp
  rw [mul_one, sum_range_one] at h3
  have h4 : ∑ m ∈ range (2 * s * t), halfChi s t m * ((Polynomial.map (algebraMap ℚ ℝ)
      (Polynomial.bernoulli (2 * n + 2))).eval ((m : ℝ) / (2 * s * t : ℕ)) : ℝ) =
      ∑ m ∈ range (2 * s * t), ggen (2 * s * t) (res₁ s t) (res₂ s t) (-1 / 2 : ℂ) m * H m := by
    refine sum_congr rfl fun m _ => ?_
    have := h2 ((m : ℚ) / (2 * s * t))
    push_cast at this ⊢
    rw [this, halfChi]
    simp [hH]
  rw [h4, h3]
  simp only [hH]
  push_cast
  simp only [mul_zero, zero_add, eq_ratCast]
  push_cast
  ring

end QOU.MassTheory.CrewPartialTheta
