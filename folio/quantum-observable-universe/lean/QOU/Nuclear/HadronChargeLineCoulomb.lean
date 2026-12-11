import QOU.Nuclear.WeylSymmetricPairNotCoulomb

/-!
# Algebraic Hadron Charge-Line Braiding & Monodromy

Generic `[Field K]` core of `QOU.QBeta.HadronChargeLineCoulomb`:

* `lineBraid_ybe`: `U(1)` line braiding `t^{Q Q'}` satisfies the Yang–Baxter equation for every `t`.
* `monodromy_eq`: double braiding multiplies by `t^{2 Q Q'}`.
* `chargeOf`: block charge `Q = n − 1` from `u`-strand count `n`.

The `Real.log` Coulomb pair-energy specialization (`emEnergy`, `log_monodromy`,
`em_coulombOnNucleons`, `total_pp_sub_nn`, `split_ne_zero_iff`) lives in
`QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal` (`epic qou-dk7p`).
-/

set_option autoImplicit false

namespace QOU.QBeta.HadronChargeLineCoulomb

section Generic

variable {K : Type*} [Field K]

/-- Phase of the U(1) line braiding between charges `Q`, `Q'`. -/
def linePhase (t : K) (Q Q' : ℤ) : K := t ^ (Q * Q')

/-- Yang–Baxter for three hadron lines: both orders give the same total phase. -/
theorem lineBraid_ybe (t : K) (Q₁ Q₂ Q₃ : ℤ) :
    linePhase t Q₁ Q₂ * linePhase t Q₁ Q₃ * linePhase t Q₂ Q₃
      = linePhase t Q₂ Q₃ * linePhase t Q₁ Q₃ * linePhase t Q₁ Q₂ := by
  unfold linePhase; ring

/-- Double braiding (monodromy) of two hadron lines. -/
def monodromy (t : K) (Q Q' : ℤ) : K := linePhase t Q Q' * linePhase t Q' Q

theorem monodromy_eq (t : K) (ht : t ≠ 0) (Q Q' : ℤ) :
    monodromy t Q Q' = t ^ (2 * Q * Q') := by
  unfold monodromy linePhase
  rw [← zpow_add₀ ht]; ring_nf

end Generic

/-- Block charge from the number of `u` strands. -/
def chargeOf (n : ℕ) : ℤ := (n : ℤ) - 1

end QOU.QBeta.HadronChargeLineCoulomb
