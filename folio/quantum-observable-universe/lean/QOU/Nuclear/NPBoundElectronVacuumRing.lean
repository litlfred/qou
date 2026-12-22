import Mathlib.Tactic

/-!
# Bound electron on the nucleon: vacuum-ring split of the linking ratios (2026-12-18)

Algebraic content of the bound-electron probe (audit
`docs/audits/2026-12-18-np-bound-electron-vacuum-ring.md`). The Markov (K-density) ratios
`r(q) = Ω(V³·w)/Ω(V³)` for an electron strand coupled to the Borromean nucleon `V³` were computed by
the probe (exact sympy); this file proves the algebraic structure of those closed forms over any
commutative ring with `q` invertible (`q * i = 1`), with `δ = q + i` the vacuum-ring generator `[2]`.
Mathlib-only, ring-first (no `Field`, no division, no ℝ). No measured value.

* `clasp_split`: the γγ clasp ratio `(q⁴+1)/(q²+1)` is `q · (δ²−2)/δ`: framing `q¹` times a
  vacuum-ring element (division-free form).
* `loopA_vacuum`, `loopB_vacuum`: the palindromic factors of the Hopf-loop ratio are `q⁶·A'(δ)` and
  `q⁶·B'(δ)`, so the loop ratio `q²(q⁴+1)A/((q²+1)B)` is `q³ · (δ²−2)/δ · A'(δ)/B'(δ)`.
* `tau_split`: the electron weight `τ_e = q³(q⁴+1)/(q²+1)²` is `q³ · (δ²−2)/δ²`.
* `vacuum_parts_at_two`: at the classical point `δ = 2` the coupling vacuum parts are `1`
  (`A'(2) = B'(2) = −4`, `(2²−2)/2 = 1`) and the electron vacuum part is `1/2` (`2·(2²−2) = 2²`).
  This `1/2` is the source of `ln 2` in the corpus log unit.
* `clasp_jet`, `loop_jet`, `tau_jet`: first-order jets at `q = 1`,
  `N − (1 + L(q−1))·D = (q−1)²·M`, with `L = 1` (clasp), `3` (Hopf loop round the nucleon) and `3`
  (the electron, for `2τ_e`): the log-derivative at `q = 1` is the linking number.
-/

namespace QOU.Nuclear.NPBoundElectronVacuumRing

variable {R : Type*} [CommRing R]

/-- Vacuum part `A'(δ)` of the loop numerator. -/
def Ad (δ : R) : R := δ ^ 6 - 10 * δ ^ 4 + 28 * δ ^ 2 - 20

/-- Vacuum part `B'(δ)` of the loop denominator. -/
def Bd (δ : R) : R := δ ^ 6 - 9 * δ ^ 4 + 23 * δ ^ 2 - 16

/-- Loop numerator factor `A(q)`. -/
def A (q : R) : R := q ^ 12 - 4 * q ^ 10 + 3 * q ^ 8 - 4 * q ^ 6 + 3 * q ^ 4 - 4 * q ^ 2 + 1

/-- Loop denominator factor `B(q)`. -/
def B (q : R) : R := q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1

theorem clasp_split (q i : R) (hqi : q * i = 1) :
    (q ^ 4 + 1) * (q + i) = q * ((q + i) ^ 2 - 2) * (q ^ 2 + 1) := by
  linear_combination (-i*q^2 - i - q^3 - 3*q) * hqi

theorem loopA_vacuum (q i : R) (hqi : q * i = 1) : q ^ 6 * Ad (q + i) = A q := by
  unfold Ad A
  linear_combination (i^5*q^5 + 6*i^4*q^6 + i^4*q^4 + 15*i^3*q^7 - 4*i^3*q^5 + i^3*q^3 + 20*i^2*q^8 - 25*i^2*q^6 - 4*i^2*q^4 + i^2*q^2 + 15*i*q^9 - 40*i*q^7 + 3*i*q^5 - 4*i*q^3 + i*q + 6*q^10 - 25*q^8 + 16*q^6 + 3*q^4 - 4*q^2 + 1) * hqi

theorem loopB_vacuum (q i : R) (hqi : q * i = 1) : q ^ 6 * Bd (q + i) = B q := by
  unfold Bd B
  linear_combination (i^5*q^5 + 6*i^4*q^6 + i^4*q^4 + 15*i^3*q^7 - 3*i^3*q^5 + i^3*q^3 + 20*i^2*q^8 - 21*i^2*q^6 - 3*i^2*q^4 + i^2*q^2 + 15*i*q^9 - 34*i*q^7 + 2*i*q^5 - 3*i*q^3 + i*q + 6*q^10 - 21*q^8 + 12*q^6 + 2*q^4 - 3*q^2 + 1) * hqi

theorem tau_split (q i : R) (hqi : q * i = 1) :
    (q ^ 4 + 1) * (q + i) ^ 2 = ((q + i) ^ 2 - 2) * (q ^ 2 + 1) ^ 2 := by
  linear_combination (-2*i*q - 4*q^2 - 2) * hqi

theorem vacuum_parts_at_two :
    ((2 : ℤ) ^ 2 - 2 = 2) ∧ Ad (2 : ℤ) = -4 ∧ Bd (2 : ℤ) = -4 ∧ 2 * ((2 : ℤ) ^ 2 - 2) = 2 ^ 2 := by
  refine ⟨by norm_num, by norm_num [Ad], by norm_num [Bd], by norm_num⟩

theorem clasp_jet (q : R) :
    (q ^ 4 + 1) - (1 + 1 * (q - 1)) * (q ^ 2 + 1) = (q - 1) ^ 2 * (q ^ 2 + q + 1) := by ring

theorem tau_jet (q : R) :
    2 * q ^ 3 * (q ^ 4 + 1) - (1 + 3 * (q - 1)) * (q ^ 2 + 1) ^ 2
      = (q - 1) ^ 2 * (2 * q ^ 5 + 4 * q ^ 4 + 3 * q ^ 3 + 4 * q ^ 2 + q + 2) := by ring

theorem loop_jet (q : R) :
    q ^ 2 * (q ^ 4 + 1) * A q - (1 + 3 * (q - 1)) * ((q ^ 2 + 1) * B q)
      = (q - 1) ^ 2 * (q ^ 16 + 2 * q ^ 15 - q ^ 14 - 7 * q ^ 13 - 7 * q ^ 12 - q ^ 11
          - 7 * q ^ 10 - 10 * q ^ 9 - 9 * q ^ 8 - 2 * q ^ 7 - 7 * q ^ 6 - 6 * q ^ 5 - 5 * q ^ 4
          - q ^ 3 - 3 * q ^ 2 + q + 2) := by
  unfold A B; ring

end QOU.Nuclear.NPBoundElectronVacuumRing
