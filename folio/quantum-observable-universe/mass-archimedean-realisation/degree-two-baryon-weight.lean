import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical


/-!
# Degree-2 Baryon Weight β₂ = -2[3]_q

The coefficient of Φ₂ in the mass formula comes from the
quantum 3-integer, encoding the 3-quark baryon structure.

-- Ref: [leitner2026] prop:degree-two-baryon-weight
-/

namespace QOU.BaryonWeight

/-- Quantum n-integer [n]_q = (q^n - q^{-n}) / (q - q^{-1}). -/
-- Consolidated onto the canonical q-integer (bean `qou-qint`): this was a
-- verbatim duplicate of `QOU.QInteger.qIntBal`.  Kept as a local `abbrev` so
-- every call site and proof below is unchanged, while the DEFINITION now has a
-- single home.  See QOU/MathlibExt/QIntegerCanonical.lean.
noncomputable abbrev qInt (q : ℝ) (n : ℕ) : ℝ := QOU.QInteger.qIntBal q n

/-- `[3]_q = q² + 1 + q⁻²` away from the singular locus. Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows");
    its value near `3.044` at the substrate is prose. -/
theorem qInt3_approx (q : ℝ) (hq : q ≠ 0) (h : q - q⁻¹ ≠ 0) :
    qInt q 3 = q ^ 2 + 1 + q⁻¹ ^ 2 := by
  unfold qInt
  exact QOU.QInteger.qIntBal_three q hq h

/-- β₂ = -2[3]_q arises from the baryon quantum number:
    3 color channels produce C(3,2) = 3 pairwise products,
    q-deformed to [3]_q. Factor -2 from pn doubling and
    alternating channel sign. -/
noncomputable def beta2 (q : ℝ) : ℝ := -2 * qInt q 3

/-- `β₂ = −2(q² + 1 + q⁻²)` away from the singular locus. Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows");
    its value near `−6.087` at the substrate is prose. The decimal check at `q = 1.10998`
    is archived in fsh-guts `retired-lean/q0-decimal-literals-2026-12-11/`. -/
theorem beta2_approx (q : ℝ) (hq : q ≠ 0) (h : q - q⁻¹ ≠ 0) :
    beta2 q = -2 * (q ^ 2 + 1 + q⁻¹ ^ 2) := by
  unfold beta2
  rw [qInt3_approx q hq h]

end QOU.BaryonWeight
