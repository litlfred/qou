import ElectricalNetworks.StarMesh
import QOU.Core.RingInverse

/-!
# Three-term recurrences, continued fractions and ladder networks

A sequence with a three-term recurrence `J (k+2) = A k · J (k+1) − B k · J k` has ratios
`r k = J (k+1) / J k` that obey the continued-fraction step `r (k+1) = A k − B k / r k`
(`ratio_step`). This step is the effective-resistance recursion of a ladder network: one rung
adds a series resistance `s` and a shunt resistance `p` to ground, and the input resistance
changes as `R ↦ s + p R/(p + R)` (`ladder_step`). The rung is a single Kron (star–mesh)
elimination of the rung's internal vertex (`ladder_step_starMesh`, using `starMesh` from
`MathlibExt.Electrical.StarMesh`). In the shifted variable `r = p + R` it is the Möbius map
`r ↦ (s + 2p) − p²/r` (`ladder_mobius`), so `A = s + 2p` and `B = p²`.

The balanced `q`-integers satisfy `[k+2] = [2]·[k+1] − [k]` (`qIntBal_three_term`), the
recurrence of the Jones–Wenzl traces `Δ_k = [k+1]`. Their ladder has `p = 1` and
`s = [2] − 2 = (q − 1)²/q ≥ 0` for `q > 0` (`unknot_series_nonneg`), so it is a passive network,
and `q` is a fixed point of its step (`q_fixed_point`).

Probe: `computations/probes/mtower/f6b_colour_tower_probe.py` (epic qou-mtwr, front F6b). For the
nucleon colour towers the order of the recurrence is not determined here; the ladder reading is
proved for order-two recurrences only.

Everything is over a commutative ring: `x / y` is `x * Ring.inverse y` for a unit `y`. The sign
statement `unknot_series_nonneg` needs an order.
-/

set_option autoImplicit false
set_option linter.unusedVariables false

namespace MathlibExt.Electrical.Ladder

open QOU.Core.RingInverse

variable {K : Type*} [CommRing K]

/-- **Continued-fraction step.** A three-term recurrence makes the ratio a continued fraction. -/
theorem ratio_step (J A B : ℕ → K) (k : ℕ)
    (hrec : J (k + 2) = A k * J (k + 1) - B k * J k)
    (h0 : IsUnit (J k)) (h1 : IsUnit (J (k + 1))) :
    J (k + 2) * Ring.inverse (J (k + 1))
      = A k - B k * Ring.inverse (J (k + 1) * Ring.inverse (J k)) := by
  have e0 := Ring.mul_inverse_cancel _ h0
  have e1 := Ring.mul_inverse_cancel _ h1
  rw [inverse_eq_of_mul_eq_one (b := J k * Ring.inverse (J (k + 1)))
    (a := J (k + 1) * Ring.inverse (J k)) (by grind), hrec]
  linear_combination A k * e1

/-- **Ladder rung, resistance form.** Series `s`, shunt `p`, load `R`. -/
noncomputable def ladderStep (s p R : K) : K := s + p * R * Ring.inverse (p + R)

/-- **The rung is one star–mesh (Kron) elimination.** The internal vertex `u` of the rung joins
the input `a` (conductance `cs = 1/s`) and ground `b` (conductance `gt = 1/p + 1/R`, the shunt in
parallel with the load). Eliminating `u` leaves the conductance `cs·gt/(cs + gt)` between `a` and
`b`, whose resistance is `ladderStep s p R`. -/
theorem ladder_step_starMesh {V : Type*} (c : V → V → K) (u a b : V) (s p R : K)
    (hs : IsUnit s) (hp : IsUnit p) (hR : IsUnit R) (hpR : IsUnit (p + R))
    (hab : c a b = 0) (hau : c a u = Ring.inverse s)
    (hub : c u b = Ring.inverse p + Ring.inverse R)
    (hden : IsUnit (Ring.inverse s + (Ring.inverse p + Ring.inverse R))) :
    Ring.inverse (starMesh c u
      (Ring.inverse (Ring.inverse s + (Ring.inverse p + Ring.inverse R))) a b)
        = ladderStep s p R := by
  unfold starMesh ladderStep
  rw [hab, hau, hub, zero_add]
  have es := Ring.mul_inverse_cancel _ hs
  have ep := Ring.mul_inverse_cancel _ hp
  have eR := Ring.mul_inverse_cancel _ hR
  have epR := Ring.mul_inverse_cancel _ hpR
  have ed := Ring.mul_inverse_cancel _ hden
  generalize Ring.inverse (Ring.inverse s + (Ring.inverse p + Ring.inverse R)) = m at ed ⊢
  generalize Ring.inverse (p + R) = n at epR ⊢
  generalize Ring.inverse s = i at es ed ⊢
  generalize Ring.inverse p = j at ep ed ⊢
  generalize Ring.inverse R = l at eR ed ⊢
  refine inverse_eq_of_mul_eq_one ?_
  have e2 : (j + l) * (p * R * n) = 1 := by
    linear_combination R * n * ep + p * n * eR + epR
  linear_combination m * (j + l) * es + m * i * e2 + ed

/-- **Möbius form.** With `r = p + R`, one rung is `r ↦ (s + 2p) − p²/r`. -/
theorem ladder_mobius (s p R : K) (hpR : IsUnit (p + R)) :
    p + ladderStep s p R = (s + 2 * p) - p ^ 2 * Ring.inverse (p + R) := by
  unfold ladderStep
  linear_combination p * Ring.mul_inverse_cancel _ hpR

/-- Balanced `q`-integer, `[n] = (qⁿ − q⁻ⁿ)(q − q⁻¹)⁻¹`. -/
noncomputable def qIntBal (q : K) (n : ℕ) : K :=
  (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q)

/-- Over any commutative ring with compatible division and inverse, `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
theorem qIntBal_eq_div {F : Type*} [CommRing F] [Div F] [Inv F]
    (hinv : ∀ a : F, Ring.inverse a = a⁻¹) (hdiv : ∀ a b : F, a / b = a * b⁻¹) (q : F) (n : ℕ) :
    qIntBal q n = (q ^ n - q⁻¹ ^ n) / (q - q⁻¹) := by
  simp only [qIntBal, hinv, hdiv]

/-- **The Jones–Wenzl / unknot recurrence** `[k+2] = [2]·[k+1] − [k]`. -/
theorem qIntBal_three_term (q : K) (hq : IsUnit q) (k : ℕ) :
    qIntBal q (k + 2) = (q + Ring.inverse q) * qIntBal q (k + 1) - 1 * qIntBal q k := by
  unfold qIntBal
  linear_combination (Ring.inverse q ^ k - q ^ k) * Ring.inverse (q - Ring.inverse q)
    * Ring.mul_inverse_cancel q hq

/-- `[2] = q + q⁻¹`. -/
theorem qIntBal_two (q : K) (hq1 : IsUnit (q - Ring.inverse q)) :
    qIntBal q 2 = q + Ring.inverse q := by
  unfold qIntBal
  linear_combination (q + Ring.inverse q) * Ring.mul_inverse_cancel _ hq1

/-- **The unknot ladder is passive:** `p = 1`, `s = [2] − 2 = (q − 1)²/q ≥ 0` for `q > 0`
over any strictly ordered commutative ring `K` with `q` a unit (zero `ℝ` dependency). -/
theorem unknot_series_nonneg {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {q : K} (hq : 0 < q) (hu : IsUnit q) : 0 ≤ q + Ring.inverse q - 2 := by
  have h : (q + Ring.inverse q - 2) * q = (q - 1) ^ 2 := by
    linear_combination Ring.inverse_mul_cancel q hu
  exact nonneg_of_mul_nonneg_left (h ▸ sq_nonneg (q - 1)) hq

/-- The unknot ladder parameters reproduce the recurrence coefficients: `A = s + 2p = [2]`,
`B = p² = 1`. -/
theorem unknot_ladder_params (q : K) :
    (q + Ring.inverse q - 2) + 2 * 1 = q + Ring.inverse q ∧ (1 : K) ^ 2 = 1 := by
  constructor <;> ring

/-- **Fixed point.** `q` solves `x = [2] − 1/x`, the limit of `[k+1]/[k]` for `q > 1`. -/
theorem q_fixed_point (q : K) : q = (q + Ring.inverse q) - Ring.inverse q := by
  ring

end MathlibExt.Electrical.Ladder
