import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
# Block-level core of `RankTwoColourIsDeligneFactor`

This module proves, sorry-free, the **block-level algebraic core** of the conjecture
`RankTwoColourIsDeligneFactor` (`DeligneFactor.lean`). It is **not** an instance of that class:
see "What is not proved here" below.

## Setting

A crossing `S` on two quark strands `U ⊗ U`, `U = V ⊗ W` (`V` rank 2 flavour, `W` rank 3 colour),
that commutes with both gauge actions lies in the commutant `span{1, R} ⊗ span{1, P}`, where `R` is
the Hecke generator on `V ⊗ V` (parameter `q`) and `P` the Hecke generator on `W ⊗ W`
(parameter `p`; `p = 1` is the flip). In the orthogonal idempotents `e±` of `R` and `f±` of `P`,

  `S = Σ_{α,β ∈ {+,-}} s_{αβ} e_α ⊗ f_β`,

and `S` is a product `λ (X ⊗ Y)` exactly when the coefficient matrix `[[s₊₊, s₊₋], [s₋₊, s₋₋]]`
has rank one, `s₊₊ s₋₋ = s₊₋ s₋₊`.

On three strands, `V^{⊗3} ⊗ W^{⊗3}` decomposes (at generic `q, p`) into blocks `S_λ(q) ⊗ S_μ(p)`
with `λ ∈ {(3), (2,1)}` (rank 2 has no sign representation) and `μ ∈ {(3), (2,1), (1,1,1)}`.
The braid relation `S₁ S₂ S₁ = S₂ S₁ S₂` is imposed block by block:

* `(3) ⊗ (3)` and `(3) ⊗ (1,1,1)` are one-dimensional and impose nothing;
* `(3) ⊗ (2,1)`, `(2,1) ⊗ (3)`, `(2,1) ⊗ (1,1,1)` are `2 × 2` (`blockV3W21`, `blockV21W3`,
  `blockV21W111`);
* `(2,1) ⊗ (2,1)` is `4 × 4` (`gen4`, written with `Matrix.kronecker`).

## Polynomial normalisation

On the `(2,1)` irrep of `H₃(x)` we use the Specht matrices `T₁ = !![x, 1; 0, -x⁻¹]`,
`T₂ = !![-x⁻¹, 0; 1, x]` (the repository's `stdGen0` / `stdGen1`) and the rescaled idempotents

  `ePlus x i = x (T_i + x⁻¹) = (x² + 1) e₊`,  `eMinus x i = x (x - T_i) = (x² + 1) e₋`,

which are polynomial in `x` (`ePlus_mul_ePlus`, `ePlus_mul_eMinus`, `ePlus_add_eMinus`). The
weights `t_{αβ}` used below are therefore `s_{αβ}` up to the common nonzero factor
`(q² + 1)(p² + 1)`; ratios and the rank-one condition are unchanged.

## Results

* `gen2_braids_iff` (any commutative ring): `u • ePlus + w • eMinus` braids on `(2,1)` iff
  `(u - w)(u + w x²)(u x² + w) = 0`, i.e. it is a multiple of `1`, of the Hecke generator, or of
  its inverse (`heckeGen_braids`).
* `gen4_rankOne_core` (domain): the three `2 × 2` block conditions, the `4 × 4` braid relation and
  `t₊₊ ≠ 0` force `t₊₊ t₋₋ = t₊₋ t₋₊`, under the genericity hypotheses
  `q ≠ 0, p ≠ 0, q² + 1 ≠ 0, p² + 1 ≠ 0, q⁴ + q² + 1 ≠ 0, p⁴ + p² + 1 ≠ 0`
  (`q⁴ + q² + 1 = [3]_q · q²` up to the unit; at `[3] = 0` non-product solutions exist).
* `blockBraid_iff_product` (domain, same hypotheses, invertible weights): the braid relation holds
  on all blocks iff `t₊₊ · t = x ⊗ y` with `x` on one of the three Hecke lines at `q` and `y` on one of
  the three Hecke lines at `p` — nine lines `λ X ⊗ Y`, `X ∈ {1, R, R⁻¹}`, `Y ∈ {1, P, P⁻¹}`. This
  agrees with the A2 Gröbner classification ("nine product lines", Theorem A).

## What is not proved here

The remaining gap to `RankTwoColourIsDeligneFactor` is
(i) the commutant computation: that a crossing commuting with the intended `U_q(gl₂)` and
`U_p(gl₃)` gauge families lies in `span{1, R} ⊗ span{1, P}`; and
(ii) faithfulness: that the braid relation on `U^{⊗3}` is equivalent to the braid relation on the
listed blocks (semisimplicity of `H₃(q) ⊗ H₃(p)` at generic parameters, and that exactly these
irreducible pairs occur in `V^{⊗3} ⊗ W^{⊗3}`), together with the transport from block matrices
back to `TensorProduct` endomorphisms. No instance of the class is provided.
-/

namespace QOU.StandardModel.RankTwoColourJunction

open Matrix
open scoped Kronecker

section Ring

variable {R : Type*} [CommRing R]

/-- Rescaled symmetric idempotent `x (T_i + x⁻¹) = (x² + 1) e₊` on the `(2,1)` irrep of `H₃(x)`
(Specht basis), for the generators `i = 0, 1`. -/
def ePlus (x : R) : Fin 2 → Matrix (Fin 2) (Fin 2) R
  | 0 => !![x ^ 2 + 1, x; 0, 0]
  | 1 => !![0, 0; x, x ^ 2 + 1]

/-- Rescaled antisymmetric idempotent `x (x - T_i) = (x² + 1) e₋` on the `(2,1)` irrep of
`H₃(x)` (Specht basis). -/
def eMinus (x : R) : Fin 2 → Matrix (Fin 2) (Fin 2) R
  | 0 => !![0, -x; 0, x ^ 2 + 1]
  | 1 => !![x ^ 2 + 1, 0; -x, 0]

theorem ePlus_add_eMinus (x : R) (i : Fin 2) :
    ePlus x i + eMinus x i = (x ^ 2 + 1) • (1 : Matrix (Fin 2) (Fin 2) R) := by
  fin_cases i <;> ext j k <;> fin_cases j <;> fin_cases k <;>
    simp [ePlus, eMinus, Matrix.one_apply]

theorem ePlus_mul_ePlus (x : R) (i : Fin 2) :
    ePlus x i * ePlus x i = (x ^ 2 + 1) • ePlus x i := by
  fin_cases i <;> ext j k <;> fin_cases j <;> fin_cases k <;>
    simp [ePlus, Matrix.mul_apply, Fin.sum_univ_two]

theorem eMinus_mul_eMinus (x : R) (i : Fin 2) :
    eMinus x i * eMinus x i = (x ^ 2 + 1) • eMinus x i := by
  fin_cases i <;> ext j k <;> fin_cases j <;> fin_cases k <;>
    simp [eMinus, Matrix.mul_apply, Fin.sum_univ_two] <;> try ring

theorem ePlus_mul_eMinus (x : R) (i : Fin 2) : ePlus x i * eMinus x i = 0 := by
  fin_cases i <;> ext j k <;> fin_cases j <;> fin_cases k <;>
    simp [ePlus, eMinus, Matrix.mul_apply, Fin.sum_univ_two] <;> try ring

/-- A crossing on the `(2,1)` irrep of `H₃(x)` in the commutant of the generator: weight `u` on
the symmetric and `w` on the antisymmetric eigenspace. -/
def gen2 (x u w : R) (i : Fin 2) : Matrix (Fin 2) (Fin 2) R :=
  u • ePlus x i + w • eMinus x i

/-- The rescaled Hecke generator `x (x² + 1) T_i = x² ePlus - eMinus` (weights `x², -1`). It
satisfies the rescaled Hecke relation `heckeGen_quadratic`. -/
def heckeGen (x : R) (i : Fin 2) : Matrix (Fin 2) (Fin 2) R := gen2 x (x ^ 2) (-1) i

theorem heckeGen_quadratic (x : R) (i : Fin 2) :
    (heckeGen x i - (x ^ 2 * (x ^ 2 + 1)) • 1) * (heckeGen x i + (x ^ 2 + 1) • 1) = 0 := by
  fin_cases i <;> ext j k <;> fin_cases j <;> fin_cases k <;>
    simp [heckeGen, gen2, ePlus, eMinus, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.one_apply] <;> try ring

/-- The braid relation `S₀ S₁ S₀ = S₁ S₀ S₁` for a pair of generator images. -/
def Braids {n : Type*} [Fintype n] [DecidableEq n] (S : Fin 2 → Matrix n n R) : Prop :=
  S 0 * S 1 * S 0 = S 1 * S 0 * S 1

/-- The Hecke-line polynomial: `u • ePlus + w • eMinus` is a multiple of `1` (`u = w`), of the
Hecke generator (`u + w x² = 0`) or of its inverse (`u x² + w = 0`) iff this vanishes. -/
def heckeLine (x u w : R) : Prop := (u - w) * (u + w * x ^ 2) * (u * x ^ 2 + w) = 0

/-- **Lemma 1 (`2 × 2` blocks).** Over any commutative ring, `u • ePlus + w • eMinus` satisfies
the braid relation on the `(2,1)` irrep of `H₃(x)` iff `(u - w)(u + w x²)(u x² + w) = 0`. -/
theorem gen2_braids_iff (x u w : R) : Braids (gen2 x u w) ↔ heckeLine x u w := by
  unfold heckeLine
  constructor
  · intro h
    have e00 := congrFun (congrFun h 0) 0
    have e01 := congrFun (congrFun h 0) 1
    simp only [gen2, ePlus, eMinus, Matrix.mul_apply, Fin.sum_univ_two, Matrix.add_apply,
      Matrix.smul_apply, smul_eq_mul, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one] at e00 e01
    linear_combination e00 - x * e01
  · intro h
    unfold Braids
    ext j k
    fin_cases j <;> fin_cases k <;>
      simp only [gen2, ePlus, eMinus, Matrix.mul_apply, Fin.sum_univ_two, Matrix.add_apply,
        Matrix.smul_apply, smul_eq_mul, Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero,
        Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one, Fin.zero_eta,
        Fin.mk_one, Fin.isValue]
    · linear_combination (x ^ 2 + 1) * h
    · linear_combination x * h
    · linear_combination (-x) * h
    · linear_combination (-(x ^ 2 + 1)) * h

/-- The Hecke generator itself braids (sanity check of the normalisation). -/
theorem heckeGen_braids (x : R) : Braids (heckeGen x) := by
  have := (gen2_braids_iff x (x ^ 2) (-1)).2 (by unfold heckeLine; ring)
  exact this

/-- The `(2,1) ⊗ (2,1)` block of `S = Σ t_{αβ} e_α ⊗ f_β`: `t = (a, b, c, d) = (t₊₊, t₊₋, t₋₊, t₋₋)`
(first index flavour `V` at parameter `q`, second index colour `W` at parameter `p`). -/
def gen4 (q p a b c d : R) (i : Fin 2) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) R :=
  a • (ePlus q i ⊗ₖ ePlus p i) + b • (ePlus q i ⊗ₖ eMinus p i) +
    c • (eMinus q i ⊗ₖ ePlus p i) + d • (eMinus q i ⊗ₖ eMinus p i)

/-- The `(3) ⊗ (2,1)` block: on the trivial flavour irrep `ePlus q = q² + 1`, `eMinus q = 0`. -/
def blockV3W21 (q p a b : R) : Fin 2 → Matrix (Fin 2) (Fin 2) R :=
  gen2 p ((q ^ 2 + 1) * a) ((q ^ 2 + 1) * b)

/-- The `(2,1) ⊗ (3)` block: on the trivial colour irrep `ePlus p = p² + 1`, `eMinus p = 0`. -/
def blockV21W3 (q p a c : R) : Fin 2 → Matrix (Fin 2) (Fin 2) R :=
  gen2 q ((p ^ 2 + 1) * a) ((p ^ 2 + 1) * c)

/-- The `(2,1) ⊗ (1,1,1)` block: on the sign colour irrep `ePlus p = 0`, `eMinus p = p² + 1`. -/
def blockV21W111 (q p b d : R) : Fin 2 → Matrix (Fin 2) (Fin 2) R :=
  gen2 q ((p ^ 2 + 1) * b) ((p ^ 2 + 1) * d)

/-- A rank-one weight matrix makes the `(2,1) ⊗ (2,1)` block a Kronecker product. -/
theorem gen4_rankOne (q p xp xm yp ym : R) (i : Fin 2) :
    gen4 q p (xp * yp) (xp * ym) (xm * yp) (xm * ym) i = gen2 q xp xm i ⊗ₖ gen2 p yp ym i := by
  ext ⟨j₁, j₂⟩ ⟨k₁, k₂⟩
  simp only [gen4, gen2, Matrix.add_apply, Matrix.smul_apply, Matrix.kroneckerMap_apply,
    smul_eq_mul, Matrix.kronecker]
  ring

/-- Kronecker products of braided pairs braid. -/
theorem braids_kronecker {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n] [DecidableEq n]
    (X : Fin 2 → Matrix m m R) (Y : Fin 2 → Matrix n n R) (hX : Braids X) (hY : Braids Y) :
    Braids (fun i => X i ⊗ₖ Y i) := by
  unfold Braids at *
  simp only [← Matrix.mul_kronecker_mul, hX, hY]

/-- **Converse (product lines braid).** If `x` lies on a Hecke line at `q` and `y` on a Hecke
line at `p`, the product weights `t = x ⊗ y` satisfy the braid relation on every block. -/
theorem braids_of_product (q p xp xm yp ym : R) (hx : heckeLine q xp xm)
    (hy : heckeLine p yp ym) :
    Braids (blockV3W21 q p (xp * yp) (xp * ym)) ∧ Braids (blockV21W3 q p (xp * yp) (xm * yp)) ∧
      Braids (blockV21W111 q p (xp * ym) (xm * ym)) ∧
      Braids (gen4 q p (xp * yp) (xp * ym) (xm * yp) (xm * ym)) := by
  unfold heckeLine at hx hy
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine (gen2_braids_iff _ _ _).2 ?_
    unfold heckeLine
    linear_combination (q ^ 2 + 1) ^ 3 * xp ^ 3 * hy
  · refine (gen2_braids_iff _ _ _).2 ?_
    unfold heckeLine
    linear_combination (p ^ 2 + 1) ^ 3 * yp ^ 3 * hx
  · refine (gen2_braids_iff _ _ _).2 ?_
    unfold heckeLine
    linear_combination (p ^ 2 + 1) ^ 3 * ym ^ 3 * hx
  · have h := braids_kronecker (gen2 q xp xm) (gen2 p yp ym) ((gen2_braids_iff _ _ _).2 hx)
      ((gen2_braids_iff _ _ _).2 hy)
    have e : gen4 q p (xp * yp) (xp * ym) (xm * yp) (xm * ym) =
        fun i => gen2 q xp xm i ⊗ₖ gen2 p yp ym i := funext (gen4_rankOne q p xp xm yp ym)
    rw [e]
    exact h

end Ring

section Domain

variable {K : Type*} [CommRing K] [IsDomain K]

private theorem mul3_eq_zero {x y z : K} (h : x * y * z = 0) : x = 0 ∨ y = 0 ∨ z = 0 := by
  rcases mul_eq_zero.1 h with h | h
  · rcases mul_eq_zero.1 h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

set_option maxHeartbeats 20000000 in
/-- **Block-level core: the `4 × 4` block forces rank one.** Over a domain, at generic parameters
(`q, p ≠ 0`, `q² + 1, p² + 1 ≠ 0`, `[3]_q, [3]_p ≠ 0` in the form `q⁴ + q² + 1, p⁴ + p² + 1 ≠ 0`),
if the weights `(a, b, c, d) = (t₊₊, t₊₋, t₋₊, t₋₋)` satisfy the three `2 × 2` Hecke-line
conditions (Lemma 1 on the `(3)⊗(2,1)`, `(2,1)⊗(3)`, `(2,1)⊗(1,1,1)` blocks), the braid relation
on the `(2,1) ⊗ (2,1)` block, and `t₊₊ ≠ 0`, then `t₊₊ t₋₋ = t₊₋ t₋₊`.

Proof: 27 cases (one Hecke line per `2 × 2` block); in the 9 product cases the identity follows
from the linear relations; in the other 18 an explicit polynomial combination of the
`(0,1)`, `(0,3)`, `(1,2)` entries of the `4 × 4` braid defect equals `t₊₊³` times a product of
the excluded factors (in 6 cases times a power of `q² - 1`, and at `q² = 1` those cases are
product lines). Certificates generated by exact elimination (sympy) and checked here by `ring`. -/
theorem gen4_rankOne_core {q p a b c d : K} (hq : q ≠ 0) (hp : p ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hp2 : p ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (hp3 : p ^ 4 + p ^ 2 + 1 ≠ 0)
    (ha : a ≠ 0) (hA' : (a - b) * (a + b * p ^ 2) * (a * p ^ 2 + b) = 0)
    (hB' : (a - c) * (a + c * q ^ 2) * (a * q ^ 2 + c) = 0)
    (hC' : (b - d) * (b + d * q ^ 2) * (b * q ^ 2 + d) = 0)
    (hD : Braids (gen4 q p a b c d)) : a * d = b * c := by
  have e01 := congrFun (congrFun hD (0, 0)) (0, 1)
  have e03 := congrFun (congrFun hD (0, 0)) (1, 1)
  have e12 := congrFun (congrFun hD (0, 1)) (1, 0)
  simp only [gen4, ePlus, eMinus, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
    Matrix.add_apply, Matrix.smul_apply, Matrix.kroneckerMap_apply, Matrix.kronecker,
    Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one, smul_eq_mul] at e01 e03 e12
  obtain hA | hA | hA := mul3_eq_zero hA' <;> obtain hB | hB | hB := mul3_eq_zero hB' <;>
    obtain hC | hC | hC := mul3_eq_zero hC'
  -- case (0, 0, 0): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (-a) * hC + (b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (0, 0, 1): no braided solution
  · exfalso
    have h : a ^ 3 * (p^1 * (p^4+p^2+1)^1 * (q^2+1)^3) = 0 := by
      linear_combination (q^3) * e03 - (a^2*p^5*q^6 + a^2*p^5*q^2 - a^2*p^3*q^4 + a^2*p*q^6 + a^2*p*q^2 - 2*a*b*p^5*q^6 - a*b*p^5*q^4 - 2*a*b*p^5*q^2 - a*b*p^5 + 2*a*b*p^3*q^4 + a*b*p^3*q^2 - 2*a*b*p*q^6 - a*b*p*q^4 - 2*a*b*p*q^2 - a*b*p - 2*a*c*p^5*q^6 - 2*a*c*p^5*q^2 + 2*a*c*p^3*q^4 - 2*a*c*p*q^6 - 2*a*c*p*q^2 + a*d*p^5*q^6 + a*d*p^5*q^2 - a*d*p^3*q^4 + a*d*p*q^6 + a*d*p*q^2 - 2*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - 3*b^2*p^3*q^2 - b^2*p^3 + 2*b*c*p^5*q^6 - 2*b*c*p^3*q^4 - b*c*p^3*q^2 + 2*b*c*p*q^6 + 2*b*d*p^3*q^6 + b*d*p^3*q^4 + b*d*p^3*q^2 - 2*c^2*p^5*q^4 - c^2*p^3*q^4 - 2*c^2*p*q^4 + 2*c*d*p^5*q^4 + c*d*p^3*q^4 + 2*c*d*p*q^4 + d^2*p^3*q^4) * hC - (a^2*p^3*q^6 - a*b*p^5*q^8 - 2*a*b*p^5*q^6 - 3*a*b*p^5*q^4 - 2*a*b*p^5*q^2 + a*b*p^3*q^6 + a*b*p^3*q^4 - a*b*p*q^8 - 2*a*b*p*q^6 - 3*a*b*p*q^4 - 2*a*b*p*q^2 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 2*a*c*p^3*q^4 + b^2*p^5*q^8 + 2*b^2*p^5*q^6 + b^2*p^5*q^4 - b^2*p^3*q^6 - 2*b^2*p^3*q^4 - b^2*p^3*q^2 + b^2*p*q^8 + 2*b^2*p*q^6 + b^2*p*q^4 + b*c*p^5*q^8 - b*c*p^5*q^4 - b*c*p^3*q^6 - b*c*p^3*q^4 + b*c*p*q^8 - b*c*p*q^4 + c^2*p^3*q^6) * hB - (-a^2*p^5*q^6 - 3*a^2*p^5*q^4 - 3*a^2*p^5*q^2 - a^2*p^5 - a^2*p^3*q^6 - 3*a^2*p^3*q^4 - 3*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^6 - 3*a^2*p*q^4 - 3*a^2*p*q^2 - a^2*p + a*b*p^5*q^8 + 2*a*b*p^5*q^6 - 2*a*b*p^5*q^2 - a*b*p^5 - a*b*p^3*q^6 - 3*a*b*p^3*q^4 - 3*a*b*p^3*q^2 - a*b*p^3 + a*b*p*q^8 + 2*a*b*p*q^6 - 2*a*b*p*q^2 - a*b*p - b^2*p^3*q^6 - 3*b^2*p^3*q^4 - 3*b^2*p^3*q^2 - b^2*p^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 0, 2): no braided solution
  · exfalso
    have h : a ^ 3 * (p^1 * (p^4+p^2+1)^1 * q^3 * (q^2+1)^3) = 0 := by
      linear_combination (1) * e03 - (a^2*p^5*q^5 + a^2*p^5*q - a^2*p^3*q^3 + a^2*p*q^5 + a^2*p*q - a*b*p^5*q^7 - 2*a*b*p^5*q^5 - a*b*p^5*q^3 - 2*a*b*p^5*q + a*b*p^3*q^5 + 2*a*b*p^3*q^3 - a*b*p*q^7 - 2*a*b*p*q^5 - a*b*p*q^3 - 2*a*b*p*q - 2*a*c*p^5*q^5 - 2*a*c*p^5*q + 2*a*c*p^3*q^3 - 2*a*c*p*q^5 - 2*a*c*p*q + a*d*p^5*q^5 + a*d*p^5*q - a*d*p^3*q^3 + a*d*p*q^5 + a*d*p*q - b^2*p^3*q^7 - 3*b^2*p^3*q^5 - 3*b^2*p^3*q^3 - 2*b^2*p^3*q + 2*b*c*p^5*q - b*c*p^3*q^5 - 2*b*c*p^3*q^3 + 2*b*c*p*q + b*d*p^3*q^5 + b*d*p^3*q^3 + 2*b*d*p^3*q - 2*c^2*p^5*q^3 - c^2*p^3*q^3 - 2*c^2*p*q^3 + 2*c*d*p^5*q^3 + c*d*p^3*q^3 + 2*c*d*p*q^3 + d^2*p^3*q^3) * hC - (a^2*p^3*q^3 - 2*a*b*p^5*q^7 - 3*a*b*p^5*q^5 - 2*a*b*p^5*q^3 - a*b*p^5*q + a*b*p^3*q^5 + a*b*p^3*q^3 - 2*a*b*p*q^7 - 3*a*b*p*q^5 - 2*a*b*p*q^3 - a*b*p*q + 2*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + 2*a*c*p^3*q + b^2*p^5*q^5 + 2*b^2*p^5*q^3 + b^2*p^5*q - b^2*p^3*q^7 - 2*b^2*p^3*q^5 - b^2*p^3*q^3 + b^2*p*q^5 + 2*b^2*p*q^3 + b^2*p*q - b*c*p^5*q^5 + b*c*p^5*q - b*c*p^3*q^5 - b*c*p^3*q^3 - b*c*p*q^5 + b*c*p*q + c^2*p^3*q^3) * hB - (-a^2*p^5*q^9 - 3*a^2*p^5*q^7 - 3*a^2*p^5*q^5 - a^2*p^5*q^3 - a^2*p^3*q^9 - 3*a^2*p^3*q^7 - 3*a^2*p^3*q^5 - a^2*p^3*q^3 - a^2*p*q^9 - 3*a^2*p*q^7 - 3*a^2*p*q^5 - a^2*p*q^3 - a*b*p^5*q^9 - 2*a*b*p^5*q^7 + 2*a*b*p^5*q^3 + a*b*p^5*q - a*b*p^3*q^9 - 3*a*b*p^3*q^7 - 3*a*b*p^3*q^5 - a*b*p^3*q^3 - a*b*p*q^9 - 2*a*b*p*q^7 + 2*a*b*p*q^3 + a*b*p*q - b^2*p^3*q^9 - 3*b^2*p^3*q^7 - 3*b^2*p^3*q^5 - b^2*p^3*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 1, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((-1) * p^1 * (p^4+p^2+1)^1 * (q^2+1)^3) = 0 := by
      linear_combination (q^3) * e03 - (-a^2*p^5*q^8 - a^2*p^5*q^4 + a^2*p^3*q^6 - a^2*p*q^8 - a^2*p*q^4 + a*b*p^5*q^8 + a*b*p^5*q^4 - a*b*p^3*q^6 + a*b*p*q^8 + a*b*p*q^4 + 2*a*c*p^5*q^8 + 2*a*c*p^5*q^4 - 2*a*c*p^3*q^6 + 2*a*c*p*q^8 + 2*a*c*p*q^4 - a*d*p^5*q^8 - a*d*p^5*q^4 + a*d*p^3*q^6 - a*d*p*q^8 - a*d*p*q^4 - b^2*p^3*q^6 - 2*b*c*p^5*q^8 - 2*b*c*p^5*q^6 - 2*b*c*p^5*q^4 + b*c*p^3*q^6 - 2*b*c*p*q^8 - 2*b*c*p*q^6 - 2*b*c*p*q^4 - 2*b*d*p^3*q^8 - 2*b*d*p^3*q^6 - 2*b*d*p^3*q^4 + 2*c^2*p^5*q^6 + c^2*p^3*q^6 + 2*c^2*p*q^6 - 2*c*d*p^5*q^6 - c*d*p^3*q^6 - 2*c*d*p*q^6 - d^2*p^3*q^6) * hC - (2*a^2*p^3*q^6 + 3*a^2*p^3*q^4 + 3*a^2*p^3*q^2 + a^2*p^3 + a*b*p^5*q^4 + 2*a*b*p^5*q^2 + a*b*p^5 + a*b*p*q^4 + 2*a*b*p*q^2 + a*b*p - 2*a*c*p^3*q^6 - a*c*p^3*q^4 - a*c*p^3*q^2 + b^2*p^5*q^6 + 2*b^2*p^5*q^4 + b^2*p^5*q^2 + b^2*p*q^6 + 2*b^2*p*q^4 + b^2*p*q^2 - b*c*p^5*q^6 - 2*b*c*p^5*q^4 - b*c*p^5*q^2 - b*c*p*q^6 - 2*b*c*p*q^4 - b*c*p*q^2 - c^2*p^3*q^4) * hB - (a^2*p^5*q^6 + 3*a^2*p^5*q^4 + 3*a^2*p^5*q^2 + a^2*p^5 + a^2*p*q^6 + 3*a^2*p*q^4 + 3*a^2*p*q^2 + a^2*p + a*b*p^5*q^8 + 3*a*b*p^5*q^6 + 3*a*b*p^5*q^4 + a*b*p^5*q^2 + a*b*p*q^8 + 3*a*b*p*q^6 + 3*a*b*p*q^4 + a*b*p*q^2) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 1, 1): product line
  · have h : (q^2) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (0, 1, 2): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*q^2) * hC + (-b) * hB + (a*q^4 - a) * hA + (-a^2*q^2 - a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * ((-1) * p^1 * (p^2+1)^2 * q^2 * (q^2+1)^3 * (q^2-1)^1) = 0 := by
        linear_combination (q^3) * e12 - (-a^2*p^5*q^6 + a^2*p^3*q^8 + a^2*p^3*q^4 - a^2*p*q^6 + a*b*p^5*q^8 + 2*a*b*p^5*q^6 - a*b*p^3*q^10 - 2*a*b*p^3*q^8 - a*b*p^3*q^6 - 2*a*b*p^3*q^4 + a*b*p*q^8 + 2*a*b*p*q^6 + 2*a*c*p^5*q^6 - 2*a*c*p^3*q^8 - 2*a*c*p^3*q^4 + 2*a*c*p*q^6 - a*d*p^5*q^6 + a*d*p^3*q^8 + a*d*p^3*q^4 - a*d*p*q^6 + b^2*p^3*q^10 + 3*b^2*p^3*q^8 + 3*b^2*p^3*q^6 + b^2*p^3*q^4 - b*c*p^5*q^8 - 2*b*c*p^5*q^6 + 2*b*c*p^3*q^4 - b*c*p*q^8 - 2*b*c*p*q^6 - b*d*p^3*q^8 - 2*b*d*p^3*q^6 - b*d*p^3*q^4 - c^2*p^5*q^6 - 2*c^2*p^3*q^6 - c^2*p*q^6 + c*d*p^5*q^6 + 2*c*d*p^3*q^6 + c*d*p*q^6) * hC - (-a^2*p^3*q^6 - 3*a^2*p^3*q^4 - 3*a^2*p^3*q^2 - a^2*p^3 - 2*a*b*p^5*q^6 - 3*a*b*p^5*q^4 - a*b*p^5*q^2 + 2*a*b*p^3*q^8 + 2*a*b*p^3*q^6 + a*b*p^3*q^4 + 2*a*b*p^3*q^2 + a*b*p^3 - 2*a*b*p*q^6 - 3*a*b*p*q^4 - a*b*p*q^2 + a*c*p^3*q^6 + 2*a*c*p^3*q^4 + a*c*p^3*q^2 + b^2*p^5*q^8 + 2*b^2*p^5*q^6 + b^2*p^5*q^4 - b^2*p^3*q^6 - 2*b^2*p^3*q^4 - b^2*p^3*q^2 + b^2*p*q^8 + 2*b^2*p*q^6 + b^2*p*q^4 + b*c*p^5*q^6 + b*c*p^5*q^4 + b*c*p^3*q^6 - b*c*p^3*q^2 + b*c*p*q^6 + b*c*p*q^4) * hB - (a^2*p^5*q^10 + 2*a^2*p^5*q^8 - 2*a^2*p^5*q^4 - a^2*p^5*q^2 + 2*a^2*p^3*q^10 + 4*a^2*p^3*q^8 + a^2*p^3*q^6 - a^2*p^3*q^4 + a^2*p^3*q^2 + a^2*p^3 + a^2*p*q^10 + 2*a^2*p*q^8 - 2*a^2*p*q^4 - a^2*p*q^2 + a*b*p^5*q^10 + 3*a*b*p^5*q^8 + 3*a*b*p^5*q^6 + a*b*p^5*q^4 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 - 2*a*b*p^3*q^4 - a*b*p^3*q^2 + a*b*p*q^10 + 3*a*b*p*q^8 + 3*a*b*p*q^6 + a*b*p*q^4 + b^2*p^3*q^12 + 3*b^2*p^3*q^10 + 3*b^2*p^3*q^8 + b^2*p^3*q^6) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (0, 2, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((-1) * p^1 * (p^4+p^2+1)^1 * q^3 * (q^2+1)^3) = 0 := by
      linear_combination (1) * e03 - (-a^2*p^5*q^5 - a^2*p^5*q + a^2*p^3*q^3 - a^2*p*q^5 - a^2*p*q + a*b*p^5*q^5 + a*b*p^5*q - a*b*p^3*q^3 + a*b*p*q^5 + a*b*p*q + 2*a*c*p^5*q^5 + 2*a*c*p^5*q - 2*a*c*p^3*q^3 + 2*a*c*p*q^5 + 2*a*c*p*q - a*d*p^5*q^5 - a*d*p^5*q + a*d*p^3*q^3 - a*d*p*q^5 - a*d*p*q - b^2*p^3*q^3 - 2*b*c*p^5*q^5 - 2*b*c*p^5*q^3 - 2*b*c*p^5*q + b*c*p^3*q^3 - 2*b*c*p*q^5 - 2*b*c*p*q^3 - 2*b*c*p*q - 2*b*d*p^3*q^5 - 2*b*d*p^3*q^3 - 2*b*d*p^3*q + 2*c^2*p^5*q^3 + c^2*p^3*q^3 + 2*c^2*p*q^3 - 2*c*d*p^5*q^3 - c*d*p^3*q^3 - 2*c*d*p*q^3 - d^2*p^3*q^3) * hC - (a^2*p^3*q^7 + 3*a^2*p^3*q^5 + 3*a^2*p^3*q^3 + 2*a^2*p^3*q + a*b*p^5*q^7 + 2*a*b*p^5*q^5 + a*b*p^5*q^3 + a*b*p*q^7 + 2*a*b*p*q^5 + a*b*p*q^3 - a*c*p^3*q^5 - a*c*p^3*q^3 - 2*a*c*p^3*q + b^2*p^5*q^5 + 2*b^2*p^5*q^3 + b^2*p^5*q + b^2*p*q^5 + 2*b^2*p*q^3 + b^2*p*q - b*c*p^5*q^5 - 2*b*c*p^5*q^3 - b*c*p^5*q - b*c*p*q^5 - 2*b*c*p*q^3 - b*c*p*q - c^2*p^3*q^3) * hB - (a^2*p^5*q^9 + 3*a^2*p^5*q^7 + 3*a^2*p^5*q^5 + a^2*p^5*q^3 + a^2*p*q^9 + 3*a^2*p*q^7 + 3*a^2*p*q^5 + a^2*p*q^3 + a*b*p^5*q^7 + 3*a*b*p^5*q^5 + 3*a*b*p^5*q^3 + a*b*p^5*q + a*b*p*q^7 + 3*a*b*p*q^5 + 3*a*b*p*q^3 + a*b*p*q) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (0, 2, 1): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a) * hC + (-b*q^2) * hB + (-a*q^4 + a) * hA + (a^2*q^2 + a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * (p^1 * (p^2+1)^2 * q^2 * (q^2+1)^3 * (q^2-1)^1) = 0 := by
        linear_combination (q^3) * e12 - (-a^2*p^5*q^4 + a^2*p^3*q^6 + a^2*p^3*q^2 - a^2*p*q^4 + 2*a*b*p^5*q^4 + a*b*p^5*q^2 - 2*a*b*p^3*q^6 - a*b*p^3*q^4 - 2*a*b*p^3*q^2 - a*b*p^3 + 2*a*b*p*q^4 + a*b*p*q^2 + 2*a*c*p^5*q^4 - 2*a*c*p^3*q^6 - 2*a*c*p^3*q^2 + 2*a*c*p*q^4 - a*d*p^5*q^4 + a*d*p^3*q^6 + a*d*p^3*q^2 - a*d*p*q^4 + b^2*p^3*q^6 + 3*b^2*p^3*q^4 + 3*b^2*p^3*q^2 + b^2*p^3 - 2*b*c*p^5*q^4 - b*c*p^5*q^2 + 2*b*c*p^3*q^6 - 2*b*c*p*q^4 - b*c*p*q^2 - b*d*p^3*q^6 - 2*b*d*p^3*q^4 - b*d*p^3*q^2 - c^2*p^5*q^4 - 2*c^2*p^3*q^4 - c^2*p*q^4 + c*d*p^5*q^4 + 2*c*d*p^3*q^4 + c*d*p*q^4) * hC - (-a^2*p^3*q^10 - 3*a^2*p^3*q^8 - 3*a^2*p^3*q^6 - a^2*p^3*q^4 - a*b*p^5*q^8 - 3*a*b*p^5*q^6 - 2*a*b*p^5*q^4 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 + a*b*p^3*q^6 + 2*a*b*p^3*q^4 + 2*a*b*p^3*q^2 - a*b*p*q^8 - 3*a*b*p*q^6 - 2*a*b*p*q^4 + a*c*p^3*q^8 + 2*a*c*p^3*q^6 + a*c*p^3*q^4 + b^2*p^5*q^6 + 2*b^2*p^5*q^4 + b^2*p^5*q^2 - b^2*p^3*q^8 - 2*b^2*p^3*q^6 - b^2*p^3*q^4 + b^2*p*q^6 + 2*b^2*p*q^4 + b^2*p*q^2 + b*c*p^5*q^6 + b*c*p^5*q^4 - b*c*p^3*q^8 + b*c*p^3*q^4 + b*c*p*q^6 + b*c*p*q^4) * hB - (-a^2*p^5*q^10 - 2*a^2*p^5*q^8 + 2*a^2*p^5*q^4 + a^2*p^5*q^2 + a^2*p^3*q^12 + a^2*p^3*q^10 - a^2*p^3*q^8 + a^2*p^3*q^6 + 4*a^2*p^3*q^4 + 2*a^2*p^3*q^2 - a^2*p*q^10 - 2*a^2*p*q^8 + 2*a^2*p*q^4 + a^2*p*q^2 + a*b*p^5*q^8 + 3*a*b*p^5*q^6 + 3*a*b*p^5*q^4 + a*b*p^5*q^2 - a*b*p^3*q^10 - 2*a*b*p^3*q^8 + 2*a*b*p^3*q^4 + a*b*p^3*q^2 + a*b*p*q^8 + 3*a*b*p*q^6 + 3*a*b*p*q^4 + a*b*p*q^2 + b^2*p^3*q^6 + 3*b^2*p^3*q^4 + 3*b^2*p^3*q^2 + b^2*p^3) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (0, 2, 2): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (1, 0, 0): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (-a) * hC + (b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (1, 0, 1): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (p^3*q^5 + p^3*q^3) * e12 + (-p^3*q^4) * e01 - (-a^2*p^8*q^8 - 2*a^2*p^8*q^6 - 2*a^2*p^8*q^4 - a^2*p^8*q^2 - a^2*p^4*q^8 - 2*a^2*p^4*q^6 - 2*a^2*p^4*q^4 - a^2*p^4*q^2 + a*b*p^8*q^8 + 2*a*b*p^8*q^6 + 2*a*b*p^8*q^4 + a*b*p^8*q^2 - 2*a*b*p^6*q^8 - 5*a*b*p^6*q^6 - 6*a*b*p^6*q^4 - 4*a*b*p^6*q^2 - a*b*p^6 + a*b*p^4*q^8 + 2*a*b*p^4*q^6 + 2*a*b*p^4*q^4 + a*b*p^4*q^2 + a*c*p^8*q^8 + 2*a*c*p^8*q^6 + 2*a*c*p^8*q^4 + a*c*p^8*q^2 + a*c*p^4*q^8 + 2*a*c*p^4*q^6 + 2*a*c*p^4*q^4 + a*c*p^4*q^2 + a*d*p^6*q^8 + 2*a*d*p^6*q^6 + 2*a*d*p^6*q^4 + a*d*p^6*q^2 + 2*b^2*p^6*q^8 + 5*b^2*p^6*q^6 + 6*b^2*p^6*q^4 + 4*b^2*p^6*q^2 + b^2*p^6 - b*c*p^8*q^8 - 2*b*c*p^8*q^6 - 2*b*c*p^8*q^4 - b*c*p^8*q^2 - b*c*p^4*q^8 - 2*b*c*p^4*q^6 - 2*b*c*p^4*q^4 - b*c*p^4*q^2 - b*d*p^6*q^8 - 2*b*d*p^6*q^6 - 2*b*d*p^6*q^4 - b*d*p^6*q^2) * hC - (a^2*p^6*q^10 + 2*a^2*p^6*q^8 + 2*a^2*p^6*q^6 + a^2*p^6*q^4 + a*b*p^8*q^10 + 3*a*b*p^8*q^8 + 4*a*b*p^8*q^6 + 3*a*b*p^8*q^4 + a*b*p^8*q^2 - a*b*p^6*q^10 - 2*a*b*p^6*q^8 - 2*a*b*p^6*q^6 - a*b*p^6*q^4 + a*b*p^4*q^10 + 3*a*b*p^4*q^8 + 4*a*b*p^4*q^6 + 3*a*b*p^4*q^4 + a*b*p^4*q^2 - a*c*p^6*q^10 - 2*a*c*p^6*q^8 - 2*a*c*p^6*q^6 - a*c*p^6*q^4 - b^2*p^8*q^10 - 3*b^2*p^8*q^8 - 4*b^2*p^8*q^6 - 3*b^2*p^8*q^4 - b^2*p^8*q^2 - b^2*p^4*q^10 - 3*b^2*p^4*q^8 - 4*b^2*p^4*q^6 - 3*b^2*p^4*q^4 - b^2*p^4*q^2 + b*c*p^6*q^10 + 2*b*c*p^6*q^8 + 2*b*c*p^6*q^6 + b*c*p^6*q^4) * hB - (-a^2*p^6*q^10 - 3*a^2*p^6*q^8 - 3*a^2*p^6*q^6 - a^2*p^6*q^4 - a^2*p^2*q^10 - 4*a^2*p^2*q^8 - 7*a^2*p^2*q^6 - 7*a^2*p^2*q^4 - 4*a^2*p^2*q^2 - a^2*p^2 - a^2*q^10 - 4*a^2*q^8 - 7*a^2*q^6 - 7*a^2*q^4 - 4*a^2*q^2 - a^2 + a*b*p^6*q^10 + 3*a*b*p^6*q^8 + 3*a*b*p^6*q^6 + a*b*p^6*q^4 + a*b*p^4*q^8 + 4*a*b*p^4*q^6 + 6*a*b*p^4*q^4 + 4*a*b*p^4*q^2 + a*b*p^4 + a*b*p^2*q^10 + 4*a*b*p^2*q^8 + 7*a*b*p^2*q^6 + 7*a*b*p^2*q^4 + 4*a*b*p^2*q^2 + a*b*p^2 - b^2*p^4*q^8 - 4*b^2*p^4*q^6 - 6*b^2*p^4*q^4 - 4*b^2*p^4*q^2 - b^2*p^4) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 0, 2): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (p^3*q^2 + p^3) * e12 + (-p^3*q) * e01 - (-a^2*p^8*q^7 - 2*a^2*p^8*q^5 - 2*a^2*p^8*q^3 - a^2*p^8*q - a^2*p^4*q^7 - 2*a^2*p^4*q^5 - 2*a^2*p^4*q^3 - a^2*p^4*q + a*b*p^8*q^7 + 2*a*b*p^8*q^5 + 2*a*b*p^8*q^3 + a*b*p^8*q - a*b*p^6*q^9 - 4*a*b*p^6*q^7 - 6*a*b*p^6*q^5 - 5*a*b*p^6*q^3 - 2*a*b*p^6*q + a*b*p^4*q^7 + 2*a*b*p^4*q^5 + 2*a*b*p^4*q^3 + a*b*p^4*q + a*c*p^8*q^7 + 2*a*c*p^8*q^5 + 2*a*c*p^8*q^3 + a*c*p^8*q + a*c*p^4*q^7 + 2*a*c*p^4*q^5 + 2*a*c*p^4*q^3 + a*c*p^4*q + a*d*p^6*q^7 + 2*a*d*p^6*q^5 + 2*a*d*p^6*q^3 + a*d*p^6*q + b^2*p^6*q^9 + 4*b^2*p^6*q^7 + 6*b^2*p^6*q^5 + 5*b^2*p^6*q^3 + 2*b^2*p^6*q - b*c*p^8*q^7 - 2*b*c*p^8*q^5 - 2*b*c*p^8*q^3 - b*c*p^8*q - b*c*p^4*q^7 - 2*b*c*p^4*q^5 - 2*b*c*p^4*q^3 - b*c*p^4*q - b*d*p^6*q^7 - 2*b*d*p^6*q^5 - 2*b*d*p^6*q^3 - b*d*p^6*q) * hC - (a^2*p^6*q^7 + 2*a^2*p^6*q^5 + 2*a^2*p^6*q^3 + a^2*p^6*q + a*b*p^8*q^9 + 3*a*b*p^8*q^7 + 4*a*b*p^8*q^5 + 3*a*b*p^8*q^3 + a*b*p^8*q - a*b*p^6*q^7 - 2*a*b*p^6*q^5 - 2*a*b*p^6*q^3 - a*b*p^6*q + a*b*p^4*q^9 + 3*a*b*p^4*q^7 + 4*a*b*p^4*q^5 + 3*a*b*p^4*q^3 + a*b*p^4*q - a*c*p^6*q^7 - 2*a*c*p^6*q^5 - 2*a*c*p^6*q^3 - a*c*p^6*q - b^2*p^8*q^9 - 3*b^2*p^8*q^7 - 4*b^2*p^8*q^5 - 3*b^2*p^8*q^3 - b^2*p^8*q - b^2*p^4*q^9 - 3*b^2*p^4*q^7 - 4*b^2*p^4*q^5 - 3*b^2*p^4*q^3 - b^2*p^4*q + b*c*p^6*q^7 + 2*b*c*p^6*q^5 + 2*b*c*p^6*q^3 + b*c*p^6*q) * hB - (-a^2*p^6*q^7 - 3*a^2*p^6*q^5 - 3*a^2*p^6*q^3 - a^2*p^6*q - a^2*p^2*q^11 - 4*a^2*p^2*q^9 - 7*a^2*p^2*q^7 - 7*a^2*p^2*q^5 - 4*a^2*p^2*q^3 - a^2*p^2*q - a^2*q^11 - 4*a^2*q^9 - 7*a^2*q^7 - 7*a^2*q^5 - 4*a^2*q^3 - a^2*q + a*b*p^6*q^7 + 3*a*b*p^6*q^5 + 3*a*b*p^6*q^3 + a*b*p^6*q + a*b*p^4*q^11 + 4*a*b*p^4*q^9 + 6*a*b*p^4*q^7 + 4*a*b*p^4*q^5 + a*b*p^4*q^3 + a*b*p^2*q^11 + 4*a*b*p^2*q^9 + 7*a*b*p^2*q^7 + 7*a*b*p^2*q^5 + 4*a*b*p^2*q^3 + a*b*p^2*q - b^2*p^4*q^11 - 4*b^2*p^4*q^9 - 6*b^2*p^4*q^7 - 4*b^2*p^4*q^5 - b^2*p^4*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 1, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-p*q^5) * e12 + (-p*q^2) * e01 - (a^2*p^6*q^6 + a^2*p^6*q^4 + a^2*p^6*q^2 + a^2*p^4*q^10 + a^2*p^4*q^8 + 2*a^2*p^4*q^6 + a^2*p^4*q^4 + a^2*p^4*q^2 + a^2*p^2*q^6 + a^2*p^2*q^4 + a^2*p^2*q^2 - a*b*p^6*q^6 - a*b*p^6*q^4 - a*b*p^6*q^2 - a*b*p^4*q^10 + a*b*p^4*q^4 - a*b*p^2*q^6 - a*b*p^2*q^4 - a*b*p^2*q^2 + a*c*p^6*q^8 - a*c*p^6*q^2 - 2*a*c*p^4*q^10 - 2*a*c*p^4*q^8 - 4*a*c*p^4*q^6 - 2*a*c*p^4*q^4 - 2*a*c*p^4*q^2 + a*c*p^2*q^8 - a*c*p^2*q^2 - a*d*p^6*q^8 - a*d*p^6*q^6 - a*d*p^6*q^4 + a*d*p^4*q^10 - a*d*p^4*q^4 - a*d*p^2*q^8 - a*d*p^2*q^6 - a*d*p^2*q^4 - b^2*p^4*q^8 - 2*b^2*p^4*q^6 - 2*b^2*p^4*q^4 - b^2*p^4*q^2 + b*c*p^6*q^6 + b*c*p^6*q^4 + b*c*p^6*q^2 + 2*b*c*p^4*q^10 + 4*b*c*p^4*q^8 + 6*b*c*p^4*q^6 + 4*b*c*p^4*q^4 + 2*b*c*p^4*q^2 + b*c*p^2*q^6 + b*c*p^2*q^4 + b*c*p^2*q^2 - b*d*p^4*q^10 - 2*b*d*p^4*q^8 - 2*b*d*p^4*q^6 - b*d*p^4*q^4 - c^2*p^6*q^8 - c^2*p^6*q^6 - c^2*p^6*q^4 - 2*c^2*p^4*q^8 - 2*c^2*p^4*q^6 - 2*c^2*p^4*q^4 - c^2*p^2*q^8 - c^2*p^2*q^6 - c^2*p^2*q^4 + c*d*p^6*q^8 + c*d*p^6*q^6 + c*d*p^6*q^4 + 2*c*d*p^4*q^8 + 2*c*d*p^4*q^6 + 2*c*d*p^4*q^4 + c*d*p^2*q^8 + c*d*p^2*q^6 + c*d*p^2*q^4) * hC - (a^2*p^4*q^8 + 2*a^2*p^4*q^6 + 2*a^2*p^4*q^4 + a^2*p^4*q^2 + a*b*p^4*q^6 + 2*a*b*p^4*q^4 + 2*a*b*p^4*q^2 + a*b*p^4 - a*c*p^4*q^8 - 2*a*c*p^4*q^6 - 2*a*c*p^4*q^4 - a*c*p^4*q^2 - b^2*p^4*q^8 - 3*b^2*p^4*q^6 - 4*b^2*p^4*q^4 - 3*b^2*p^4*q^2 - b^2*p^4 + b*c*p^4*q^8 + 2*b*c*p^4*q^6 + 2*b*c*p^4*q^4 + b*c*p^4*q^2) * hB - (-a^2*p^4*q^8 - 3*a^2*p^4*q^6 - 3*a^2*p^4*q^4 - a^2*p^4*q^2 - a^2*p^2*q^10 - 4*a^2*p^2*q^8 - 7*a^2*p^2*q^6 - 7*a^2*p^2*q^4 - 4*a^2*p^2*q^2 - a^2*p^2 - a^2*q^10 - 4*a^2*q^8 - 7*a^2*q^6 - 7*a^2*q^4 - 4*a^2*q^2 - a^2 + a*b*p^4*q^8 + 3*a*b*p^4*q^6 + 3*a*b*p^4*q^4 + a*b*p^4*q^2 + a*b*p^2*q^10 + 3*a*b*p^2*q^8 + 4*a*b*p^2*q^6 + 4*a*b*p^2*q^4 + 3*a*b*p^2*q^2 + a*b*p^2 + b^2*p^2*q^8 + 3*b^2*p^2*q^6 + 3*b^2*p^2*q^4 + b^2*p^2*q^2) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 1, 1): product line
  · have h : (q^2) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (1, 1, 2): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (p^2*q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*p^2*q^2) * hC + (-b*p^2) * hB + (-a*q^4 + a) * hA + (a^2*q^2 + a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (p^3*q^2) * e01 + (p^3*q^5) * e12 - (a^2*p^8*q^6 + a^2*p^8*q^4 + a^2*p^8*q^2 + a^2*p^6*q^10 + a^2*p^6*q^8 + 2*a^2*p^6*q^6 + a^2*p^6*q^4 + a^2*p^6*q^2 + a^2*p^4*q^6 + a^2*p^4*q^4 + a^2*p^4*q^2 + a*b*p^8*q^10 + 2*a*b*p^8*q^8 + a*b*p^8*q^6 - a*b*p^8*q^2 - a*b*p^6*q^12 - 2*a*b*p^6*q^10 + a*b*p^6*q^6 + 2*a*b*p^6*q^4 + a*b*p^4*q^10 + 2*a*b*p^4*q^8 + a*b*p^4*q^6 - a*b*p^4*q^2 + a*c*p^8*q^8 - a*c*p^8*q^2 - 2*a*c*p^6*q^10 - 2*a*c*p^6*q^8 - 4*a*c*p^6*q^6 - 2*a*c*p^6*q^4 - 2*a*c*p^6*q^2 + a*c*p^4*q^8 - a*c*p^4*q^2 - a*d*p^8*q^8 - a*d*p^8*q^6 - a*d*p^8*q^4 + a*d*p^6*q^10 - a*d*p^6*q^4 - a*d*p^4*q^8 - a*d*p^4*q^6 - a*d*p^4*q^4 + b^2*p^6*q^12 + 3*b^2*p^6*q^10 + 3*b^2*p^6*q^8 + b^2*p^6*q^6 - b^2*p^6*q^4 - b^2*p^6*q^2 - b*c*p^8*q^10 - 2*b*c*p^8*q^8 - b*c*p^8*q^6 + b*c*p^8*q^2 + 2*b*c*p^6*q^6 + 2*b*c*p^6*q^4 + 2*b*c*p^6*q^2 - b*c*p^4*q^10 - 2*b*c*p^4*q^8 - b*c*p^4*q^6 + b*c*p^4*q^2 - b*d*p^6*q^10 - 2*b*d*p^6*q^8 - 2*b*d*p^6*q^6 - b*d*p^6*q^4 - c^2*p^8*q^8 - c^2*p^8*q^6 - c^2*p^8*q^4 - 2*c^2*p^6*q^8 - 2*c^2*p^6*q^6 - 2*c^2*p^6*q^4 - c^2*p^4*q^8 - c^2*p^4*q^6 - c^2*p^4*q^4 + c*d*p^8*q^8 + c*d*p^8*q^6 + c*d*p^8*q^4 + 2*c*d*p^6*q^8 + 2*c*d*p^6*q^6 + 2*c*d*p^6*q^4 + c*d*p^4*q^8 + c*d*p^4*q^6 + c*d*p^4*q^4) * hC - (-a^2*p^6*q^8 - 2*a^2*p^6*q^6 - 2*a^2*p^6*q^4 - a^2*p^6*q^2 - a*b*p^8*q^8 - 2*a*b*p^8*q^6 - 2*a*b*p^8*q^4 - a*b*p^8*q^2 + 2*a*b*p^6*q^10 + 4*a*b*p^6*q^8 + 3*a*b*p^6*q^6 - 2*a*b*p^6*q^2 - a*b*p^6 - a*b*p^4*q^8 - 2*a*b*p^4*q^6 - 2*a*b*p^4*q^4 - a*b*p^4*q^2 + a*c*p^6*q^8 + 2*a*c*p^6*q^6 + 2*a*c*p^6*q^4 + a*c*p^6*q^2 + b^2*p^8*q^10 + 2*b^2*p^8*q^8 + b^2*p^8*q^6 - b^2*p^8*q^4 - 2*b^2*p^8*q^2 - b^2*p^8 - b^2*p^6*q^8 - 3*b^2*p^6*q^6 - 4*b^2*p^6*q^4 - 3*b^2*p^6*q^2 - b^2*p^6 + b^2*p^4*q^10 + 2*b^2*p^4*q^8 + b^2*p^4*q^6 - b^2*p^4*q^4 - 2*b^2*p^4*q^2 - b^2*p^4 + b*c*p^8*q^8 + 2*b*c*p^8*q^6 + 2*b*c*p^8*q^4 + b*c*p^8*q^2 + b*c*p^6*q^8 + 2*b*c*p^6*q^6 + 2*b*c*p^6*q^4 + b*c*p^6*q^2 + b*c*p^4*q^8 + 2*b*c*p^4*q^6 + 2*b*c*p^4*q^4 + b*c*p^4*q^2) * hB - (a^2*p^6*q^8 + 3*a^2*p^6*q^6 + 3*a^2*p^6*q^4 + a^2*p^6*q^2 - a^2*p^2*q^14 - 2*a^2*p^2*q^12 + 3*a^2*p^2*q^8 + 3*a^2*p^2*q^6 - 2*a^2*p^2*q^2 - a^2*p^2 - a^2*q^14 - 2*a^2*q^12 + 3*a^2*q^8 + 3*a^2*q^6 - 2*a^2*q^2 - a^2 - a*b*p^6*q^12 - 3*a*b*p^6*q^10 - 4*a*b*p^6*q^8 - 3*a*b*p^6*q^6 + 2*a*b*p^6*q^2 + a*b*p^6 + a*b*p^4*q^14 + 2*a*b*p^4*q^12 - 2*a*b*p^4*q^8 + 3*a*b*p^4*q^4 + 3*a*b*p^4*q^2 + a*b*p^4 + a*b*p^2*q^14 + 2*a*b*p^2*q^12 - 3*a*b*p^2*q^8 - 3*a*b*p^2*q^6 + 2*a*b*p^2*q^2 + a*b*p^2 - b^2*p^4*q^14 - 3*b^2*p^4*q^12 - 3*b^2*p^4*q^10 - b^2*p^4*q^8) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (1, 2, 0): no braided solution
  · exfalso
    have h : a ^ 3 * ((p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-p) * e12 + (-p*q^3) * e01 - (a^2*p^6*q^9 + a^2*p^6*q^7 + a^2*p^6*q^5 + a^2*p^4*q^9 + a^2*p^4*q^7 + 2*a^2*p^4*q^5 + a^2*p^4*q^3 + a^2*p^4*q + a^2*p^2*q^9 + a^2*p^2*q^7 + a^2*p^2*q^5 - a*b*p^6*q^9 - a*b*p^6*q^7 - a*b*p^6*q^5 + a*b*p^4*q^7 - a*b*p^4*q - a*b*p^2*q^9 - a*b*p^2*q^7 - a*b*p^2*q^5 - a*c*p^6*q^9 + a*c*p^6*q^3 - 2*a*c*p^4*q^9 - 2*a*c*p^4*q^7 - 4*a*c*p^4*q^5 - 2*a*c*p^4*q^3 - 2*a*c*p^4*q - a*c*p^2*q^9 + a*c*p^2*q^3 - a*d*p^6*q^7 - a*d*p^6*q^5 - a*d*p^6*q^3 - a*d*p^4*q^7 + a*d*p^4*q - a*d*p^2*q^7 - a*d*p^2*q^5 - a*d*p^2*q^3 - b^2*p^4*q^9 - 2*b^2*p^4*q^7 - 2*b^2*p^4*q^5 - b^2*p^4*q^3 + b*c*p^6*q^9 + b*c*p^6*q^7 + b*c*p^6*q^5 + 2*b*c*p^4*q^9 + 4*b*c*p^4*q^7 + 6*b*c*p^4*q^5 + 4*b*c*p^4*q^3 + 2*b*c*p^4*q + b*c*p^2*q^9 + b*c*p^2*q^7 + b*c*p^2*q^5 - b*d*p^4*q^7 - 2*b*d*p^4*q^5 - 2*b*d*p^4*q^3 - b*d*p^4*q - c^2*p^6*q^7 - c^2*p^6*q^5 - c^2*p^6*q^3 - 2*c^2*p^4*q^7 - 2*c^2*p^4*q^5 - 2*c^2*p^4*q^3 - c^2*p^2*q^7 - c^2*p^2*q^5 - c^2*p^2*q^3 + c*d*p^6*q^7 + c*d*p^6*q^5 + c*d*p^6*q^3 + 2*c*d*p^4*q^7 + 2*c*d*p^4*q^5 + 2*c*d*p^4*q^3 + c*d*p^2*q^7 + c*d*p^2*q^5 + c*d*p^2*q^3) * hC - (a^2*p^4*q^7 + 2*a^2*p^4*q^5 + 2*a^2*p^4*q^3 + a^2*p^4*q + a*b*p^4*q^9 + 2*a*b*p^4*q^7 + 2*a*b*p^4*q^5 + a*b*p^4*q^3 - a*c*p^4*q^7 - 2*a*c*p^4*q^5 - 2*a*c*p^4*q^3 - a*c*p^4*q - b^2*p^4*q^9 - 3*b^2*p^4*q^7 - 4*b^2*p^4*q^5 - 3*b^2*p^4*q^3 - b^2*p^4*q + b*c*p^4*q^7 + 2*b*c*p^4*q^5 + 2*b*c*p^4*q^3 + b*c*p^4*q) * hB - (-a^2*p^4*q^9 - 3*a^2*p^4*q^7 - 3*a^2*p^4*q^5 - a^2*p^4*q^3 - a^2*p^2*q^11 - 4*a^2*p^2*q^9 - 7*a^2*p^2*q^7 - 7*a^2*p^2*q^5 - 4*a^2*p^2*q^3 - a^2*p^2*q - a^2*q^11 - 4*a^2*q^9 - 7*a^2*q^7 - 7*a^2*q^5 - 4*a^2*q^3 - a^2*q + a*b*p^4*q^9 + 3*a*b*p^4*q^7 + 3*a*b*p^4*q^5 + a*b*p^4*q^3 + a*b*p^2*q^11 + 3*a*b*p^2*q^9 + 4*a*b*p^2*q^7 + 4*a*b*p^2*q^5 + 3*a*b*p^2*q^3 + a*b*p^2*q + b^2*p^2*q^9 + 3*b^2*p^2*q^7 + 3*b^2*p^2*q^5 + b^2*p^2*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (1, 2, 1): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (p^2*q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*p^2) * hC + (-b*p^2*q^2) * hB + (a*q^4 - a) * hA + (-a^2*q^2 - a^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * ((p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (p^3*q^6) * e01 + (p^3*q^3) * e12 - (a^2*p^8*q^10 + a^2*p^8*q^8 + a^2*p^8*q^6 + a^2*p^6*q^10 + a^2*p^6*q^8 + 2*a^2*p^6*q^6 + a^2*p^6*q^4 + a^2*p^6*q^2 + a^2*p^4*q^10 + a^2*p^4*q^8 + a^2*p^4*q^6 - a*b*p^8*q^10 + a*b*p^8*q^6 + 2*a*b*p^8*q^4 + a*b*p^8*q^2 + 2*a*b*p^6*q^8 + a*b*p^6*q^6 - 2*a*b*p^6*q^2 - a*b*p^6 - a*b*p^4*q^10 + a*b*p^4*q^6 + 2*a*b*p^4*q^4 + a*b*p^4*q^2 - a*c*p^8*q^10 + a*c*p^8*q^4 - 2*a*c*p^6*q^10 - 2*a*c*p^6*q^8 - 4*a*c*p^6*q^6 - 2*a*c*p^6*q^4 - 2*a*c*p^6*q^2 - a*c*p^4*q^10 + a*c*p^4*q^4 - a*d*p^8*q^8 - a*d*p^8*q^6 - a*d*p^8*q^4 - a*d*p^6*q^8 + a*d*p^6*q^2 - a*d*p^4*q^8 - a*d*p^4*q^6 - a*d*p^4*q^4 - b^2*p^6*q^10 - b^2*p^6*q^8 + b^2*p^6*q^6 + 3*b^2*p^6*q^4 + 3*b^2*p^6*q^2 + b^2*p^6 + b*c*p^8*q^10 - b*c*p^8*q^6 - 2*b*c*p^8*q^4 - b*c*p^8*q^2 + 2*b*c*p^6*q^10 + 2*b*c*p^6*q^8 + 2*b*c*p^6*q^6 + b*c*p^4*q^10 - b*c*p^4*q^6 - 2*b*c*p^4*q^4 - b*c*p^4*q^2 - b*d*p^6*q^8 - 2*b*d*p^6*q^6 - 2*b*d*p^6*q^4 - b*d*p^6*q^2 - c^2*p^8*q^8 - c^2*p^8*q^6 - c^2*p^8*q^4 - 2*c^2*p^6*q^8 - 2*c^2*p^6*q^6 - 2*c^2*p^6*q^4 - c^2*p^4*q^8 - c^2*p^4*q^6 - c^2*p^4*q^4 + c*d*p^8*q^8 + c*d*p^8*q^6 + c*d*p^8*q^4 + 2*c*d*p^6*q^8 + 2*c*d*p^6*q^6 + 2*c*d*p^6*q^4 + c*d*p^4*q^8 + c*d*p^4*q^6 + c*d*p^4*q^4) * hC - (-a^2*p^6*q^10 - 2*a^2*p^6*q^8 - 2*a^2*p^6*q^6 - a^2*p^6*q^4 - a*b*p^8*q^10 - 2*a*b*p^8*q^8 - 2*a*b*p^8*q^6 - a*b*p^8*q^4 - a*b*p^6*q^12 - 2*a*b*p^6*q^10 + 3*a*b*p^6*q^6 + 4*a*b*p^6*q^4 + 2*a*b*p^6*q^2 - a*b*p^4*q^10 - 2*a*b*p^4*q^8 - 2*a*b*p^4*q^6 - a*b*p^4*q^4 + a*c*p^6*q^10 + 2*a*c*p^6*q^8 + 2*a*c*p^6*q^6 + a*c*p^6*q^4 - b^2*p^8*q^12 - 2*b^2*p^8*q^10 - b^2*p^8*q^8 + b^2*p^8*q^6 + 2*b^2*p^8*q^4 + b^2*p^8*q^2 - b^2*p^6*q^12 - 3*b^2*p^6*q^10 - 4*b^2*p^6*q^8 - 3*b^2*p^6*q^6 - b^2*p^6*q^4 - b^2*p^4*q^12 - 2*b^2*p^4*q^10 - b^2*p^4*q^8 + b^2*p^4*q^6 + 2*b^2*p^4*q^4 + b^2*p^4*q^2 + b*c*p^8*q^10 + 2*b*c*p^8*q^8 + 2*b*c*p^8*q^6 + b*c*p^8*q^4 + b*c*p^6*q^10 + 2*b*c*p^6*q^8 + 2*b*c*p^6*q^6 + b*c*p^6*q^4 + b*c*p^4*q^10 + 2*b*c*p^4*q^8 + 2*b*c*p^4*q^6 + b*c*p^4*q^4) * hB - (a^2*p^6*q^12 + 3*a^2*p^6*q^10 + 3*a^2*p^6*q^8 + a^2*p^6*q^6 - a^2*p^2*q^14 - 2*a^2*p^2*q^12 + 3*a^2*p^2*q^8 + 3*a^2*p^2*q^6 - 2*a^2*p^2*q^2 - a^2*p^2 - a^2*q^14 - 2*a^2*q^12 + 3*a^2*q^8 + 3*a^2*q^6 - 2*a^2*q^2 - a^2 + a*b*p^6*q^14 + 2*a*b*p^6*q^12 - 3*a*b*p^6*q^8 - 4*a*b*p^6*q^6 - 3*a*b*p^6*q^4 - a*b*p^6*q^2 + a*b*p^4*q^14 + 3*a*b*p^4*q^12 + 3*a*b*p^4*q^10 - 2*a*b*p^4*q^6 + 2*a*b*p^4*q^2 + a*b*p^4 + a*b*p^2*q^14 + 2*a*b*p^2*q^12 - 3*a*b*p^2*q^8 - 3*a*b*p^2*q^6 + 2*a*b*p^2*q^2 + a*b*p^2 - b^2*p^4*q^6 - 3*b^2*p^4*q^4 - 3*b^2*p^4*q^2 - b^2*p^4) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (1, 2, 2): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (2, 0, 0): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (-a) * hC + (b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (2, 0, 1): no braided solution
  · exfalso
    have h : a ^ 3 * (p^5 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-q^5) * e12 + (-q^2) * e01 - (-a^2*p^5*q^4 - a^2*p^5*q^2 - a^2*p^5 - a^2*p^3*q^8 - a^2*p^3*q^6 - 2*a^2*p^3*q^4 - a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^4 - a^2*p*q^2 - a^2*p - a*b*p^5*q^6 - a*b*p^5*q^4 - a*b*p^5*q^2 + 2*a*b*p^3*q^8 + a*b*p^3*q^6 - 2*a*b*p^3*q^2 - a*b*p^3 - a*b*p*q^6 - a*b*p*q^4 - a*b*p*q^2 - a*c*p^5*q^6 + a*c*p^5 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 4*a*c*p^3*q^4 + 2*a*c*p^3*q^2 + 2*a*c*p^3 - a*c*p*q^6 + a*c*p + a*d*p^5*q^6 + a*d*p^5*q^4 + a*d*p^5*q^2 - a*d*p^3*q^8 + a*d*p^3*q^2 + a*d*p*q^6 + a*d*p*q^4 + a*d*p*q^2 - b^2*p^3*q^8 - 2*b^2*p^3*q^6 - 2*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^6 + b*c*p^5*q^4 + b*c*p^5*q^2 - 2*b*c*p^3*q^8 - 2*b*c*p^3*q^6 - 2*b*c*p^3*q^4 + b*c*p*q^6 + b*c*p*q^4 + b*c*p*q^2 + b*d*p^3*q^8 + 2*b*d*p^3*q^6 + 2*b*d*p^3*q^4 + b*d*p^3*q^2 + c^2*p^5*q^6 + c^2*p^5*q^4 + c^2*p^5*q^2 + 2*c^2*p^3*q^6 + 2*c^2*p^3*q^4 + 2*c^2*p^3*q^2 + c^2*p*q^6 + c^2*p*q^4 + c^2*p*q^2 - c*d*p^5*q^6 - c*d*p^5*q^4 - c*d*p^5*q^2 - 2*c*d*p^3*q^6 - 2*c*d*p^3*q^4 - 2*c*d*p^3*q^2 - c*d*p*q^6 - c*d*p*q^4 - c*d*p*q^2) * hC - (a^2*p^3*q^8 + 2*a^2*p^3*q^6 + 2*a^2*p^3*q^4 + a^2*p^3*q^2 + a*b*p^5*q^6 + 2*a*b*p^5*q^4 + 2*a*b*p^5*q^2 + a*b*p^5 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 + 4*a*b*p^3*q^6 + 5*a*b*p^3*q^4 + 4*a*b*p^3*q^2 + 2*a*b*p^3 + a*b*p*q^6 + 2*a*b*p*q^4 + 2*a*b*p*q^2 + a*b*p + a*c*p^3*q^10 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + a*c*p^3*q^4 - b^2*p^3*q^10 - 3*b^2*p^3*q^8 - 4*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^8 + 2*b*c*p^5*q^6 + 2*b*c*p^5*q^4 + b*c*p^5*q^2 - b*c*p^3*q^10 + 2*b*c*p^3*q^6 + 3*b*c*p^3*q^4 + 2*b*c*p^3*q^2 + b*c*p*q^8 + 2*b*c*p*q^6 + 2*b*c*p*q^4 + b*c*p*q^2) * hB - (-a^2*p^5*q^10 - 4*a^2*p^5*q^8 - 7*a^2*p^5*q^6 - 7*a^2*p^5*q^4 - 4*a^2*p^5*q^2 - a^2*p^5 - a^2*p^3*q^10 - 4*a^2*p^3*q^8 - 7*a^2*p^3*q^6 - 7*a^2*p^3*q^4 - 4*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^8 - 3*a^2*p*q^6 - 3*a^2*p*q^4 - a^2*p*q^2 + a*b*p^3*q^10 + 3*a*b*p^3*q^8 + 4*a*b*p^3*q^6 + 4*a*b*p^3*q^4 + 3*a*b*p^3*q^2 + a*b*p^3 + a*b*p*q^8 + 3*a*b*p*q^6 + 3*a*b*p*q^4 + a*b*p*q^2 + b^2*p^3*q^8 + 3*b^2*p^3*q^6 + 3*b^2*p^3*q^4 + b^2*p^3*q^2) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 0, 2): no braided solution
  · exfalso
    have h : a ^ 3 * (p^5 * (p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (-1) * e12 + (-q^3) * e01 - (-a^2*p^5*q^9 - a^2*p^5*q^7 - a^2*p^5*q^5 - a^2*p^3*q^9 - a^2*p^3*q^7 - 2*a^2*p^3*q^5 - a^2*p^3*q^3 - a^2*p^3*q - a^2*p*q^9 - a^2*p*q^7 - a^2*p*q^5 - a*b*p^5*q^7 - a*b*p^5*q^5 - a*b*p^5*q^3 - a*b*p^3*q^9 - 2*a*b*p^3*q^7 + a*b*p^3*q^3 + 2*a*b*p^3*q - a*b*p*q^7 - a*b*p*q^5 - a*b*p*q^3 + a*c*p^5*q^9 - a*c*p^5*q^3 + 2*a*c*p^3*q^9 + 2*a*c*p^3*q^7 + 4*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + 2*a*c*p^3*q + a*c*p*q^9 - a*c*p*q^3 + a*d*p^5*q^7 + a*d*p^5*q^5 + a*d*p^5*q^3 + a*d*p^3*q^7 - a*d*p^3*q + a*d*p*q^7 + a*d*p*q^5 + a*d*p*q^3 - b^2*p^3*q^7 - 2*b^2*p^3*q^5 - 2*b^2*p^3*q^3 - b^2*p^3*q + b*c*p^5*q^7 + b*c*p^5*q^5 + b*c*p^5*q^3 - 2*b*c*p^3*q^5 - 2*b*c*p^3*q^3 - 2*b*c*p^3*q + b*c*p*q^7 + b*c*p*q^5 + b*c*p*q^3 + b*d*p^3*q^7 + 2*b*d*p^3*q^5 + 2*b*d*p^3*q^3 + b*d*p^3*q + c^2*p^5*q^7 + c^2*p^5*q^5 + c^2*p^5*q^3 + 2*c^2*p^3*q^7 + 2*c^2*p^3*q^5 + 2*c^2*p^3*q^3 + c^2*p*q^7 + c^2*p*q^5 + c^2*p*q^3 - c*d*p^5*q^7 - c*d*p^5*q^5 - c*d*p^5*q^3 - 2*c*d*p^3*q^7 - 2*c*d*p^3*q^5 - 2*c*d*p^3*q^3 - c*d*p*q^7 - c*d*p*q^5 - c*d*p*q^3) * hC - (a^2*p^3*q^9 + 2*a^2*p^3*q^7 + 2*a^2*p^3*q^5 + a^2*p^3*q^3 + a*b*p^5*q^11 + 2*a*b*p^5*q^9 + 2*a*b*p^5*q^7 + a*b*p^5*q^5 + 2*a*b*p^3*q^11 + 4*a*b*p^3*q^9 + 5*a*b*p^3*q^7 + 4*a*b*p^3*q^5 + 2*a*b*p^3*q^3 + a*b*p^3*q + a*b*p*q^11 + 2*a*b*p*q^9 + 2*a*b*p*q^7 + a*b*p*q^5 + a*c*p^3*q^7 + 2*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + a*c*p^3*q - b^2*p^3*q^9 - 3*b^2*p^3*q^7 - 4*b^2*p^3*q^5 - 3*b^2*p^3*q^3 - b^2*p^3*q + b*c*p^5*q^9 + 2*b*c*p^5*q^7 + 2*b*c*p^5*q^5 + b*c*p^5*q^3 + 2*b*c*p^3*q^9 + 3*b*c*p^3*q^7 + 2*b*c*p^3*q^5 - b*c*p^3*q + b*c*p*q^9 + 2*b*c*p*q^7 + 2*b*c*p*q^5 + b*c*p*q^3) * hB - (-a^2*p^5*q^11 - 4*a^2*p^5*q^9 - 7*a^2*p^5*q^7 - 7*a^2*p^5*q^5 - 4*a^2*p^5*q^3 - a^2*p^5*q - a^2*p^3*q^11 - 4*a^2*p^3*q^9 - 7*a^2*p^3*q^7 - 7*a^2*p^3*q^5 - 4*a^2*p^3*q^3 - a^2*p^3*q - a^2*p*q^9 - 3*a^2*p*q^7 - 3*a^2*p*q^5 - a^2*p*q^3 + a*b*p^3*q^11 + 3*a*b*p^3*q^9 + 4*a*b*p^3*q^7 + 4*a*b*p^3*q^5 + 3*a*b*p^3*q^3 + a*b*p^3*q + a*b*p*q^9 + 3*a*b*p*q^7 + 3*a*b*p*q^5 + a*b*p*q^3 + b^2*p^3*q^9 + 3*b^2*p^3*q^7 + 3*b^2*p^3*q^5 + b^2*p^3*q^3) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 1, 0): no braided solution
  · exfalso
    have h : a ^ 3 * (p^3 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (q^5 + q^3) * e12 + (-q^4) * e01 - (a^2*p^5*q^10 + 2*a^2*p^5*q^8 + 2*a^2*p^5*q^6 + a^2*p^5*q^4 + a^2*p*q^10 + 2*a^2*p*q^8 + 2*a^2*p*q^6 + a^2*p*q^4 - a*b*p^5*q^10 - 2*a*b*p^5*q^8 - 2*a*b*p^5*q^6 - a*b*p^5*q^4 + a*b*p^3*q^10 + 2*a*b*p^3*q^8 + 2*a*b*p^3*q^6 + a*b*p^3*q^4 - a*b*p*q^10 - 2*a*b*p*q^8 - 2*a*b*p*q^6 - a*b*p*q^4 - a*c*p^5*q^10 - 2*a*c*p^5*q^8 - 2*a*c*p^5*q^6 - a*c*p^5*q^4 - a*c*p*q^10 - 2*a*c*p*q^8 - 2*a*c*p*q^6 - a*c*p*q^4 - a*d*p^3*q^10 - 2*a*d*p^3*q^8 - 2*a*d*p^3*q^6 - a*d*p^3*q^4 - b^2*p^3*q^10 - 2*b^2*p^3*q^8 - 2*b^2*p^3*q^6 - b^2*p^3*q^4 + b*c*p^5*q^10 + 2*b*c*p^5*q^8 + 2*b*c*p^5*q^6 + b*c*p^5*q^4 + b*c*p*q^10 + 2*b*c*p*q^8 + 2*b*c*p*q^6 + b*c*p*q^4 + b*d*p^3*q^10 + 2*b*d*p^3*q^8 + 2*b*d*p^3*q^6 + b*d*p^3*q^4) * hC - (-2*a^2*p^3*q^8 - 5*a^2*p^3*q^6 - 6*a^2*p^3*q^4 - 4*a^2*p^3*q^2 - a^2*p^3 + 2*a*b*p^3*q^8 + 5*a*b*p^3*q^6 + 6*a*b*p^3*q^4 + 4*a*b*p^3*q^2 + a*b*p^3 + a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 2*a*c*p^3*q^4 + a*c*p^3*q^2 - b*c*p^3*q^8 - 2*b*c*p^3*q^6 - 2*b*c*p^3*q^4 - b*c*p^3*q^2) * hB - (-a^2*p^3*q^10 - 4*a^2*p^3*q^8 - 7*a^2*p^3*q^6 - 7*a^2*p^3*q^4 - 4*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^10 - 3*a^2*p*q^8 - 3*a^2*p*q^6 - a^2*p*q^4 - a*b*p^3*q^10 - 3*a*b*p^3*q^8 - 3*a*b*p^3*q^6 - a*b*p^3*q^4 + a*b*p*q^10 + 3*a*b*p*q^8 + 3*a*b*p*q^6 + a*b*p*q^4 + b^2*p^3*q^10 + 3*b^2*p^3*q^8 + 3*b^2*p^3*q^6 + b^2*p^3*q^4) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 1, 1): product line
  · have h : (q^2) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
  -- case (2, 1, 2): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a*q^2) * hC + (-b) * hB + (-a*q^4 + a) * hA + (a^2*p^2*q^2 + a^2*p^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * (p^3 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (q^6) * e01 + (q^3) * e12 - (a^2*p^5*q^12 + a^2*p^5*q^10 + a^2*p^5*q^8 + a^2*p^3*q^12 + a^2*p^3*q^10 + 2*a^2*p^3*q^8 + a^2*p^3*q^6 + a^2*p^3*q^4 + a^2*p*q^12 + a^2*p*q^10 + a^2*p*q^8 + a*b*p^5*q^10 + a*b*p^5*q^8 + a*b*p^5*q^6 + a*b*p^3*q^12 + 2*a*b*p^3*q^10 - a*b*p^3*q^6 - 2*a*b*p^3*q^4 + a*b*p*q^10 + a*b*p*q^8 + a*b*p*q^6 - a*c*p^5*q^12 + a*c*p^5*q^6 - 2*a*c*p^3*q^12 - 2*a*c*p^3*q^10 - 4*a*c*p^3*q^8 - 2*a*c*p^3*q^6 - 2*a*c*p^3*q^4 - a*c*p*q^12 + a*c*p*q^6 - a*d*p^5*q^10 - a*d*p^5*q^8 - a*d*p^5*q^6 - a*d*p^3*q^10 + a*d*p^3*q^4 - a*d*p*q^10 - a*d*p*q^8 - a*d*p*q^6 + b^2*p^3*q^10 + 2*b^2*p^3*q^8 + 2*b^2*p^3*q^6 + b^2*p^3*q^4 - b*c*p^5*q^10 - b*c*p^5*q^8 - b*c*p^5*q^6 + 2*b*c*p^3*q^8 + 2*b*c*p^3*q^6 + 2*b*c*p^3*q^4 - b*c*p*q^10 - b*c*p*q^8 - b*c*p*q^6 - b*d*p^3*q^10 - 2*b*d*p^3*q^8 - 2*b*d*p^3*q^6 - b*d*p^3*q^4 - c^2*p^5*q^10 - c^2*p^5*q^8 - c^2*p^5*q^6 - 2*c^2*p^3*q^10 - 2*c^2*p^3*q^8 - 2*c^2*p^3*q^6 - c^2*p*q^10 - c^2*p*q^8 - c^2*p*q^6 + c*d*p^5*q^10 + c*d*p^5*q^8 + c*d*p^5*q^6 + 2*c*d*p^3*q^10 + 2*c*d*p^3*q^8 + 2*c*d*p^3*q^6 + c*d*p*q^10 + c*d*p*q^8 + c*d*p*q^6) * hC - (a^2*p^3*q^10 + a^2*p^3*q^8 - a^2*p^3*q^6 - 3*a^2*p^3*q^4 - 3*a^2*p^3*q^2 - a^2*p^3 + a*b*p^5*q^12 + a*b*p^5*q^10 - a*b*p^5*q^8 - 3*a*b*p^5*q^6 - 3*a*b*p^5*q^4 - a*b*p^5*q^2 + 2*a*b*p^3*q^12 + 2*a*b*p^3*q^10 - a*b*p^3*q^6 + 2*a*b*p^3*q^2 + a*b*p^3 + a*b*p*q^12 + a*b*p*q^10 - a*b*p*q^8 - 3*a*b*p*q^6 - 3*a*b*p*q^4 - a*b*p*q^2 + a*c*p^3*q^8 + 2*a*c*p^3*q^6 + 2*a*c*p^3*q^4 + a*c*p^3*q^2 - b^2*p^3*q^10 - 3*b^2*p^3*q^8 - 4*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^10 + 2*b*c*p^5*q^8 + 2*b*c*p^5*q^6 + b*c*p^5*q^4 + 2*b*c*p^3*q^10 + 3*b*c*p^3*q^8 + 2*b*c*p^3*q^6 - b*c*p^3*q^2 + b*c*p*q^10 + 2*b*c*p*q^8 + 2*b*c*p*q^6 + b*c*p*q^4) * hB - (-a^2*p^3*q^14 - 2*a^2*p^3*q^12 + 3*a^2*p^3*q^8 + 3*a^2*p^3*q^6 - 2*a^2*p^3*q^2 - a^2*p^3 - a^2*p*q^14 - 2*a^2*p*q^12 + 3*a^2*p*q^8 + 4*a^2*p*q^6 + 3*a^2*p*q^4 + a^2*p*q^2 - a*b*p^3*q^14 - 2*a*b*p^3*q^12 + 3*a*b*p^3*q^8 + 4*a*b*p^3*q^6 + 3*a*b*p^3*q^4 + a*b*p^3*q^2 - a*b*p*q^12 - 3*a*b*p*q^10 - 3*a*b*p*q^8 - a*b*p*q^6 - b^2*p^3*q^12 - 3*b^2*p^3*q^10 - 3*b^2*p^3*q^8 - b^2*p^3*q^6) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (2, 2, 0): no braided solution
  · exfalso
    have h : a ^ 3 * (p^3 * (p^2+1)^1 * q^1 * (q^2+1)^3 * (q^4+q^2+1)^1) = 0 := by
      linear_combination (q^2 + 1) * e12 + (-q) * e01 - (a^2*p^5*q^7 + 2*a^2*p^5*q^5 + 2*a^2*p^5*q^3 + a^2*p^5*q + a^2*p*q^7 + 2*a^2*p*q^5 + 2*a^2*p*q^3 + a^2*p*q - a*b*p^5*q^7 - 2*a*b*p^5*q^5 - 2*a*b*p^5*q^3 - a*b*p^5*q + a*b*p^3*q^7 + 2*a*b*p^3*q^5 + 2*a*b*p^3*q^3 + a*b*p^3*q - a*b*p*q^7 - 2*a*b*p*q^5 - 2*a*b*p*q^3 - a*b*p*q - a*c*p^5*q^7 - 2*a*c*p^5*q^5 - 2*a*c*p^5*q^3 - a*c*p^5*q - a*c*p*q^7 - 2*a*c*p*q^5 - 2*a*c*p*q^3 - a*c*p*q - a*d*p^3*q^7 - 2*a*d*p^3*q^5 - 2*a*d*p^3*q^3 - a*d*p^3*q - b^2*p^3*q^7 - 2*b^2*p^3*q^5 - 2*b^2*p^3*q^3 - b^2*p^3*q + b*c*p^5*q^7 + 2*b*c*p^5*q^5 + 2*b*c*p^5*q^3 + b*c*p^5*q + b*c*p*q^7 + 2*b*c*p*q^5 + 2*b*c*p*q^3 + b*c*p*q + b*d*p^3*q^7 + 2*b*d*p^3*q^5 + 2*b*d*p^3*q^3 + b*d*p^3*q) * hC - (-a^2*p^3*q^9 - 4*a^2*p^3*q^7 - 6*a^2*p^3*q^5 - 5*a^2*p^3*q^3 - 2*a^2*p^3*q + a*b*p^3*q^9 + 4*a*b*p^3*q^7 + 6*a*b*p^3*q^5 + 5*a*b*p^3*q^3 + 2*a*b*p^3*q + a*c*p^3*q^7 + 2*a*c*p^3*q^5 + 2*a*c*p^3*q^3 + a*c*p^3*q - b*c*p^3*q^7 - 2*b*c*p^3*q^5 - 2*b*c*p^3*q^3 - b*c*p^3*q) * hB - (-a^2*p^3*q^11 - 4*a^2*p^3*q^9 - 7*a^2*p^3*q^7 - 7*a^2*p^3*q^5 - 4*a^2*p^3*q^3 - a^2*p^3*q - a^2*p*q^7 - 3*a^2*p*q^5 - 3*a^2*p*q^3 - a^2*p*q - a*b*p^3*q^7 - 3*a*b*p^3*q^5 - 3*a*b*p^3*q^3 - a*b*p^3*q + a*b*p*q^7 + 3*a*b*p*q^5 + 3*a*b*p*q^3 + a*b*p*q + b^2*p^3*q^7 + 3*b^2*p^3*q^5 + 3*b^2*p^3*q^3 + b^2*p^3*q) * hA
    simp [ha, hp, hq, hp2, hq2, hp3, hq3] at h
  -- case (2, 2, 1): no braided solution off q^2 = 1
  · by_cases hq1 : q ^ 2 - 1 = 0
    · have h : (q^2) * (a * d - b * c) = 0 := by
        linear_combination (a) * hC + (-b*q^2) * hB + (a*q^4 - a) * hA + (-a^2*p^2*q^2 - a^2*p^2) * hq1
      exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))
    · exfalso
      have h : a ^ 3 * (p^3 * (p^2+1)^1 * (q^2+1)^3 * (q^4+q^2+1)^1 * (q^2-1)^2) = 0 := by
        linear_combination (q^2) * e01 + (q^5) * e12 - (a^2*p^5*q^4 + a^2*p^5*q^2 + a^2*p^5 + a^2*p^3*q^8 + a^2*p^3*q^6 + 2*a^2*p^3*q^4 + a^2*p^3*q^2 + a^2*p^3 + a^2*p*q^4 + a^2*p*q^2 + a^2*p + a*b*p^5*q^6 + a*b*p^5*q^4 + a*b*p^5*q^2 - 2*a*b*p^3*q^8 - a*b*p^3*q^6 + 2*a*b*p^3*q^2 + a*b*p^3 + a*b*p*q^6 + a*b*p*q^4 + a*b*p*q^2 + a*c*p^5*q^6 - a*c*p^5 - 2*a*c*p^3*q^8 - 2*a*c*p^3*q^6 - 4*a*c*p^3*q^4 - 2*a*c*p^3*q^2 - 2*a*c*p^3 + a*c*p*q^6 - a*c*p - a*d*p^5*q^6 - a*d*p^5*q^4 - a*d*p^5*q^2 + a*d*p^3*q^8 - a*d*p^3*q^2 - a*d*p*q^6 - a*d*p*q^4 - a*d*p*q^2 + b^2*p^3*q^8 + 2*b^2*p^3*q^6 + 2*b^2*p^3*q^4 + b^2*p^3*q^2 - b*c*p^5*q^6 - b*c*p^5*q^4 - b*c*p^5*q^2 + 2*b*c*p^3*q^8 + 2*b*c*p^3*q^6 + 2*b*c*p^3*q^4 - b*c*p*q^6 - b*c*p*q^4 - b*c*p*q^2 - b*d*p^3*q^8 - 2*b*d*p^3*q^6 - 2*b*d*p^3*q^4 - b*d*p^3*q^2 - c^2*p^5*q^6 - c^2*p^5*q^4 - c^2*p^5*q^2 - 2*c^2*p^3*q^6 - 2*c^2*p^3*q^4 - 2*c^2*p^3*q^2 - c^2*p*q^6 - c^2*p*q^4 - c^2*p*q^2 + c*d*p^5*q^6 + c*d*p^5*q^4 + c*d*p^5*q^2 + 2*c*d*p^3*q^6 + 2*c*d*p^3*q^4 + 2*c*d*p^3*q^2 + c*d*p*q^6 + c*d*p*q^4 + c*d*p*q^2) * hC - (-a^2*p^3*q^12 - 3*a^2*p^3*q^10 - 3*a^2*p^3*q^8 - a^2*p^3*q^6 + a^2*p^3*q^4 + a^2*p^3*q^2 - a*b*p^5*q^10 - 3*a*b*p^5*q^8 - 3*a*b*p^5*q^6 - a*b*p^5*q^4 + a*b*p^5*q^2 + a*b*p^5 + a*b*p^3*q^12 + 2*a*b*p^3*q^10 - a*b*p^3*q^6 + 2*a*b*p^3*q^2 + 2*a*b*p^3 - a*b*p*q^10 - 3*a*b*p*q^8 - 3*a*b*p*q^6 - a*b*p*q^4 + a*b*p*q^2 + a*b*p + a*c*p^3*q^10 + 2*a*c*p^3*q^8 + 2*a*c*p^3*q^6 + a*c*p^3*q^4 - b^2*p^3*q^10 - 3*b^2*p^3*q^8 - 4*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2 + b*c*p^5*q^8 + 2*b*c*p^5*q^6 + 2*b*c*p^5*q^4 + b*c*p^5*q^2 - b*c*p^3*q^10 + 2*b*c*p^3*q^6 + 3*b*c*p^3*q^4 + 2*b*c*p^3*q^2 + b*c*p*q^8 + 2*b*c*p*q^6 + 2*b*c*p*q^4 + b*c*p*q^2) * hB - (-a^2*p^3*q^14 - 2*a^2*p^3*q^12 + 3*a^2*p^3*q^8 + 3*a^2*p^3*q^6 - 2*a^2*p^3*q^2 - a^2*p^3 + a^2*p*q^12 + 3*a^2*p*q^10 + 4*a^2*p*q^8 + 3*a^2*p*q^6 - 2*a^2*p*q^2 - a^2*p + a*b*p^3*q^12 + 3*a*b*p^3*q^10 + 4*a*b*p^3*q^8 + 3*a*b*p^3*q^6 - 2*a*b*p^3*q^2 - a*b*p^3 - a*b*p*q^8 - 3*a*b*p*q^6 - 3*a*b*p*q^4 - a*b*p*q^2 - b^2*p^3*q^8 - 3*b^2*p^3*q^6 - 3*b^2*p^3*q^4 - b^2*p^3*q^2) * hA
      simp [ha, hp, hq, hp2, hq2, hp3, hq3, hq1] at h
  -- case (2, 2, 2): product line
  · have h : (1) * (a * d - b * c) = 0 := by
      linear_combination (a) * hC + (-b) * hB + (0) * hA
    exact sub_eq_zero.1 ((mul_eq_zero.1 h).resolve_left (by simp [hp, hq]))

/-- Scaling the weights scales the block. -/
theorem gen2_mul (x s u w : K) (i : Fin 2) : gen2 x (s * u) (s * w) i = s • gen2 x u w i := by
  simp only [gen2, smul_add, smul_smul]

theorem gen4_mul (q p s a b c d : K) (i : Fin 2) :
    gen4 q p (s * a) (s * b) (s * c) (s * d) i = s • gen4 q p a b c d i := by
  simp only [gen4, smul_add, smul_smul]

/-- Over a domain, the braid relation is unchanged by a nonzero scalar on both generators. -/
theorem braids_smul_iff {n : Type*} [Fintype n] [DecidableEq n] {s : K} (hs : s ≠ 0)
    (S : Fin 2 → Matrix n n K) : Braids (fun i => s • S i) ↔ Braids S := by
  unfold Braids
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul]
  constructor
  · intro h
    ext j k
    have e := congrFun (congrFun h j) k
    simp only [Matrix.smul_apply, smul_eq_mul] at e
    have h3 : s * (s * s) ≠ 0 := mul_ne_zero hs (mul_ne_zero hs hs)
    exact mul_left_cancel₀ h3 e
  · intro h
    rw [h]

/-- **Main theorem (block level).** Over a domain at generic `q, p` (hypotheses as in
`gen4_rankOne_core`), for weights `t = (t₊₊, t₊₋, t₋₊, t₋₋)` with `t₊₊ ≠ 0` (in particular for an
invertible crossing, all four weights nonzero), the braid relation holds on all blocks of
`V^{⊗3} ⊗ W^{⊗3}` iff `t₊₊ · t` is a product `x ⊗ y` with `x` on a Hecke line at `q` and `y` on a
Hecke line at `p`, i.e. `S = λ X ⊗ Y` with `X ∈ {1, R, R⁻¹}` and `Y ∈ {1, P, P⁻¹}`: nine lines.
The factor `t₊₊ ≠ 0` keeps the statement division-free over a domain. -/
theorem blockBraid_iff_product {q p a b c d : K} (hq : q ≠ 0) (hp : p ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (hp2 : p ^ 2 + 1 ≠ 0) (hq3 : q ^ 4 + q ^ 2 + 1 ≠ 0) (hp3 : p ^ 4 + p ^ 2 + 1 ≠ 0)
    (ha : a ≠ 0) :
    (Braids (blockV3W21 q p a b) ∧ Braids (blockV21W3 q p a c) ∧ Braids (blockV21W111 q p b d) ∧
        Braids (gen4 q p a b c d)) ↔
      ∃ xp xm yp ym : K, heckeLine q xp xm ∧ heckeLine p yp ym ∧
        a * a = xp * yp ∧ a * b = xp * ym ∧ a * c = xm * yp ∧ a * d = xm * ym := by
  constructor
  · rintro ⟨hA, hB, hC, hD⟩
    have hA1 := (gen2_braids_iff _ _ _).1 hA
    have hB1 := (gen2_braids_iff _ _ _).1 hB
    have hC1 := (gen2_braids_iff _ _ _).1 hC
    unfold heckeLine at hA1 hB1 hC1
    have hA' : (a - b) * (a + b * p ^ 2) * (a * p ^ 2 + b) = 0 := by
      have h : (q ^ 2 + 1) ^ 3 * ((a - b) * (a + b * p ^ 2) * (a * p ^ 2 + b)) = 0 := by
        linear_combination hA1
      exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ hq2)
    have hB' : (a - c) * (a + c * q ^ 2) * (a * q ^ 2 + c) = 0 := by
      have h : (p ^ 2 + 1) ^ 3 * ((a - c) * (a + c * q ^ 2) * (a * q ^ 2 + c)) = 0 := by
        linear_combination hB1
      exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ hp2)
    have hC' : (b - d) * (b + d * q ^ 2) * (b * q ^ 2 + d) = 0 := by
      have h : (p ^ 2 + 1) ^ 3 * ((b - d) * (b + d * q ^ 2) * (b * q ^ 2 + d)) = 0 := by
        linear_combination hC1
      exact (mul_eq_zero.1 h).resolve_left (pow_ne_zero _ hp2)
    have hr := gen4_rankOne_core hq hp hq2 hp2 hq3 hp3 ha hA' hB' hC' hD
    refine ⟨a, c, a, b, ?_, ?_, by ring, by ring, by ring, ?_⟩
    · unfold heckeLine; exact hB'
    · unfold heckeLine; exact hA'
    · linear_combination hr
  · rintro ⟨xp, xm, yp, ym, hx, hy, h1, h2, h3, h4⟩
    obtain ⟨hA, hB, hC, hD⟩ := braids_of_product q p xp xm yp ym hx hy
    rw [← h1, ← h2] at hA
    rw [← h1, ← h3] at hB
    rw [← h2, ← h4] at hC
    rw [← h1, ← h2, ← h3, ← h4] at hD
    have eA : blockV3W21 q p (a * a) (a * b) = fun i => a • blockV3W21 q p a b i := by
      funext i; simp only [blockV3W21]; rw [← gen2_mul]; congr 1 <;> ring
    have eB : blockV21W3 q p (a * a) (a * c) = fun i => a • blockV21W3 q p a c i := by
      funext i; simp only [blockV21W3]; rw [← gen2_mul]; congr 1 <;> ring
    have eC : blockV21W111 q p (a * b) (a * d) = fun i => a • blockV21W111 q p b d i := by
      funext i; simp only [blockV21W111]; rw [← gen2_mul]; congr 1 <;> ring
    have eD : gen4 q p (a * a) (a * b) (a * c) (a * d) = fun i => a • gen4 q p a b c d i := by
      funext i; exact gen4_mul q p a a b c d i
    rw [eA, braids_smul_iff ha] at hA
    rw [eB, braids_smul_iff ha] at hB
    rw [eC, braids_smul_iff ha] at hC
    rw [eD, braids_smul_iff ha] at hD
    exact ⟨hA, hB, hC, hD⟩

/-- The Hecke-line condition is the union of three lines: identity (`w = u`), the generator
(`u + w x² = 0`), its inverse (`u x² + w = 0`). Hence `blockBraid_iff_product` describes
`3 × 3 = 9` product lines. -/
theorem heckeLine_iff {x u w : K} :
    heckeLine x u w ↔ u - w = 0 ∨ u + w * x ^ 2 = 0 ∨ u * x ^ 2 + w = 0 := by
  unfold heckeLine
  constructor
  · exact mul3_eq_zero
  · rintro (h | h | h) <;> simp [h]

end Domain

end QOU.StandardModel.RankTwoColourJunction
