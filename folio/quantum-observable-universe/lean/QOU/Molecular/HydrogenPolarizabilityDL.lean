import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Rat.Defs

/-!
# Hydrogen static polarizability from the Coulomb Sturmian ladder (Dalgarno-Lewis, exact)

Atomic units, a0 = 1. With k = 1 the l = 1 Sturmian functions S_n = r e^{-r} L^3_{n-2}(2r)
satisfy (H0 - E0) S_n = (n-1) S_n / r, so the first-order equation closes on S_2, S_3 only:
S_2 = r e^{-r}, S_3 = r e^{-r}(4 - 2r). Writing the first-order radial function as
sqrt 3 (d2 S_2 + d3 S_3), matching powers of r gives the rational system below.
The moments of e^{-2r} are Gamma integrals, int r^k e^{-2r} = k!/2^(k+1).

No measured value enters; the statement is exact arithmetic over the rationals.
Scope (a) of bean qou-zf5a. Preregistration: docs/audits/diatomic/2026-12-19-hydrogen-dipole-polarizability-preregistration.md.
-/

namespace QOU.Molecular.HydrogenPolarizabilityDL

/-- Moment of e^{-2r}: int_0^inf r^k e^{-2r} dr = k! / 2^(k+1). -/
def moment (k : ℕ) : ℚ := (Nat.factorial k : ℚ) / 2 ^ (k + 1)

/-- Coefficient of r in the matched equation: d2 + 8 d3 = 0. -/
def eqR (d2 d3 : ℚ) : Prop := d2 + 8 * d3 = 0
/-- Coefficient of r^2: -12 d3 = -2 (the right side -2 r^2 e^{-r}/sqrt 3, with the sqrt 3 absorbed). -/
def eqR2 (d3 : ℚ) : Prop := 12 * d3 = 2

/-- The two-unknown system has exactly one solution. -/
theorem system_unique (d2 d3 : ℚ) (h1 : eqR d2 d3) (h2 : eqR2 d3) :
    d2 = -4 / 3 ∧ d3 = 1 / 6 := by
  unfold eqR eqR2 at *
  constructor <;> linarith

/-- Second-order energy E2 = 2 int r^4 e^{-2r} ((d2 + 4 d3) - 2 d3 r) dr. -/
def secondOrder (d2 d3 : ℚ) : ℚ :=
  2 * ((d2 + 4 * d3) * moment 4 - 2 * d3 * moment 5)

/-- Static polarizability alpha = -2 E2. -/
def alpha (d2 d3 : ℚ) : ℚ := -2 * secondOrder d2 d3

/-- The exact hydrogen static polarizability, 9/2 a0^3, from the closed two-term system. -/
theorem alpha_eq_nine_halves (d2 d3 : ℚ) (h1 : eqR d2 d3) (h2 : eqR2 d3) :
    alpha d2 d3 = 9 / 2 := by
  obtain ⟨hd2, hd3⟩ := system_unique d2 d3 h1 h2
  subst hd2; subst hd3
  unfold alpha secondOrder moment
  norm_num [Nat.factorial]

end QOU.Molecular.HydrogenPolarizabilityDL
