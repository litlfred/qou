/-
  Soundness of the truncation certificate for the reading-2 matrix test.

  The reading-2 test asks whether a symmetric matrix `S` (the congruent
  symmetric part `G W + (G W)ᵀ` of a state word on one Hecke block) is
  positive definite at a point `t₀`.  The certificate replaces `S` by a
  computable matrix `X` (the order-`K` truncation in `t = q - 1`, plus
  rounding) and a scalar `τ` that bounds the quadratic form of the
  remainder `S - X`:

      |vᵀ (S - X) v| ≤ τ · vᵀ v      for every vector v.

  Then
  * `X` dominating `τ` on every nonzero vector certifies `S` positive definite
    (`pos_of_margin`), and
  * one vector with `vᵀ X v < -τ · vᵀ v` certifies that `S` is not positive
    semidefinite (`neg_of_margin`).

  The remainder bound itself is assembled from per-coefficient bounds:
  the quadratic form is additive and homogeneous (`qf_add`, `qf_smul`,
  `qf_sum_smul_le`), and each coefficient matrix is bounded by its
  maximum absolute row sum when symmetric (`qf_abs_le_rowSum`) or by any
  `N ≥ 0` with `N² ≥ Σ Aᵢⱼ²` (`qf_abs_le_of_frobenius`).

  The positivity hypothesis of `pos_of_margin` is discharged by an exact `L D Lᵀ`
  factorisation with positive pivots (`qf_pos_of_ldl`).

  Everything is over a generic ordered commutative ring.  The exact arithmetic that
  checks the hypotheses at `t₀` (the factorisation identity, the pivot
  signs, a witness vector's quadratic form) is done by
  `computations/hadic_matrix_test/certify_ldl.py`, not in Lean.

  General mathematics only: no measured number enters any statement.

  Ref: [leitner2026] thread "Certify the matrix test at h-adic order 3".
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Fintype.Fin
import Mathlib.Tactic.Linarith

namespace QOU.Confinement.MatrixTestCertificate

open Finset Matrix

variable {n : Type*} [Fintype n]
variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The quadratic form `vᵀ A v = Σᵢⱼ vᵢ Aᵢⱼ vⱼ`. -/
def qf (A : Matrix n n R) (v : n → R) : R :=
  ∑ i, ∑ j, v i * A i j * v j

/-- The squared Euclidean length `vᵀ v`. -/
def lenSq (v : n → R) : R := ∑ i, v i * v i

lemma lenSq_nonneg (v : n → R) : 0 ≤ lenSq v :=
  Finset.sum_nonneg fun i _ => mul_self_nonneg (v i)

omit [LinearOrder R] [IsStrictOrderedRing R] in
lemma qf_add (A B : Matrix n n R) (v : n → R) :
    qf (A + B) v = qf A v + qf B v := by
  simp only [qf, Matrix.add_apply, mul_add, add_mul, Finset.sum_add_distrib]

omit [LinearOrder R] [IsStrictOrderedRing R] in
lemma qf_sub (A B : Matrix n n R) (v : n → R) :
    qf (A - B) v = qf A v - qf B v := by
  simp only [qf, Matrix.sub_apply, mul_sub, sub_mul, Finset.sum_sub_distrib]

omit [LinearOrder R] [IsStrictOrderedRing R] in
lemma qf_smul (c : R) (A : Matrix n n R) (v : n → R) :
    qf (c • A) v = c * qf A v := by
  simp only [qf, Matrix.smul_apply, smul_eq_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

/-! ### The two certificates -/

/-- **Pass certificate.** If the remainder's quadratic form is bounded by `τ`
and `X` exceeds `τ` on every nonzero vector, then `S` is positive definite. -/
theorem pos_of_margin (S X : Matrix n n R) (τ : R)
    (htail : ∀ v, |qf (S - X) v| ≤ τ * lenSq v)
    (hX : ∀ v, v ≠ 0 → τ * lenSq v < qf X v) :
    ∀ v, v ≠ 0 → 0 < qf S v := by
  intro v hv
  have h1 := (abs_le.mp (htail v)).1
  have h2 := hX v hv
  have h3 := qf_sub S X v
  linarith

/-- **Fail certificate.** If the remainder's quadratic form is bounded by `τ`
and one vector has `vᵀ X v < -τ vᵀ v`, then `vᵀ S v < 0`. -/
theorem neg_of_margin (S X : Matrix n n R) (τ : R)
    (htail : ∀ v, |qf (S - X) v| ≤ τ * lenSq v) (v : n → R)
    (hX : qf X v < -(τ * lenSq v)) : qf S v < 0 := by
  have h1 := (abs_le.mp (htail v)).2
  have h3 := qf_sub S X v
  linarith

/-! ### Assembling the remainder bound -/

/-- A finite combination `Σ_l c_l • A_l` has quadratic form bounded by
`Σ_l |c_l| N_l` whenever each `A_l` is bounded by `N_l`. -/
theorem qf_sum_smul_le {ι : Type*} (s : Finset ι) (c N : ι → R)
    (A : ι → Matrix n n R) (v : n → R)
    (hA : ∀ l ∈ s, |qf (A l) v| ≤ N l * lenSq v) :
    |qf (∑ l ∈ s, c l • A l) v| ≤ (∑ l ∈ s, |c l| * N l) * lenSq v := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [qf]
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, qf_add, qf_smul, add_mul]
    have hs := ih fun l hl => hA l (Finset.mem_insert_of_mem hl)
    have ha' := hA a (Finset.mem_insert_self a s)
    calc |c a * qf (A a) v + qf (∑ l ∈ s, c l • A l) v|
        ≤ |c a * qf (A a) v| + |qf (∑ l ∈ s, c l • A l) v| := abs_add_le _ _
      _ ≤ |c a| * N a * lenSq v + (∑ l ∈ s, |c l| * N l) * lenSq v := by
          gcongr
          rw [abs_mul, mul_assoc]
          exact mul_le_mul_of_nonneg_left ha' (abs_nonneg _)

/-- **Frobenius bound.** If `N ≥ 0` and `N² ≥ Σᵢⱼ Aᵢⱼ²` then
`|vᵀ A v| ≤ N · vᵀ v`. -/
theorem qf_abs_le_of_frobenius (A : Matrix n n R) (N : R) (hN : 0 ≤ N)
    (hF : ∑ i, ∑ j, A i j * A i j ≤ N * N) (v : n → R) :
    |qf A v| ≤ N * lenSq v := by
  -- Cauchy–Schwarz over the index pairs (i, j), with f = A and g = vᵢ vⱼ.
  have hcs : (qf A v) ^ 2 ≤ (∑ i, ∑ j, A i j * A i j) * (lenSq v * lenSq v) := by
    have key := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset (n × n))
      (fun p => A p.1 p.2) (fun p => v p.1 * v p.2)
    have e1 : qf A v = ∑ p : n × n, A p.1 p.2 * (v p.1 * v p.2) := by
      rw [qf, ← Finset.sum_product']
      refine Finset.sum_congr rfl fun p _ => ?_
      ring
    have e2 : ∑ i, ∑ j, A i j * A i j = ∑ p : n × n, A p.1 p.2 ^ 2 := by
      rw [← Finset.sum_product']
      exact Finset.sum_congr rfl fun p _ => (pow_two (A p.1 p.2)).symm
    have e3 : lenSq v * lenSq v = ∑ p : n × n, (v p.1 * v p.2) ^ 2 := by
      rw [lenSq, Finset.sum_mul_sum, ← Finset.sum_product']
      exact Finset.sum_congr rfl fun p _ => by ring
    rw [e1, e2, e3]
    simpa using key
  have hs : 0 ≤ lenSq v := lenSq_nonneg v
  have hb : (qf A v) ^ 2 ≤ (N * lenSq v) ^ 2 := by
    calc (qf A v) ^ 2 ≤ (∑ i, ∑ j, A i j * A i j) * (lenSq v * lenSq v) := hcs
      _ ≤ (N * N) * (lenSq v * lenSq v) :=
          mul_le_mul_of_nonneg_right hF (mul_nonneg hs hs)
      _ = (N * lenSq v) ^ 2 := by ring
  exact abs_le_of_sq_le_sq' hb (mul_nonneg hN hs) |> fun h => abs_le.mpr h

/-- **Row-sum bound.** For a symmetric `A` whose absolute row sums are all
at most `r`, `|vᵀ A v| ≤ r · vᵀ v`. -/
theorem qf_abs_le_rowSum (A : Matrix n n R) (hsym : ∀ i j, A i j = A j i)
    (r : R) (hr : ∀ i, ∑ j, |A i j| ≤ r) (v : n → R) :
    |qf A v| ≤ r * lenSq v := by
  -- 2 |vᵢ Aᵢⱼ vⱼ| ≤ |Aᵢⱼ| (vᵢ² + vⱼ²)  (the factor 2 is cleared, no division)
  have hterm : ∀ i j, 2 * |v i * A i j * v j| ≤
      |A i j| * (v i * v i) + |A i j| * (v j * v j) := by
    intro i j
    have h2 : 2 * |v i * v j| ≤ v i * v i + v j * v j := by
      rw [abs_mul]
      nlinarith [sq_nonneg (|v i| - |v j|), sq_abs (v i), sq_abs (v j)]
    have : |v i * A i j * v j| = |A i j| * |v i * v j| := by
      rw [abs_mul, abs_mul, abs_mul]; ring
    rw [this]
    nlinarith [abs_nonneg (A i j), abs_nonneg (v i * v j)]
  have hsplit : ∑ i, ∑ j, (|A i j| * (v i * v i) + |A i j| * (v j * v j))
      = 2 * ∑ i, (∑ j, |A i j|) * (v i * v i) := by
    simp only [Finset.sum_add_distrib]
    rw [Finset.sum_comm (f := fun i j => |A i j| * (v j * v j))]
    have : ∀ i j, |A j i| * (v i * v i) = |A i j| * (v i * v i) := by
      intro i j; rw [hsym j i]
    simp only [this, Finset.sum_mul, Finset.mul_sum]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  have h2 : 2 * |qf A v| ≤ 2 * (r * lenSq v) := by
    calc 2 * |qf A v| ≤ 2 * ∑ i, ∑ j, |v i * A i j * v j| := by
          gcongr
          rw [qf]
          exact (Finset.abs_sum_le_sum_abs _ _).trans
            (Finset.sum_le_sum fun i _ => Finset.abs_sum_le_sum_abs _ _)
      _ = ∑ i, ∑ j, 2 * |v i * A i j * v j| := by simp only [Finset.mul_sum]
      _ ≤ ∑ i, ∑ j, (|A i j| * (v i * v i) + |A i j| * (v j * v j)) :=
          Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hterm i j
      _ = 2 * ∑ i, (∑ j, |A i j|) * (v i * v i) := hsplit
      _ ≤ 2 * ∑ i, r * (v i * v i) := by
          gcongr with i
          · exact mul_self_nonneg (v i)
          · exact hr i
      _ = 2 * (r * lenSq v) := by rw [lenSq, Finset.mul_sum (s := Finset.univ) (a := r)]
  exact le_of_mul_le_mul_left h2 two_pos

/-! ### Exact positivity certificate: an `L D Lᵀ` factorisation

These replace the eigenvalue count.  The computation exhibits `Y - m I = L diag(D) Lᵀ`
with `L` unit lower triangular and every `D r > 0`, checked entry by entry in exact
arithmetic; `qf_pos_of_ldl` turns that into positive definiteness, which is the
hypothesis `hX` of `pos_of_margin`.  A failure is certified by one rational vector, the
hypothesis of `neg_of_margin`. -/

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The quadratic form of `L diag(D) Lᵀ` is `Σ_r D_r ((Lᵀ v)_r)²`. -/
theorem qf_eq_ldl (A L : Matrix n n R) (D : n → R)
    (hA : ∀ i j, A i j = ∑ r, L i r * D r * L j r) (v : n → R) :
    qf A v = ∑ r, D r * (∑ i, L i r * v i) ^ 2 := by
  have e : ∀ r, D r * (∑ i, L i r * v i) ^ 2 = ∑ i, ∑ j, v i * (L i r * D r * L j r) * v j := by
    intro r
    rw [pow_two, Finset.sum_mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    ring
  simp only [e, qf, hA, Finset.mul_sum, Finset.sum_mul]
  exact (Finset.sum_congr rfl fun i _ => Finset.sum_comm).trans Finset.sum_comm

/-- **Sylvester-free positivity.** A unit lower-triangular `L D Lᵀ` factorisation
with positive pivots gives a positive definite quadratic form. -/
theorem qf_pos_of_ldl {d : ℕ} (A L : Matrix (Fin d) (Fin d) R) (D : Fin d → R)
    (hA : ∀ i j, A i j = ∑ r, L i r * D r * L j r)
    (hlow : ∀ i j, i < j → L i j = 0) (hone : ∀ i, L i i = 1)
    (hD : ∀ r, 0 < D r) : ∀ v, v ≠ 0 → 0 < qf A v := by
  intro v hv
  rw [qf_eq_ldl A L D hA v]
  have hne : (Finset.univ.filter fun i => v i ≠ 0).Nonempty := by
    by_contra h
    apply hv
    funext i
    by_contra hi
    exact h ⟨i, by simpa using hi⟩
  set r := (Finset.univ.filter fun i => v i ≠ 0).max' hne with hr
  have hvr : v r ≠ 0 := by
    have := Finset.max'_mem _ hne
    simpa using this
  have hbig : ∀ i, r < i → v i = 0 := by
    intro i hi
    by_contra h
    have : i ≤ r := Finset.le_max' _ i (by simp [h])
    exact absurd hi (not_lt.mpr this)
  have hw : ∑ i, L i r * v i = v r := by
    rw [Finset.sum_eq_single r]
    · rw [hone, one_mul]
    · intro i _ hir
      rcases lt_or_gt_of_ne hir with h | h
      · rw [hlow i r h, zero_mul]
      · rw [hbig i h, mul_zero]
    · simp
  have hterm : 0 < D r * (∑ i, L i r * v i) ^ 2 := by
    rw [hw]; exact mul_pos (hD r) (by positivity)
  calc (0 : R) < D r * (∑ i, L i r * v i) ^ 2 := hterm
    _ ≤ ∑ s, D s * (∑ i, L i s * v i) ^ 2 :=
        Finset.single_le_sum (f := fun s => D s * (∑ i, L i s * v i) ^ 2)
          (fun s _ => mul_nonneg (hD s).le (sq_nonneg _)) (Finset.mem_univ r)

end QOU.Confinement.MatrixTestCertificate
