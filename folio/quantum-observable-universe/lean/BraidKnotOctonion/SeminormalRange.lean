import BraidKnotOctonion.SeminormalSimpleSpectrum
import HeckeTemperleyLieb.DiagonalSeparation

/-!
# QOU.SchurWeyl.SeminormalRange — matrix units inside the seminormal image

Toward SW-5 in the **range form** `AlgHom.range (seminormalRep …) = ⊤`, which is what the
Wedderburn assembly (SW-7, `qou-0h5k`) actually consumes: it needs surjectivity onto the matrix
block, not an abstract "no proper submodule" statement, and it avoids standing up a
module-over-the-algebra structure just to say so.

Two of the three steps are here, and neither needs connectivity:

* **Diagonal units** (`single_self_mem_range`).  Each `ρ(L_k)` *is* its own diagonal
  (`diagonal_seminormalRep_qJM`), the tuples separate the tableaux
  (`seminormalRep_qJM_spectrum_injective`), so `DiagonalSeparation` interpolates every
  `single T T 1` out of the family.
* **Off-diagonal units from a nonzero entry** (`single_mem_range_of_entry_ne_zero`).  Sandwiching
  any element of the image between two diagonal units extracts a single scaled matrix unit
  (`Matrix.single_mul_mul_single`), and the scalar is invertible exactly when the entry is
  nonzero.

What is **not** here is the step that supplies those nonzero entries for *every* pair: an
invariant-subspace-free way of saying that the SYT of one shape are connected by admissible swaps,
along each of which `genMat`'s off-diagonal entry `offDiag` is nonzero.  `syt_adjacentSwap_connected`
proves exactly that on the `BraidKnot` side, sorry-free; transporting it is the remaining work
(bean `qou-jfr8`), and it is a strictly larger translation than `SytContentTuple` was, because the
*swap* notions have to be matched, not just the label conventions.

LaTeX label: `lem:seminormal-matrix-units`
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells SeminormalRep

variable {μ : YoungDiagram}

/-! ### Over a commutative ring

`q` a unit of inverse `qi`, the seminormal denominators units (`GenericUnits q`).  The
`q`-Jucys–Murphy eigenvalues `q^{2c}` then differ by units whenever the contents `c` differ, which
is the separation `DiagonalSeparation` asks for. -/

section RingForm

variable {R : Type*} [CommRing R]

open GenericParameter in
/-- Distinct contents give eigenvalues differing by a unit. -/
theorem isUnit_rzpow_two_mul_sub {q : R} (hq : IsUnit q) (hq2 : GenericUnits q) {a b : ℤ}
    (hab : a ≠ b) : IsUnit (rzpow q (2 * a) - rzpow q (2 * b)) := by
  have e : rzpow q (2 * a) - rzpow q (2 * b)
      = -(rzpow q (2 * b) * (1 - rzpow q (2 * a - 2 * b))) := by
    rw [mul_sub, mul_one, ← rzpow_add hq, show 2 * b + (2 * a - 2 * b) = 2 * a by ring]
    ring
  rw [e]
  exact ((rzpow_isUnit hq _).mul (hq2.isUnit (by omega))).neg

/-- **Every diagonal matrix unit lies in the image of the seminormal representation**, over a
commutative ring. -/
theorem single_self_mem_rangeOf (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    (T : StandardYoungTableau μ) :
    Matrix.single T T (1 : R) ∈ (seminormalRepOf q qi hqi hq2 n hN).range := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  refine single_self_mem_of_separating_of_isUnit (V := Fin (n + 1)) _
    (fun (T : StandardYoungTableau μ) (k : Fin (n + 1)) =>
      GenericParameter.rzpow q (2 * cellContent (cellOf T (k.val + 1))))
    (fun k => ?_) (fun T1 T2 hne => ?_) T
  · exact ⟨qJM R q qi n k.val, seminormalRepOf_qJM q qi hqi hq2 n hN k.val (by omega)⟩
  · by_contra hcon
    push_neg at hcon
    refine hne (syt_eq_of_cellContent_eq T1 T2 fun j hj1 hjc => ?_)
    obtain ⟨k, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
    by_contra hc
    exact hcon ⟨k, by omega⟩ (isUnit_rzpow_two_mul_sub hq hq2 hc)

/-- **A unit matrix entry promotes to an off-diagonal matrix unit**, over a commutative ring. -/
theorem single_mem_rangeOf_of_entry_isUnit (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1)
    {x : Hecke R q qi n} {T T' : StandardYoungTableau μ}
    (hx : IsUnit (seminormalRepOf q qi hqi hq2 n hN x T' T)) :
    Matrix.single T' T (1 : R) ∈ (seminormalRepOf q qi hqi hq2 n hN).range := by
  set A := (seminormalRepOf q qi hqi hq2 n hN).range with hA
  have hsandwich : Matrix.single T' T' (1 : R) * seminormalRepOf q qi hqi hq2 n hN x
      * Matrix.single T T (1 : R)
      = Matrix.single T' T (seminormalRepOf q qi hqi hq2 n hN x T' T) := by
    rw [Matrix.single_mul_mul_single]
    congr 1
    ring
  have hmem : Matrix.single T' T (seminormalRepOf q qi hqi hq2 n hN x T' T) ∈ A := by
    rw [← hsandwich]
    exact mul_mem (mul_mem (single_self_mem_rangeOf q qi hqi hq2 n hN T') ⟨x, rfl⟩)
      (single_self_mem_rangeOf q qi hqi hq2 n hN T)
  have hscale : Matrix.single T' T (1 : R)
      = Ring.inverse (seminormalRepOf q qi hqi hq2 n hN x T' T)
          • Matrix.single T' T (seminormalRepOf q qi hqi hq2 n hN x T' T) := by
    rw [Matrix.smul_single, smul_eq_mul, Ring.inverse_mul_cancel _ hx]
  rw [hscale]
  exact Subalgebra.smul_mem _ hmem _

/-- `ρ(L_k)` equals the diagonal matrix read off its own diagonal, over a commutative ring. -/
theorem diagonal_seminormalRepOf_qJM (q qi : R) (hqi : q * qi = 1)
    (hq2 : GenericParameter.GenericUnits q) (n : ℕ) (hN : μ.cells.card = n + 1) (k : ℕ)
    (hk : k ≤ n) :
    Matrix.diagonal (fun T : StandardYoungTableau μ =>
        seminormalRepOf q qi hqi hq2 n hN (qJM R q qi n k) T T)
      = seminormalRepOf q qi hqi hq2 n hN (qJM R q qi n k) := by
  rw [seminormalRepOf_qJM q qi hqi hq2 n hN k hk, jmDiagValR]
  simp

end RingForm

section FieldForm

variable {K : Type*} [Field K]

/-- `ρ(L_k)` equals the diagonal matrix read off its own diagonal — the form
`DiagonalSeparation` consumes.  Field form of `diagonal_seminormalRepOf_qJM`. -/
theorem diagonal_seminormalRep_qJM (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (k : ℕ) (hk : k ≤ n) :
    Matrix.diagonal (fun T : StandardYoungTableau μ =>
        seminormalRep q hq0 hq2 n hN (qJM K q q⁻¹ n k) T T)
      = seminormalRep q hq0 hq2 n hN (qJM K q q⁻¹ n k) :=
  diagonal_seminormalRepOf_qJM q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN k hk

/-- **Every diagonal matrix unit lies in the image of the seminormal representation.**

The `q`-Jucys–Murphy images are diagonal *and* separating, which is exactly the hypothesis pair of
`single_self_mem_of_separating`; the interpolation there does the rest. -/
theorem single_self_mem_range (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) (T : StandardYoungTableau μ) :
    Matrix.single T T (1 : K) ∈ (seminormalRep q hq0 hq2 n hN).range :=
  single_self_mem_rangeOf q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN T

/-- **A nonzero matrix entry promotes to an off-diagonal matrix unit.**  If some element of the
image has a nonzero `(T', T)` entry, then `single T' T 1` is itself in the image: sandwich between
the two diagonal units and divide by the entry. -/
theorem single_mem_range_of_entry_ne_zero (q : K) (hq0 : q ≠ 0) (hq2 : QOU.SchurWeyl.GenericParameter.NotRootOfUnity q) (n : ℕ)
    (hN : μ.cells.card = n + 1) {x : Hecke K q q⁻¹ n} {T T' : StandardYoungTableau μ}
    (hx : seminormalRep q hq0 hq2 n hN x T' T ≠ 0) :
    Matrix.single T' T (1 : K) ∈ (seminormalRep q hq0 hq2 n hN).range :=
  single_mem_rangeOf_of_entry_isUnit q q⁻¹ (mul_inv_cancel₀ hq0)
    (GenericParameter.notRootOfUnity_iff_genericUnits.mp hq2) n hN hx.isUnit

end FieldForm

end QOU.SchurWeyl
