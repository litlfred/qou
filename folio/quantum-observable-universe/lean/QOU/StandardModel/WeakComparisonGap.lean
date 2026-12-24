import QOU.StandardModel.NucleonMagneticMoment
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings

/-!
# `QOU.StandardModel.WeakComparisonGap`: what the two weak-coupling conjectures still assume

Algebra behind the open part of `conj:weak-axial-cabibbo-cayley` and
`conj:shared-spin-isospin-element` (bean `qou-wk5c`). Everything is over a commutative ring, with
no measured value, no axiom and no instance of either conjecture class.

1. **One weight, corrected neutron.** With the neutron element `-q² G`, one `G` meets a ratio
   target `r` and an axial target `a` iff `a = d (r - 1)/(3 (1 + q² r))`. With a free spin sum `S`
   the ratio condition is the single linear equation `S (r - 1) = 3 G (1 + q² r)`.
2. **Radiative factor against unitarity.** If the bare weights sum to `1`, the weights with a
   factor `1 + Δ` on `|V_ud|²` sum to `1` only when `|V_ud|² Δ = 0`.
3. **The parameter `h/[2]`.** For a Hecke generator `σ² = h σ + 1`, the double crossing `σ²` has
   Cayley parameter `h/[2]` times the involution `(2σ - h)/[2]` (cleared form).
4. **The full rotation.** The Cayley rotation with the same parameter has
   `cos = 2/(q² + q⁻²)`, `sin = (q² - q⁻²)/(q² + q⁻²)`. The Cabibbo clause is its leading order:
   the two values of `|V_ud|²` differ by a multiple of `h⁴`.
5. **Where a rotation generator can live.** An algebra with a ring map to an ordered ring has no
   `J` with `J² = -1`; the Hecke algebra at real `q` has such a map (`σᵢ ↦ q`). On three strands
   the commutator `C = σ₁σ₂ - σ₂σ₁` satisfies `C³ = -(h² + 3) C = -[3] C`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeakComparisonGap

open QOU.StandardModel QOU.StandardModel.NucleonMagneticMoment

section OneWeight

variable {R : Type*} [CommRing R]

/-- Ratio condition with the neutron reading `-q² G` and spin sum `S`, cleared of denominators:
`μ_p = r μ_n` iff `S (r - 1) = 3 G (1 + q² r)`. -/
theorem ratio_iff_spinSum (q r S G : R) (h6 : IsUnit (6 : R)) :
    muP S G = r * muN S (q * q * G) ↔ S * (r - 1) = 3 * G * (1 + q * q * r) := by
  obtain ⟨e2, _, e6⟩ := two_three_mul_inverse h6
  unfold muP muN
  constructor
  · intro h
    linear_combination (-6) * h + (S - r * S) * e6 + 3 * (G + r * (q * q * G)) * e2
  · intro h
    apply h6.mul_left_cancel
    linear_combination (-1) * h + (S - r * S) * e6 + 3 * (G + r * (q * q * G)) * e2

/-- **One weight, corrected neutron.** For `1 + q² r` a unit, one `G` at spin sum `1` meets the
ratio target `r` and the axial target `a` iff `a = d (r - 1)/(3 (1 + q² r))`. -/
theorem both_close_iff_q (q d r a : R) (h6 : IsUnit (6 : R)) (hr : IsUnit (1 + q * q * r)) :
    (∃ G : R, muP 1 G = r * muN 1 (q * q * G) ∧ gA d G = a) ↔
      a = d * ((r - 1) * Ring.inverse (3 * (1 + q * q * r))) := by
  have h3 : IsUnit (3 : R) :=
    isUnit_of_mul_isUnit_right (show IsUnit ((2 : R) * 3) by rwa [show (2 : R) * 3 = 6 by norm_num])
  have ew := Ring.mul_inverse_cancel _ (h3.mul hr)
  constructor
  · rintro ⟨G, hG, ha⟩
    have hG' := (ratio_iff_spinSum q r 1 G h6).1 hG
    rw [← ha]; unfold gA
    linear_combination (-G * d) * ew - d * Ring.inverse (3 * (1 + q * q * r)) * hG'
  · intro ha
    refine ⟨(r - 1) * Ring.inverse (3 * (1 + q * q * r)), ?_, ?_⟩
    · rw [ratio_iff_spinSum q r 1 _ h6]
      linear_combination (-(r - 1)) * ew
    · rw [ha]; unfold gA; ring

end OneWeight

section Radiative

variable {R : Type*} [CommRing R]

/-- If the bare first-row weights sum to `1`, putting a factor `1 + Δ` on `|V_ud|²` keeps the sum
equal to `1` iff `|V_ud|² Δ = 0`. -/
theorem dressed_unitarity_iff (vUd vUs Δ : R) (h : vUd + vUs = 1) :
    vUd * (1 + Δ) + vUs = 1 ↔ vUd * Δ = 0 := by
  constructor
  · intro h'; linear_combination h' - h
  · intro h'; linear_combination h' + h

end Radiative

section Cayley

/-- Cleared involution of a Hecke generator: `(2σ - h)² = h² + 4 = [2]²`. -/
theorem involution_sq {A : Type*} [Ring A] (h s : A) (hc : Commute h s) (hs : s * s = h * s + 1) :
    (2 * s - h) * (2 * s - h) = h * h + 4 := by
  have hc' : s * h = h * s := hc.eq.symm
  calc (2 * s - h) * (2 * s - h) = 4 * (s * s) - 2 * (s * h) - 2 * (h * s) + h * h := by noncomm_ring
    _ = h * h + 4 := by
        rw [hs, hc', show (4 : A) = 4 • (1 : A) by simp]; noncomm_ring

/-- **The double crossing has Cayley parameter `h/[2]`.** Cleared form of
`(σ² - 1)/(σ² + 1) = (h/[2]) · (2σ - h)/[2]`, with `[2]² = h² + 4`. -/
theorem doubleCrossing_cayley {A : Type*} [Ring A] (h s : A) (hc : Commute h s)
    (hs : s * s = h * s + 1) :
    (h * h + 4) * (s * s - 1) = h * (2 * s - h) * (s * s + 1) := by
  have hc' : s * h = h * s := hc.eq.symm
  have e1 : s * (h * s) = h * (h * s) + h := by
    rw [← mul_assoc, hc', mul_assoc, hs]; noncomm_ring
  rw [hs]
  calc (h * h + 4) * (h * s + 1 - 1) = h * h * (h * s) + 4 * (h * s) := by noncomm_ring
    _ = h * (2 * (s * (h * s)) + 4 * s - h * (h * s) - 2 * h) := by rw [e1]; noncomm_ring
    _ = h * (2 * s - h) * (h * s + 1 + 1) := by noncomm_ring

variable {R : Type*} [CommRing R]

/-- Cayley rotation with parameter `h/[2]`, cleared by `[2]² + h²`: the cosine numerator is `4`,
the sine numerator `2(q² - q⁻²)`, the denominator `2(q² + q⁻²)`. -/
theorem full_rotation_entries (q : Rˣ) :
    qTwoUnit q ^ 2 - hSkeinUnit q ^ 2 = 4 ∧
    2 * (hSkeinUnit q * qTwoUnit q) = 2 * ((q : R) ^ 2 - (↑q⁻¹ : R) ^ 2) ∧
    qTwoUnit q ^ 2 + hSkeinUnit q ^ 2 = 2 * ((q : R) ^ 2 + (↑q⁻¹ : R) ^ 2) := by
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  unfold qTwoUnit hSkeinUnit
  refine ⟨by linear_combination 4 * hq, by ring, by ring⟩

/-- The full rotation is unitary: `2² + (q² - q⁻²)² = (q² + q⁻²)²`. -/
theorem full_rotation_unitary (q : Rˣ) :
    (2 : R) ^ 2 + ((q : R) ^ 2 - (↑q⁻¹ : R) ^ 2) ^ 2 = ((q : R) ^ 2 + (↑q⁻¹ : R) ^ 2) ^ 2 := by
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  linear_combination (-4 * ((q : R) * ↑q⁻¹ + 1)) * hq

/-- **The Cabibbo clause is the leading order of the full rotation.** Cross-multiplied difference
of the two values of `|V_ud|²`, `4/(q² + q⁻²)²` and `[2]²/([2]² + 4h²)`: it is `-h⁴ (h² + 8)`. -/
theorem clause_sub_full_rotation (q : Rˣ) :
    4 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)
        - qTwoUnit q ^ 2 * ((q : R) ^ 2 + (↑q⁻¹ : R) ^ 2) ^ 2
      = -(hSkeinUnit q ^ 4 * (hSkeinUnit q ^ 2 + 8)) := by
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  have h2 : qTwoUnit q ^ 2 = hSkeinUnit q ^ 2 + 4 := by
    unfold qTwoUnit hSkeinUnit; linear_combination 4 * hq
  have hs : (q : R) ^ 2 + (↑q⁻¹ : R) ^ 2 = hSkeinUnit q ^ 2 + 2 := by
    unfold hSkeinUnit; linear_combination 2 * hq
  unfold cabibboCayleyDen
  rw [h2, hs]; ring

end Cayley

section Generator

/-- An algebra with a ring map to an ordered commutative ring contains no `J` with `J² = -1`.
The Hecke algebra at real `q` has such a map, `σᵢ ↦ q`. -/
theorem no_rotation_generator {A K : Type*} [Ring A] [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (χ : A →+* K) (J : A) : J * J ≠ -1 := by
  intro h
  have h' := congrArg χ h
  rw [map_mul, map_neg, map_one] at h'
  linarith [mul_self_nonneg (χ J)]

/-- **The commutator of two adjacent crossings is a rotation generator on its support.** From the
quadratic and braid relations, `C = xy - yx` satisfies `C³ = -(h² + 3) C`, and `h² + 3 = [3]`. -/
theorem commutator_cube {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (h : R) (x y : A)
    (hx : x * x = h • x + 1) (hy : y * y = h • y + 1) (hb : x * y * x = y * x * y) :
    (x * y - y * x) * (x * y - y * x) * (x * y - y * x) = -((h ^ 2 + 3) • (x * y - y * x)) := by
  have a1 : x * y * (x * y) = h • (x * y * x) + y * x := by
    calc x * y * (x * y) = x * (y * x * y) := by noncomm_ring
      _ = x * x * (y * x) := by rw [← hb]; noncomm_ring
      _ = _ := by rw [hx, add_mul, smul_mul_assoc, one_mul, mul_assoc]
  have a2 : y * x * (y * x) = h • (x * y * x) + x * y := by
    calc y * x * (y * x) = (y * x * y) * x := by noncomm_ring
      _ = x * y * (x * x) := by rw [← hb]; noncomm_ring
      _ = _ := by rw [hx, mul_add, mul_smul_comm, mul_one]
  have a3 : x * y * (y * x) = h • (x * y * x) + h • x + 1 := by
    calc x * y * (y * x) = x * (y * y) * x := by noncomm_ring
      _ = _ := by rw [hy, mul_add, mul_smul_comm, mul_one, add_mul, smul_mul_assoc, hx, add_assoc]
  have a4 : y * x * (x * y) = h • (x * y * x) + h • y + 1 := by
    calc y * x * (x * y) = y * (x * x) * y := by noncomm_ring
      _ = _ := by
        rw [hx, mul_add, mul_smul_comm, mul_one, add_mul, smul_mul_assoc, hy, ← hb, add_assoc]
  have sq : (x * y - y * x) * (x * y - y * x) = x * y + y * x - h • (x + y) - 2 := by
    calc (x * y - y * x) * (x * y - y * x)
        = x * y * (x * y) - x * y * (y * x) - y * x * (x * y) + y * x * (y * x) := by noncomm_ring
      _ = _ := by rw [a1, a2, a3, a4, smul_add, ← one_add_one_eq_two]; abel
  have t1 : (x * y + y * x) * (x * y - y * x) = -(x * y - y * x) - h • (x - y) := by
    calc (x * y + y * x) * (x * y - y * x)
        = x * y * (x * y) - x * y * (y * x) + y * x * (x * y) - y * x * (y * x) := by noncomm_ring
      _ = _ := by rw [a1, a2, a3, a4, smul_sub]; abel
  have t2 : (x + y) * (x * y - y * x) = h • (x * y - y * x) - (x - y) := by
    calc (x + y) * (x * y - y * x) = x * x * y - x * y * x + y * x * y - y * y * x := by noncomm_ring
      _ = _ := by
        rw [hx, hy, ← hb, add_mul, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, one_mul,
          smul_sub]; abel
  rw [sq, sub_mul, sub_mul, t1, smul_mul_assoc, t2]
  have two : (2 : A) * (x * y - y * x) = (2 : R) • (x * y - y * x) := by
    rw [two_mul, two_smul]
  rw [two]
  module

/-- `h² + 3 = [3]` for `h = q - q⁻¹`. -/
theorem hSkein_sq_add_three {R : Type*} [CommRing R] (q : Rˣ) :
    hSkeinUnit q ^ 2 + 3 = qThreeUnit q := by
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  unfold hSkeinUnit qThreeUnit
  linear_combination (-2) * hq

end Generator

end QOU.StandardModel.WeakComparisonGap
