import QOU.BraidsAndKnots.CasimirConnectionFlatness
import MathlibExt.KZHolonomy.FlatnessGeneral
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.MvPolynomial.PDeriv

/-!
# The Casimir connection of `𝔤𝔩_n` is the Knizhnik–Zamolodchikov connection of `𝔤𝔩_k`

Let `X_{pi}` and `D_{pi}` (`p ≤ k`, `i ≤ n`) satisfy the relations of multiplication by, and
differentiation in, the coordinates of a `k × n` matrix (`MatrixWeyl`). Two Lie algebras act:

* `𝔤𝔩_n` on the columns, by `x_ij = Σ_p X_{pi} D_{pj}` (`columnOp`, `columnOp_relations`);
* `𝔤𝔩_k` on the rows. Its action on the `i`-th column is `E^{(i)}_{pq} = X_{pi} D_{qi}`, and the
  split Casimir on columns `i, j` is `Ω_ij = Σ_{p,q} E^{(i)}_{pq} E^{(j)}_{qp}` (`splitCasimir`).

**`casimirK_eq`** (Toledano Laredo, Proposition 3.3): for `i ≠ j`,

  `x_ij x_ji + x_ji x_ij = 2 Ω_ij + x_ii + x_jj`.

The reason is one commutation: in `x_ij x_ji = Σ X_{pi} D_{pj} X_{qj} D_{qi}`, moving `D_{pj}`
past `X_{qj}` leaves the terms of `Ω_ij` and, for `p = q`, the terms of `x_ii`. So the two
connection forms differ by a form with commuting coefficients that act on a weight space by
scalars (`kzOpOf_casimirK`), which is the first step of the proof of Toledano Laredo's theorem.
The ring is arbitrary. `polynomialWeyl` is the action on polynomials.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Proposition 3.3 and
-- Theorem 3.5.
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open Finset KZHolonomy

variable {κ ι A : Type*} [Fintype κ] [DecidableEq κ] [DecidableEq ι] [Ring A]

/-- The relations of the multiplications `X_{pi}` and derivations `D_{pi}` on functions of a
matrix. -/
structure MatrixWeyl (X D : κ → ι → A) : Prop where
  XX : ∀ p i q j, X p i * X q j = X q j * X p i
  DD : ∀ p i q j, D p i * D q j = D q j * D p i
  DX : ∀ p i q j, D p i * X q j = X q j * D p i + if p = q ∧ i = j then 1 else 0

/-- `x_ij = Σ_p X_{pi} D_{pj}`: the action of `𝔤𝔩_n` on the columns. -/
def columnOp (X D : κ → ι → A) (i j : ι) : A := ∑ p, X p i * D p j

/-- The split Casimir of `𝔤𝔩_k` on columns `i` and `j`. -/
def splitCasimir (X D : κ → ι → A) (i j : ι) : A :=
  ∑ p, ∑ q, X p i * D q i * (X q j * D p j)

variable {X D : κ → ι → A}

namespace MatrixWeyl

/-- Normal ordering of `x_ij x_kl`. -/
lemma columnOp_mul (h : MatrixWeyl X D) (i j k l : ι) :
    columnOp X D i j * columnOp X D k l =
      (∑ p, ∑ q, X p i * X q k * (D p j * D q l)) + if j = k then columnOp X D i l else 0 := by
  have key : ∀ p q, X p i * D p j * (X q k * D q l) =
      X p i * X q k * (D p j * D q l) + if p = q ∧ j = k then X p i * D q l else 0 := by
    intro p q
    rw [show X p i * D p j * (X q k * D q l) = X p i * (D p j * X q k) * D q l by
      simp only [mul_assoc], h.DX]
    split_ifs <;> noncomm_ring
  rw [columnOp, columnOp, sum_mul_sum]
  simp only [key, sum_add_distrib]
  congr 1
  by_cases hjk : j = k <;> simp [hjk, columnOp]

/-- **The columns carry an action of `𝔤𝔩_n`.** -/
theorem columnOp_relations (h : MatrixWeyl X D) : GLRelations (columnOp X D) := by
  intro i j k l
  rw [h.columnOp_mul, h.columnOp_mul]
  have e : ∑ p, ∑ q, X p k * X q i * (D p l * D q j) =
      ∑ p, ∑ q, X p i * X q k * (D p j * D q l) := by
    rw [sum_comm]
    exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by rw [h.XX q k, h.DD q l]
  rw [e]; abel

/-- `x_ij x_ji = Ω_ij + x_ii` for `i ≠ j`. -/
theorem columnOp_mul_swap (h : MatrixWeyl X D) {i j : ι} (hij : i ≠ j) :
    columnOp X D i j * columnOp X D j i = splitCasimir X D i j + columnOp X D i i := by
  rw [h.columnOp_mul, if_pos rfl, splitCasimir]
  congr 1
  refine sum_congr rfl fun p _ => sum_congr rfl fun q _ => ?_
  rw [show X p i * D q i * (X q j * D p j) = X p i * (D q i * X q j) * D p j by
    simp only [mul_assoc], h.DX, if_neg (fun e => hij e.2), add_zero, h.DD p j]
  simp only [mul_assoc]

lemma splitCasimir_symm (h : MatrixWeyl X D) {i j : ι} (hij : i ≠ j) :
    splitCasimir X D i j = splitCasimir X D j i := by
  rw [splitCasimir, splitCasimir, sum_comm]
  refine sum_congr rfl fun q _ => sum_congr rfl fun p _ => ?_
  have c1 : D q i * X q j = X q j * D q i := by
    rw [h.DX, if_neg (fun e => hij e.2), add_zero]
  have c2 : D p j * X p i = X p i * D p j := by
    rw [h.DX, if_neg (fun e => hij.symm e.2), add_zero]
  calc X p i * D q i * (X q j * D p j) = X p i * (D q i * X q j) * D p j := by
        simp only [mul_assoc]
    _ = (X p i * X q j) * (D q i * D p j) := by rw [c1]; simp only [mul_assoc]
    _ = X q j * (X p i * D p j) * D q i := by rw [h.XX, h.DD]; simp only [mul_assoc]
    _ = X q j * D p j * (X p i * D q i) := by rw [← c2]; simp only [mul_assoc]

/-- **Toledano Laredo, Proposition 3.3.** `K_ij = 2 Ω_ij + x_ii + x_jj` for `i ≠ j`.

Cited result: arxiv-math-0009181v3#proposition:3.3 -/
theorem casimirK_eq (h : MatrixWeyl X D) {i j : ι} (hij : i ≠ j) :
    casimirK (columnOp X D) i j =
      2 * splitCasimir X D i j + columnOp X D i i + columnOp X D j j := by
  rw [casimirK, h.columnOp_mul_swap hij, h.columnOp_mul_swap hij.symm,
    ← h.splitCasimir_symm hij]
  noncomm_ring

/-- `Ω_ij` commutes with the weights `x_mm`. -/
theorem commute_weight (h : MatrixWeyl X D) (m : ι) {i j : ι} (hij : i ≠ j) :
    Commute (columnOp X D m m) (splitCasimir X D i j) := by
  have hx := h.columnOp_relations
  have e : splitCasimir X D i j =
      columnOp X D i j * columnOp X D j i - columnOp X D i i := by
    rw [h.columnOp_mul_swap hij, add_sub_cancel_right]
  rw [e]
  refine (diag_commute_prod hx m hij).sub_right ?_
  by_cases hmi : m = i
  · rw [hmi]
  · exact commute_of_ne hx hmi (Ne.symm hmi)

/-- **The two connection forms.** For weights `w_ab` that vanish on the diagonal, such as
`d log(z_a − z_b)`, the Casimir form of `𝔤𝔩_n` is twice the Knizhnik–Zamolodchikov form of
`𝔤𝔩_k` plus a form in the commuting weights `x_aa`. -/
theorem kzOpOf_casimirK {k : Type*} [CommRing k] [Algebra k A] {n : ℕ} {X D : κ → Fin n → A}
    (h : MatrixWeyl X D) (w : Fin n → Fin n → k) (hw : ∀ a, w a a = 0) :
    General.kzOpOf (casimirK (columnOp X D)) w =
      2 * General.kzOpOf (splitCasimir X D) w +
        General.kzOpOf (fun a b => columnOp X D a a + columnOp X D b b) w := by
  simp only [General.kzOpOf, mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun a _ => sum_congr rfl fun b _ => ?_
  by_cases hab : a = b
  · subst hab; simp [hw]
  · rw [h.casimirK_eq hab, mul_smul_comm, ← smul_add, add_assoc]

end MatrixWeyl

/-! ### Polynomials on matrices -/

variable (κ ι) (R : Type*) [CommRing R]

/-- Multiplication by the coordinate `x_{pi}`. -/
noncomputable def coordOp (p : κ) (i : ι) : AddMonoid.End (MvPolynomial (κ × ι) R) :=
  AddMonoidHom.mulLeft (MvPolynomial.X (p, i))

/-- Differentiation in the coordinate `x_{pi}`. -/
noncomputable def derivOp (p : κ) (i : ι) : AddMonoid.End (MvPolynomial (κ × ι) R) :=
  (MvPolynomial.pderiv (R := R) (p, i)).toLinearMap.toAddMonoidHom

omit [Fintype κ] in
/-- **Polynomials on `k × n` matrices** carry the two actions. -/
theorem polynomialWeyl : MatrixWeyl (coordOp κ ι R) (derivOp κ ι R) where
  XX p i q j := by
    refine AddMonoidHom.ext fun f => ?_
    erw [AddMonoid.End.coe_mul, AddMonoid.End.coe_mul]
    simp only [Function.comp_apply, coordOp]
    erw [AddMonoidHom.coe_mulLeft, AddMonoidHom.coe_mulLeft]
    ring
  DD p i q j := by
    refine AddMonoidHom.ext fun f => ?_
    erw [AddMonoid.End.coe_mul, AddMonoid.End.coe_mul]
    have hd : ∀ p i g, derivOp κ ι R p i g = MvPolynomial.pderiv (p, i) g := fun _ _ _ => rfl
    simp only [Function.comp_apply, hd]
    induction f using MvPolynomial.induction_on with
    | C a => simp
    | add f g hf hg => simp only [map_add, hf, hg]
    | mul_X f a hf =>
      have hc : ∀ b c : κ × ι, MvPolynomial.pderiv (R := R) b
          ((Pi.single c 1 : κ × ι → MvPolynomial (κ × ι) R) a) = 0 := fun b c => by
        rw [Pi.single_apply]; split_ifs <;> simp
      simp only [Derivation.leibniz, map_add, smul_eq_mul, MvPolynomial.pderiv_X, hf, hc]
      ring
  DX p i q j := by
    refine AddMonoidHom.ext fun f => ?_
    erw [AddMonoid.End.coe_mul, AddMonoidHom.add_apply, AddMonoid.End.coe_mul]
    have hd : ∀ p i g, derivOp κ ι R p i g = MvPolynomial.pderiv (p, i) g := fun _ _ _ => rfl
    simp only [Function.comp_apply, hd, coordOp]
    erw [AddMonoidHom.coe_mulLeft]
    rw [Derivation.leibniz, MvPolynomial.pderiv_X, smul_eq_mul, smul_eq_mul]
    by_cases e : p = q ∧ i = j
    · obtain ⟨rfl, rfl⟩ := e; simp; rfl
    · rw [if_neg e, Pi.single_eq_of_ne (fun e' => e ⟨(Prod.ext_iff.1 e').1.symm ,
        (Prod.ext_iff.1 e').2.symm⟩)]
      simp; rfl

end QOU.BraidsAndKnots.CasimirFlatness
