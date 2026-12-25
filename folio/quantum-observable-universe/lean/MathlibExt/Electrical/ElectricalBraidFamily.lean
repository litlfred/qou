import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module

/-!
# The electrical braid family and Ohm's law as a local Yang–Baxter operator

* `electrical_braid_deformed`: Lam–Pylyavskyy (arXiv:1103.3475, Remark 4.1). If `e² = f² = 0`,
  `efe = t e`, `fef = t f`, then
  `(1 + a e)(1 + b f)(1 + c e) = (1 + (bc/S) f)(1 + S e)(1 + (ab/S) f)` with `S = a + c + t abc`.
  `t = 0` is Lusztig's relation of total positivity, `t = 1` the electrical relation.
* `ohm_local_yang_baxter`: Gorbounov–Talalaev (arXiv:1905.03522, Theorem 3.6). The Ohm-law
  operator `φ(r) = [[r, 1 + r], [1 - r, -r]]` solves the local Yang–Baxter equation
  `φ₁₂(x₁) φ₁₃(x₂) φ₂₃(x₃) = φ₂₃(x₃') φ₁₃(x₂') φ₁₂(x₁')` with `x₂' = x₁ + x₃ - x₁x₂x₃`
  (the same family at `t = -1`).

Over any commutative ring; the one division is by a unit `S`.
-/

namespace MathlibExt.Electrical.BraidFamily

/-- Lam–Pylyavskyy, Remark 4.1: the one-parameter family joining Lusztig's relation (`t = 0`)
to the electrical braid relation (`t = 1`, their Theorem 4.1 (3)).
Ref: [lam-pylyavskyy2015] Rem. 4.1, p. 7. Cited result: arxiv-1103.3475v3#remark:4.1 (part; missing:
the family outside this nilpotent realisation) -/
theorem electrical_braid_deformed {k A : Type*} [CommRing k] [Ring A] [Algebra k A]
    (e f : A) (t : k) (he : e * e = 0) (hf : f * f = 0)
    (hefe : e * f * e = t • e) (hfef : f * e * f = t • f)
    (a b c Si : k) (hS : (a + c + t * a * b * c) * Si = 1) :
    (1 + a • e) * (1 + b • f) * (1 + c • e)
      = (1 + (b * c * Si) • f) * (1 + (a + c + t * a * b * c) • e) * (1 + (a * b * Si) • f) := by
  have h1 : e * (f * e) = t • e := by rw [← mul_assoc, hefe]
  have h2 : f * (e * f) = t • f := by rw [← mul_assoc, hfef]
  set S := a + c + t * a * b * c with hSdef
  have L : (1 + a • e) * (1 + b • f) * (1 + c • e)
      = 1 + S • e + b • f + (a * b) • (e * f) + (b * c) • (f * e) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, mul_assoc, he,
      h1, smul_zero, add_zero, smul_smul, hSdef]
    module
  have R : (1 + (b * c * Si) • f) * (1 + S • e) * (1 + (a * b * Si) • f)
      = 1 + S • e + (b * c * Si + a * b * Si + t * (b * c * Si * S * (a * b * Si))) • f
        + (S * (a * b * Si)) • (e * f) + (b * c * Si * S) • (f * e) := by
    simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, mul_assoc, hf,
      h2, smul_zero, add_zero, smul_smul]
    module
  have e1 : b * c * Si * S = b * c := by linear_combination b * c * hS
  have e2 : S * (a * b * Si) = a * b := by linear_combination a * b * hS
  have e3 : b * c * Si + a * b * Si + t * (b * c * Si * S * (a * b * Si)) = b := by
    linear_combination (t * a * b * Si * b * c + b) * hS - (b * Si) * hSdef
  rw [L, R, e3, e1, e2]

section Ohm

variable {R : Type*} [CommRing R]

/-- Ohm-law operator `φ(r)(x, y) = (r x + (1 + r) y, (1 - r) x - r y)`, acting on the
coordinates `i, j` of a triple and fixing the third. -/
def phi12 (r : R) (v : R × R × R) : R × R × R :=
  (r * v.1 + (1 + r) * v.2.1, (1 - r) * v.1 - r * v.2.1, v.2.2)

def phi13 (r : R) (v : R × R × R) : R × R × R :=
  (r * v.1 + (1 + r) * v.2.2, v.2.1, (1 - r) * v.1 - r * v.2.2)

def phi23 (r : R) (v : R × R × R) : R × R × R :=
  (v.1, r * v.2.1 + (1 + r) * v.2.2, (1 - r) * v.2.1 - r * v.2.2)

/-- Gorbounov–Talalaev, Theorem 3.6: the Ohm-law operator solves the local Yang–Baxter
equation `φ₁₂(x₁) φ₁₃(x₂) φ₂₃(x₃) = φ₂₃(x₃') φ₁₃(x₂') φ₁₂(x₁')`, with `x₂' = x₁ + x₃ - x₁x₂x₃`
a unit, `x₁' = x₁x₂/x₂'`, `x₃' = x₃x₂/x₂'`.
Ref: [gorbounov-talalaev2019] Thm. 3.6, p. 11. Cited result: arxiv-1905.03522v1#theorem:3.6 -/
theorem ohm_local_yang_baxter (x1 x2 x3 Si : R) (hS : (x1 + x3 - x1 * x2 * x3) * Si = 1)
    (v : R × R × R) :
    phi12 x1 (phi13 x2 (phi23 x3 v))
      = phi23 (x3 * x2 * Si) (phi13 (x1 + x3 - x1 * x2 * x3) (phi12 (x1 * x2 * Si) v)) := by
  obtain ⟨a, b, c⟩ := v
  simp only [phi12, phi13, phi23, Prod.mk.injEq]
  refine ⟨?_, ?_, ?_⟩ <;> grind

end Ohm

end MathlibExt.Electrical.BraidFamily
