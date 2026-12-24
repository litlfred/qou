import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Homotopic3Symm
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Homotopic3Trans
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.IsPontryaginAdd
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.IsPontryaginSub
import QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass.Structure

/-!
# Pontryagin's invariant is defined modulo twice the greatest common divisor of the degrees: `isPontryagin_iff`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.PontryaginClass`.

Archimedean step: T2 `isPontryagin_iff`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

local infixl:74 " ⨯₃ " => crossProduct

/-- **Pontryagin's invariant is defined modulo `2 gcd (p, q, r)`, and not better.** -/
theorem isPontryagin_iff {g g' : E3 → E3} {p : Fin 3 → ℤ} (h : SphMap (fun x => qI (g' x)) p) {n : ℤ} (hn : IsPontryagin g g' n) (n' : ℤ) :
    IsPontryagin g g' n' ↔ n' ≡ n [ZMOD 2 * Int.gcd (p 0) (Int.gcd (p 1) (p 2))] := by
  constructor
  · intro hn'
    obtain ⟨a, ha⟩ := isPontryagin_sub h hn hn'
    refine (Int.modEq_iff_dvd.2 ?_).symm
    rw [ha]
    have d0 : (Int.gcd (p 0) (Int.gcd (p 1) (p 2)) : ℤ) ∣ p 0 := Int.gcd_dvd_left _ _
    have d1 : (Int.gcd (p 0) (Int.gcd (p 1) (p 2)) : ℤ) ∣ Int.gcd (p 1) (p 2) := Int.gcd_dvd_right _ _
    refine mul_dvd_mul_left _ (Finset.dvd_sum fun i _ => Dvd.dvd.mul_left ?_ _)
    fin_cases i
    · exact d0
    · exact d1.trans (Int.gcd_dvd_left _ _)
    · exact d1.trans (Int.gcd_dvd_right _ _)
  · intro hm
    obtain ⟨c, hc⟩ := Int.modEq_iff_dvd.1 hm.symm
    have b1 := Int.gcd_eq_gcd_ab (p 0) (Int.gcd (p 1) (p 2))
    have b2 := Int.gcd_eq_gcd_ab (p 1) (p 2)
    set A := Int.gcdA (p 0) (Int.gcd (p 1) (p 2))
    set B := Int.gcdB (p 0) (Int.gcd (p 1) (p 2))
    have := isPontryagin_add h hn ![c * A, c * B * Int.gcdA (p 1) (p 2), c * B * Int.gcdB (p 1) (p 2)]
    convert this using 1
    rw [Fin.sum_univ_three]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
    linear_combination hc + 2 * c * b1 + 2 * c * B * b2

end QOU.TripleLinking
