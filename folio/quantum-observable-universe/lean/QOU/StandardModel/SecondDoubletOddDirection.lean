import QOU.StandardModel.HiggsFrobeniusNakayama

/-!
# A mirror-odd neutral direction for a second doublet (rank-2 model)

Preregistered in `docs/audits/2026-12-13-higgs-braided-properties.md` (tests D1–D3).

Furey–Hughes (arXiv:2210.10126) obtain the left-right Higgs as a bidoublet, a complex
`2 × 2` element with no reality condition: two SM doublets. In the braided language the
reality condition is the mirror `q ↔ qi`, and the mirror-odd scalar `h = q - qi` stands where
`i` stands classically. This file records what that reading gives in `End(V)`.

* `odd_fixed`, `odd_counit` (D1): `h · 1` is fixed by the Nakayama twist (neutral) and has
  counit value `q² - qi²`.
* `odd_counit_mirror`, `unit_counit_mirror` (D1): under `q ↔ qi` that value changes sign,
  while the unit's value `[2]` does not.
* `odd_sq` (D2): `(h · 1)² = (d² - 4) · 1`, `d = -(q + qi)`.
* `paired_preserved_iff`, `paired_not_preserved_real` (D3): the twist preserves a paired
  reality condition `c = -λ b̄` on the charged entries iff `q² = (q̄ᵢ)²`; for real `q`
  (`q̄ᵢ = qi`) with `q⁴ ≠ 1` it does not. So the twist alone does not supply a second doublet.

Ring-first, no division, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SecondDoubletOddDirection

open QOU.StandardModel.HiggsFrobeniusNakayama

variable {R : Type*} [CommRing R]

/-- The candidate CP-odd neutral direction `h · 1`. -/
def oddUnit (q qi : R) : E2 R := E2.diag (q - qi) (q - qi)

/-- D1: `h · 1` is fixed by the Nakayama twist. -/
theorem odd_fixed (q qi : R) (hq : q * qi = 1) : nu q qi (oddUnit q qi) = oddUnit q qi := by
  ext
  · exact nakayama_00 q qi hq _
  · rw [nakayama_01]; simp [oddUnit, E2.diag]
  · rw [nakayama_10]; simp [oddUnit, E2.diag]
  · exact nakayama_11 q qi hq _

/-- D1: the counit of `h · 1` is `q² - qi²`. -/
theorem odd_counit (q qi : R) : tau q qi (oddUnit q qi) = q ^ 2 - qi ^ 2 := by
  simp only [tau, oddUnit, E2.diag]; ring

/-- D1: the mirror `q ↔ qi` negates the counit of `h · 1`. -/
theorem odd_counit_mirror (q qi : R) :
    tau qi q (oddUnit qi q) = -tau q qi (oddUnit q qi) := by
  rw [odd_counit, odd_counit]; ring

/-- D1: the mirror fixes the counit of the unit. -/
theorem unit_counit_mirror (q qi : R) : tau qi q E2.one = tau q qi E2.one := by
  rw [counit_one, counit_one]; ring

/-- D2: `(h · 1)² = (d² - 4) · 1`. -/
theorem odd_sq (q qi : R) (hq : q * qi = 1) :
    E2.mul (oddUnit q qi) (oddUnit q qi)
      = E2.diag ((-(q + qi)) ^ 2 - 4) ((-(q + qi)) ^ 2 - 4) := by
  ext <;> simp only [E2.mul, oddUnit, E2.diag] <;> first | linear_combination (-4 : R) * hq | ring

/-- D3: with `bqi` standing for the conjugate of `qi`, the twist (`b ↦ qi² b`, `c ↦ q² c`)
    preserves `c = -λ b̄` on an element with `λ b̄ ≠ 0` iff `q² = bqi²`. -/
theorem paired_preserved_iff [IsDomain R] (q bqi lam bb : R) (h0 : lam * bb ≠ 0) :
    q ^ 2 * (-(lam * bb)) = -(lam * (bqi ^ 2 * bb)) ↔ q ^ 2 = bqi ^ 2 := by
  constructor
  · intro h
    have : (q ^ 2 - bqi ^ 2) * (lam * bb) = 0 := by linear_combination -h
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h0)
  · intro h; rw [h]; ring

/-- D3, real case: if the conjugate of `qi` is `qi` itself and `q⁴ ≠ 1`, the paired condition
    is not preserved. -/
theorem paired_not_preserved_real (q qi : R) (hq : q * qi = 1) (hgen : q ^ 4 ≠ 1) :
    q ^ 2 ≠ qi ^ 2 := by
  intro h
  apply hgen
  calc q ^ 4 = q ^ 2 * q ^ 2 := by ring
    _ = q ^ 2 * qi ^ 2 := by rw [h]
    _ = (q * qi) ^ 2 := by ring
    _ = 1 := by rw [hq, one_pow]

/-- D3, unit circle: if the conjugate of `qi` is `q`, the twisted pair still satisfies the
    paired condition, for every `λ` and `b̄`. -/
theorem paired_preserved_circle (q lam bb : R) :
    q ^ 2 * (-(lam * bb)) = -(lam * (q ^ 2 * bb)) := by ring

end QOU.StandardModel.SecondDoubletOddDirection
