import Mathlib.Tactic

/-!
# The α_EM per-loop measure as a Gauss–Bonnet invariant

Lean formalisation of the three identities established numerically in
`computations/alpha_em/alpha_em_gauss_bonnet_measure_probe.py`
(audit `docs/audits/2026-07-18-alpha-em-gauss-bonnet-measure.md`):

* the "gauge loop unit" `1/(4π)` is the geometric ratio `|χ|/(2·Area)`;
* the α_EM per-loop measure `1/(8π)` is the Gauss–Bonnet object `|χ|/(4·Area)`,
  which is **genus-independent** (it equals `1/(8π)` for every `g ≠ 1`);
* the Betti reading `1/(π·b₁)` coincides with the measure **only at `g = 4`**.

Here `Area = 4π(g-1)` is the hyperbolic Gauss–Bonnet area `-2π·χ`, `|χ| = 2g-2`,
and `b₁ = 2g` for a genus-`g` surface. The period `π` enters only as an invertible
magnitude, so it is carried as a ring unit `π : Kˣ` in a `[CommRing K] [CharZero K]`
with `2` invertible (`[Invertible (2 : K)]`, roots-of-unity ruling 2026-11-27,
bean `qou-dk7p`); every identity below holds for any such unit, `Real.pi` included.
-/

namespace QOU.Archimedean.EmMeasureGaussBonnet

variable {K : Type*} [CommRing K]

/-- Hyperbolic Gauss–Bonnet area of a genus-`g` surface: `Area = 4π(g-1) = -2π·χ`. -/
def area (π g : K) : K := 4 * π * (g - 1)

/-- `|χ| = 2g - 2` for a genus-`g` surface (`g ≥ 1`). -/
def absChi (g : K) : K := 2 * g - 2

/-- First Betti number `b₁ = 2g`. -/
def b1 (g : K) : K := 2 * g

/-- Inverse of `area (π : K) g = 4π(g-1)` when `g1 : Kˣ` witnesses `g - 1`. -/
def areaInv [Invertible (2 : K)] (π g1 : Kˣ) : K :=
  ⅟(2 : K) ^ 2 * (↑π⁻¹ : K) * (↑g1⁻¹ : K)

/-- The gauge loop unit `1/(4π)` is the geometric ratio `|χ|/(2·Area)` on any
hyperbolic surface (`g1 : Kˣ` witnessing `g - 1`) — no QFT-correspondence input needed. -/
theorem loop_unit_eq_geometric [Invertible (2 : K)] (π g1 : Kˣ) (g : K)
    (hg1 : (g1 : K) = g - 1) :
    absChi g * (⅟(2 : K) * areaInv π g1) = ⅟(2 : K) ^ 2 * (↑π⁻¹ : K) := by
  unfold absChi areaInv
  have hg : 2 * g - 2 = 2 * (g1 : K) := by linear_combination -2 * hg1
  rw [hg]
  calc (2 * (g1 : K)) * (⅟(2 : K) * (⅟(2 : K) ^ 2 * (↑π⁻¹ : K) * (↑g1⁻¹ : K)))
      = ((2 : K) * ⅟(2 : K)) * ((g1 : K) * (↑g1⁻¹ : K)) * (⅟(2 : K) ^ 2 * (↑π⁻¹ : K)) := by ring
    _ = ⅟(2 : K) ^ 2 * (↑π⁻¹ : K) := by rw [mul_invOf_self, g1.mul_inv, one_mul, one_mul]

/-- The α_EM per-loop measure is the Gauss–Bonnet invariant `|χ|/(4·Area) = 1/(8π)`,
**genus-independent**: it holds for every `g1 : Kˣ` witnessing `g - 1`. -/
theorem measure_eq_gauss_bonnet [Invertible (2 : K)] (π g1 : Kˣ) (g : K)
    (hg1 : (g1 : K) = g - 1) :
    absChi g * (⅟(2 : K) ^ 2 * areaInv π g1) = ⅟(2 : K) ^ 3 * (↑π⁻¹ : K) := by
  unfold absChi areaInv
  have hg : 2 * g - 2 = 2 * (g1 : K) := by linear_combination -2 * hg1
  rw [hg]
  calc (2 * (g1 : K)) * (⅟(2 : K) ^ 2 * (⅟(2 : K) ^ 2 * (↑π⁻¹ : K) * (↑g1⁻¹ : K)))
      = ((2 : K) * ⅟(2 : K)) * ((g1 : K) * (↑g1⁻¹ : K)) * (⅟(2 : K) ^ 3 * (↑π⁻¹ : K)) := by ring
    _ = ⅟(2 : K) ^ 3 * (↑π⁻¹ : K) := by rw [mul_invOf_self, g1.mul_inv, one_mul, one_mul]

/-- The Betti reading `1/(π·b₁)` equals the per-loop measure `1/(8π)`
**iff `g = 4`** — the coincidence is unique to the Bring genus. -/
theorem b1_reading_coincides_iff_g4 [CharZero K] [NoZeroDivisors K] [Invertible (2 : K)]
    (π b : Kˣ) (g : K) (hb : (b : K) = b1 g) :
    (↑π⁻¹ : K) * (↑b⁻¹ : K) = ⅟(2 : K) ^ 3 * (↑π⁻¹ : K) ↔ g = 4 := by
  unfold b1 at hb
  constructor
  · intro h
    have hmul := congrArg (fun x => (π : K) * (b : K) * 8 * x) h
    try simp only at hmul
    have h8 : (8 : K) = (b : K) := by
      calc (8 : K)
          = ((π : K) * (↑π⁻¹ : K)) * ((b : K) * (↑b⁻¹ : K)) * 8 := by
              rw [π.mul_inv, b.mul_inv, one_mul, one_mul]
        _ = (π : K) * (b : K) * 8 * ((↑π⁻¹ : K) * (↑b⁻¹ : K)) := by ring
        _ = (π : K) * (b : K) * 8 * (⅟(2 : K) ^ 3 * (↑π⁻¹ : K)) := by rw [hmul]
        _ = ((π : K) * (↑π⁻¹ : K)) * (((2 : K) * ⅟(2 : K)) ^ 3) * (b : K) := by ring
        _ = (b : K) := by rw [π.mul_inv, mul_invOf_self, one_pow, one_mul, one_mul]
    rw [hb] at h8
    have hdiff : (2 : K) * (g - 4) = 0 := by linear_combination -h8
    rcases mul_eq_zero.mp hdiff with h2 | hg4
    · exact absurd h2 (by norm_num)
    · exact sub_eq_zero.mp hg4
  · rintro rfl
    have hb8 : (b : K) = 8 := by rw [hb]; ring
    have hbinv : (↑b⁻¹ : K) = ⅟(2 : K) ^ 3 := by
      calc (↑b⁻¹ : K)
          = (↑b⁻¹ : K) * (((2 : K) * ⅟(2 : K)) ^ 3) := by
              rw [mul_invOf_self, one_pow, mul_one]
        _ = ((↑b⁻¹ : K) * 8) * ⅟(2 : K) ^ 3 := by ring
        _ = ((↑b⁻¹ : K) * (b : K)) * ⅟(2 : K) ^ 3 := by rw [hb8]
        _ = ⅟(2 : K) ^ 3 := by rw [b.inv_mul, one_mul]
    rw [hbinv]
    ring

/-- Corollary: the measure is genus-independent — `|χ|/(4·Area)` takes the same
value `1/(8π)` at two distinct genera. -/
theorem measure_genus_independent [Invertible (2 : K)] (π g1 g1' : Kˣ) (g g' : K)
    (hg1 : (g1 : K) = g - 1) (hg1' : (g1' : K) = g' - 1) :
    absChi g * (⅟(2 : K) ^ 2 * areaInv π g1) =
      absChi g' * (⅟(2 : K) ^ 2 * areaInv π g1') := by
  rw [measure_eq_gauss_bonnet π g1 g hg1, measure_eq_gauss_bonnet π g1' g' hg1']

end QOU.Archimedean.EmMeasureGaussBonnet
