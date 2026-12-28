/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.Near
import MathlibExt.QuantumDilogLemmas
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Nat.Factorial.DoubleFactorial
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.NumberTheory.LegendreSymbol.Basic

/-!
# The coloured Jones polynomial and the trivial connection contribution

The data of Rozansky's paper on Witten's invariants of rational homology spheres at prime values of
`K`. The structure `ColouredJones` holds the coloured Jones polynomial of an algebraically split
link, together with its expansion in powers of `h = iπ/K`, which the paper takes from earlier work.
`loopSeries` is the right side of (1.27), the formal Gaussian integral over the colours. The
series `halfLog` and `expSubOne` are the substitutions (1.22) and (1.21).
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt
open scoped LaurentPolynomial Nat

/-- The exponential series `e^{c h}`, as a unit of the ring of power series in `h`. -/
noncomputable def expU (c : ℚ) : ℚ⟦X⟧ˣ where
  val := rescale c (exp ℚ)
  inv := rescale (-c) (exp ℚ)
  val_inv := by rw [exp_mul_exp_eq_exp_add, add_neg_cancel, rescale_zero]; simp
  inv_val := by rw [exp_mul_exp_eq_exp_add, neg_add_cancel, rescale_zero]; simp

/-- The value of a Laurent polynomial in `q` at `q = e^{2h}`, a power series in `h = iπ/K`. -/
noncomputable def atExp : ℤ[T;T⁻¹] →+* ℚ⟦X⟧ :=
  LaurentPolynomial.eval₂ (Int.castRingHom ℚ⟦X⟧) (expU 2)

variable (ι : Type*) [Fintype ι] [DecidableEq ι]

/-- The unframed coloured Jones polynomial of an algebraically split link with components `ι`,
at odd colours `α_j = 2 β_j + 1`, with the properties that the source uses: the expansion
(1.24)–(1.26) in powers of `h = iπ/K` (Proposition 1.2 of the source, quoted there from earlier
work), oddness in every colour, and periodicity at the roots of unity of odd prime order. -/
structure ColouredJones where
  /-- The Laurent polynomial in `q` at the colours `2 β_j + 1`. -/
  J : (ι → ℤ) → ℤ[T;T⁻¹]
  /-- The coefficient of `∏ α_j ^ (2 m_j) h ^ n` in the expansion of `J / ∏ α_j`. -/
  D : (ι → ℕ) → ℕ → ℚ
  /-- (1.26): `m_i ≤ n - ∑ m_j`. -/
  bound : ∀ m n, D m n ≠ 0 → ∀ i, m i + ∑ j, m j ≤ n
  /-- The value at `q = 1` is the product of the colours. -/
  norm : D 0 0 = 1
  /-- (1.24), (1.25). -/
  expansion : ∀ β n, coeff n (atExp (J β)) =
    ∑ m ∈ Fintype.piFinset fun _ => range (n + 1), D m n * ∏ j, (2 * (β j : ℚ) + 1) ^ (2 * m j + 1)
  /-- `J` changes sign under `α_i ↦ -α_i`. -/
  odd : ∀ β i, J (Function.update β i (-β i - 1)) = -J β
  /-- At a root of unity of odd prime order `K`, `J` has period `2 K` in every colour. -/
  periodic : ∀ K : ℕ, K.Prime → K ≠ 2 → ∀ β i, ∃ g : ℤ[T;T⁻¹],
    J (Function.update β i (β i + K)) - J β = g * Polynomial.toLaurent (Polynomial.cyclotomic K ℤ)

variable {ι}

/-- `h ^ m` times the normalised Gaussian moment of `(α + 1/f) ^ (2 m + 1)` with respect to
`e^{f h α²/2}`. The moments are `⟨α ^ (2 r)⟩ = (2 r - 1)‼ (-1/(f h)) ^ r`, and zero in odd
degree. -/
noncomputable def shiftedMoment (f : ℤ) (m : ℕ) : ℚ⟦X⟧ :=
  ∑ r ∈ range (m + 1), C (((2 * m + 1).choose (2 * r) * (2 * r - 1)‼ : ℚ) *
    (-(f : ℚ)⁻¹) ^ r * (f : ℚ)⁻¹ ^ (2 * m + 1 - 2 * r)) * X ^ (m - r)

/-- The Gaussian integral of (1.27), computed monomial by monomial: the sum over `m` and `n` of
`D m n h ^ n ∏ ⟨(α_j + 1/f_j) ^ (2 m_j + 1)⟩`. Only `m_j ≤ i` contribute to the coefficient of
`h ^ i`. -/
noncomputable def gaussianIntegral (L : ColouredJones ι) (f : ι → ℤ) : ℚ⟦X⟧ :=
  PowerSeries.mk fun i => ∑ m ∈ Fintype.piFinset fun _ => range (i + 1),
    coeff i ((PowerSeries.mk fun n => L.D m (n + ∑ j, m j)) * ∏ j, shiftedMoment (f j) (m j))

/-- The right side of (1.27), a power series in `h = iπ/K`: the phases and the factor
`|∏ f_j| ^ (3/2)` combine with the normalisation of the Gaussian integral to
`∏ f_j e^{(3 sign f_j - f_j - 1/f_j) h / 2}`. -/
noncomputable def loopSeries (L : ColouredJones ι) (f : ι → ℤ) : ℚ⟦X⟧ :=
  (∏ j, C (f j : ℚ) * rescale ((3 * (f j).sign - f j - (f j : ℚ)⁻¹) / 2) (exp ℚ)) *
    gaussianIntegral L f

/-- The series `log (1 + x) / 2`, which is `h = iπ/K` for `x = q - 1`; see (1.22). -/
noncomputable def halfLog : ℚ⟦X⟧ := C (1 / 2 : ℚ) * QuantumDilog.logOneAdd ℚ

/-- The series `e^{2h} - 1`, which is `x = q - 1` for `h = iπ/K`; see (1.21). -/
noncomputable def expSubOne : ℚ⟦X⟧ := rescale 2 (exp ℚ) - 1

theorem ord_halfLog : QuantumDilog.Ord 1 halfLog := fun m hm => by
  rw [halfLog, coeff_C_mul, QuantumDilog.ord_logOneAdd ℚ m hm, mul_zero]

theorem ord_expSubOne : QuantumDilog.Ord 1 expSubOne := fun m hm => by
  obtain rfl : m = 0 := by omega
  rw [expSubOne, map_sub, coeff_rescale, coeff_exp]; simp

theorem ev_rescale {x : ℚ⟦X⟧} (c : ℚ) (g : ℚ⟦X⟧) :
    QuantumDilog.ev x (rescale c g) = QuantumDilog.ev (C c * x) g := by
  ext n
  rw [QuantumDilog.ev, QuantumDilog.ev, coeff_mk, coeff_mk]
  refine congrArg _ (sum_congr rfl fun k _ => ?_)
  rw [coeff_rescale, mul_pow, ← map_pow, smul_eq_C_mul, smul_eq_C_mul, map_mul]; ring

/-- `e^{2h} = 1 + x`. -/
theorem ev_halfLog_exp : QuantumDilog.ev halfLog (rescale 2 (exp ℚ)) = 1 + X := by
  rw [ev_rescale, halfLog, ← mul_assoc, ← map_mul, show (2 : ℚ) * (1 / 2) = 1 by norm_num, map_one,
    one_mul, QuantumDilog.ev_logOneAdd_exp]

theorem ev_halfLog_expSubOne : QuantumDilog.ev halfLog expSubOne = X := by
  rw [expSubOne, QuantumDilog.ev_sub, ev_halfLog_exp, QuantumDilog.ev_one, add_sub_cancel_left]

/-- The two substitutions (1.21) and (1.22) are inverse to each other. -/
theorem ev_expSubOne_halfLog : QuantumDilog.ev expSubOne halfLog = X := by
  have h1 : QuantumDilog.ev (QuantumDilog.ev expSubOne halfLog) (rescale 2 (exp ℚ)) =
      QuantumDilog.ev X (rescale 2 (exp ℚ)) := by
    rw [QuantumDilog.ev_ev ord_expSubOne (ord_halfLog 0 one_pos), ev_halfLog_exp,
      QuantumDilog.ev_add, QuantumDilog.ev_one, QuantumDilog.ev_X ord_expSubOne,
      QuantumDilog.ev_X_left, expSubOne]
    ring
  refine QuantumDilog.ev_injective ?_ (QuantumDilog.ord_ev _ (ord_halfLog 0 one_pos)) ?_ h1
  · rw [coeff_rescale, coeff_exp]; simp
  · intro m hm
    obtain rfl : m = 0 := by omega
    exact coeff_zero_X

end BraidKnotOctonion.RozanskyOhtsuki
