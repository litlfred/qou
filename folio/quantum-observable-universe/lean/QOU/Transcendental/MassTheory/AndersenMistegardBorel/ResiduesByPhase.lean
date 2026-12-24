/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import MathlibExt.PhaseClass
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhaseEq
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `residues_by_phase`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- the residues collected by phase -/
theorem residues_by_phase (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) (hN : ∀ m : ℤ, m ≠ 0 → divCount p m + 3 ≤ n → ¬ (4 * ((∏ j, p j : ℕ) : ℤ)) ∣ m ^ 2)
    {A q : ℤ → ℂ[X]} (hA : ∀ r, ∑ m ∈ phaseClass (∏ j, p j) r, A m = 0) (hq : ∀ m, n - 2 ≤ divCount p m → q m = 0) (k : ℕ) :
    ∑ m ∈ Finset.Ico (0 : ℤ) (2 * (∏ j, p j : ℕ)),
        exp (-(π * I * k * m ^ 2 / (2 * (∏ j, p j : ℕ)))) * ((A m).coeff 0 * (2 * (k : ℂ))⁻¹ + (q m).eval (k : ℂ)) =
      ∑ θ ∈ csSet p, exp (2 * π * I * k * θ) *
        (∑ m ∈ (Finset.Ico (0 : ℤ) (2 * (∏ j, p j : ℕ))).filter fun m => csRep (∏ j, p j) m = θ, q m).eval (k : ℂ) := by
  set P := ∏ j, p j with hPd
  have hP : P ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => hp j
  set J := Finset.Ico (0 : ℤ) (2 * (P : ℕ)) with hJ
  simp_rw [phase_eq hP, mul_add, Finset.sum_add_distrib]
  have h1 : ∑ m ∈ J, exp (2 * π * I * k * csRep P m) * ((A m).coeff 0 * (2 * (k : ℂ))⁻¹) = 0 := by
    rw [← Finset.sum_fiberwise_of_maps_to (t := J.image fun m : ℤ => m ^ 2 % (4 * (P : ℤ))) (g := fun m : ℤ => m ^ 2 % (4 * (P : ℤ)))
      fun m hm => Finset.mem_image_of_mem _ hm]
    refine Finset.sum_eq_zero fun r hr => ?_
    obtain ⟨m₀, -, hm₀⟩ := Finset.mem_image.1 hr
    have e : J.filter (fun m => m ^ 2 % (4 * P) = r) = phaseClass P r := by
      rw [phaseClass, hJ]
      refine Finset.filter_congr fun m _ => ?_
      rw [← hm₀]
      constructor
      · intro h; exact Int.ModEq.dvd (a := m₀ ^ 2 % (4 * (P : ℤ))) (n := 4 * (P : ℤ)) (by rw [Int.ModEq, Int.emod_emod_of_dvd _ (dvd_refl _)]; exact h.symm)
      · intro h
        have := Int.ModEq.symm ((Int.modEq_iff_dvd).2 h)
        rw [Int.ModEq, Int.emod_emod_of_dvd _ (dvd_refl _)] at this; exact this
    have e2 : ∀ m ∈ J.filter (fun m => m ^ 2 % (4 * P) = r), exp (2 * π * I * k * csRep P m) * ((A m).coeff 0 * (2 * (k : ℂ))⁻¹)
        = exp (2 * π * I * k * (-(r : ℂ) / (4 * P))) * (2 * (k : ℂ))⁻¹ * (A m).coeff 0 := fun m hm => by
      rw [csRep, (Finset.mem_filter.1 hm).2]; ring
    rw [Finset.sum_congr rfl e2, ← Finset.mul_sum, e, ← finset_sum_coeff, hA, coeff_zero, mul_zero]
  rw [h1, zero_add]
  -- only the classes in `csSet` carry a polynomial
  have h2 : ∑ m ∈ J, exp (2 * π * I * k * csRep P m) * (q m).eval (k : ℂ)
      = ∑ m ∈ J.filter (fun m => csRep P m ∈ csSet p), exp (2 * π * I * k * csRep P m) * (q m).eval (k : ℂ) := by
    refine (Finset.sum_filter_of_ne fun m hm h => ?_).symm
    have hd : divCount p m + 3 ≤ n := by
      by_contra hh
      exact h (by rw [hq m (by omega), eval_zero, mul_zero])
    refine Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hm, hd, fun h0 => ?_⟩)
    have hm0 : m ≠ 0 := by
      rintro rfl
      have : divCount p 0 = n := by simp [divCount]
      omega
    exact hN m hm0 hd (Int.dvd_of_emod_eq_zero h0)
  rw [h2, ← Finset.sum_fiberwise_of_maps_to (t := csSet p) (g := csRep P) fun m hm => (Finset.mem_filter.1 hm).2]
  refine Finset.sum_congr rfl fun θ hθ => ?_
  rw [eval_finset_sum, Finset.mul_sum, Finset.filter_filter]
  refine Finset.sum_congr (Finset.filter_congr fun m _ => ⟨fun h => h.2, fun h => ⟨h ▸ hθ, h⟩⟩) fun m hm => ?_
  rw [(Finset.mem_filter.1 hm).2]

end QOU.Mass.AndersenMistegard
