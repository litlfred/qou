import Mathlib.Tactic

/-!
# QOU.MassTheory.NucleonColourCyclotomic

The colour recurrence of the nucleon word (ledger row U-qJ). The production nucleon
`G = (σ₀σ₁⁻¹)³` closes to the Borromean rings, and its colour-`k` trace is Habiro's closed
formula (a cited published theorem, not proved here; checked against the production fusion
engine to relative `1e-40` for `k = 1..20` by `computations/probes/mtower/uqj_borromean_habiro_probe.py`):

  `J_k(G) = Σ_{i=0}^{k} (−1)^i h^{4i} ([k+i+1]!/[k−i]!)³ ([i]!)² / ([2i+1]!)²`,  `h = q − q⁻¹`.

Each factor pair `{k+1+j}{k+1−j}`, `{n} = qⁿ − q⁻ⁿ`, is `x_k − y_j` with
`x_k = q^{2(k+1)} + q^{−2(k+1)}` and `y_j = q^{2j} + q^{−2j}` (`brace_pair`). So, divided by
`[k+1]³`, the formula is a polynomial in the single colour variable `x_k`, written in the basis
`∏_{j ≤ i} (x − y_j)`: the Askey–Wilson basis `(a z, a/z; q²)_i` with `z = q^{2(k+1)}`, `a = q²`
(`habiro_basis_eq_aw`). The recurrence in `k` is therefore of Askey–Wilson / q-Racah type, the top
of the q-Askey scheme, and not little q-Jacobi or q-Bessel type. Everything is stated over a
commutative ring with `q` a unit; no fractions.

-- Ref: [habiro2000] K. Habiro, On the colored Jones polynomials of some simple links,
--   RIMS Kôkyûroku 1172 (2000) 34–43.
-- Ref: [askey-wilson1985] R. Askey, J. Wilson, Some basic hypergeometric orthogonal polynomials
--   that generalize Jacobi polynomials, Mem. AMS 54 (1985), no. 319.
-/

namespace QOU.MassTheory.NucleonColourCyclotomic

variable {R : Type*} [CommRing R] (u v : Rˣ)

/-- `{n} = qⁿ − q⁻ⁿ` for a unit `q`, at an integer exponent. -/
def brace (q : Rˣ) (n : ℤ) : R := ((q ^ n : Rˣ) : R) - ((q ^ (-n) : Rˣ) : R)

/-- The symmetric colour variable `q^{2n} + q^{−2n}`. -/
def sym (q : Rˣ) (n : ℤ) : R := ((q ^ (2 * n) : Rˣ) : R) + ((q ^ (-(2 * n)) : Rˣ) : R)

/-- **The factor pair**: `{a + j}{a − j} = (q^{2a} + q^{−2a}) − (q^{2j} + q^{−2j})`. -/
theorem brace_pair (q : Rˣ) (a j : ℤ) :
    brace q (a + j) * brace q (a - j) = sym q a - sym q j := by
  simp only [brace, sym]
  have e : ∀ m n : ℤ, ((q ^ m : Rˣ) : R) * ((q ^ n : Rˣ) : R) = ((q ^ (m + n) : Rˣ) : R) := by
    intro m n; rw [← Units.val_mul, ← zpow_add]
  rw [sub_mul, mul_sub, mul_sub, e, e, e, e]
  have h1 : a + j + (a - j) = 2 * a := by ring
  have h2 : a + j + -(a - j) = 2 * j := by ring
  have h3 : -(a + j) + (a - j) = -(2 * j) := by ring
  have h4 : -(a + j) + -(a - j) = -(2 * a) := by ring
  rw [h1, h2, h3, h4]; ring

/-- The Habiro product `∏_{j=1}^{i} (x − y_j)` at `x = sym q a`. -/
def habiroBasis (q : Rˣ) (a : ℤ) (i : ℕ) : R :=
  ∏ j ∈ Finset.range i, (sym q a - sym q ((j : ℤ) + 1))

/-- The Habiro product is the product of the brace pairs. -/
theorem habiroBasis_eq_braces (q : Rˣ) (a : ℤ) (i : ℕ) :
    habiroBasis q a i = ∏ j ∈ Finset.range i, (brace q (a + ((j : ℤ) + 1)) * brace q (a - ((j : ℤ) + 1))) := by
  simp only [habiroBasis, brace_pair]

/-- One factor in Askey–Wilson form: `x − y_j = −q^{−2j}·(1 − a z q^{2(j−1)})(1 − a z⁻¹ q^{2(j−1)})`
with `z = q^{2a}`, `a = q²`, i.e. `(1 − q^{2(a+j)})(1 − q^{2(j−a)}) = −q^{2j}(x − y_j)`. -/
theorem habiro_basis_eq_aw (q : Rˣ) (a j : ℤ) :
    (1 - ((q ^ (2 * (a + j)) : Rˣ) : R)) * (1 - ((q ^ (2 * (j - a)) : Rˣ) : R))
      = -((q ^ (2 * j) : Rˣ) : R) * (sym q a - sym q j) := by
  simp only [sym]
  have e : ∀ m n : ℤ, ((q ^ m : Rˣ) : R) * ((q ^ n : Rˣ) : R) = ((q ^ (m + n) : Rˣ) : R) := by
    intro m n; rw [← Units.val_mul, ← zpow_add]
  have hXY := e (2 * (a + j)) (2 * (j - a))
  have r1 := e (2 * j) (2 * a)
  have r2 := e (2 * j) (-(2 * a))
  have r3 := e (2 * j) (2 * j)
  have r4 := e (2 * j) (-(2 * j))
  rw [show 2 * (a + j) + 2 * (j - a) = 4 * j by ring] at hXY
  rw [show 2 * j + 2 * a = 2 * (a + j) by ring] at r1
  rw [show 2 * j + -(2 * a) = 2 * (j - a) by ring] at r2
  rw [show 2 * j + 2 * j = 4 * j by ring] at r3
  rw [show 2 * j + -(2 * j) = 0 by ring, zpow_zero, Units.val_one] at r4
  linear_combination hXY + r1 + r2 - r3 - r4

end QOU.MassTheory.NucleonColourCyclotomic
