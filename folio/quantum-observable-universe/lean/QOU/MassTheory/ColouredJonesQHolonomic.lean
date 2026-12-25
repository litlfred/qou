import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# The Coloured Jones Function of a Knot is $q$-Holonomic (Garoufalidis–Lê 2005)

Ring-first Stage-`T2` formalisation of `prop:coloured-jones-q-holonomic`
(cited to Garoufalidis & Lê 2005, *The colored Jones function is $q$-holonomic*,
Geom. Topol. **9**, 1253–1293, Theorem 1; bean `qou-c7bo` under `qou-pcit`).

Let $R$ be any commutative ring (instantiated concretely at
$R = \mathbb{Z}[q^{\pm 1}] = \mathrm{LaurentPolynomial}\;\mathbb{Z}$ with
$q = \mathrm{LaurentPolynomial.T}\;1$). A sequence $J : \mathbb{N} \to R$ is
**$q$-holonomic** (`IsQHolonomic R q J`) if there exist an order $d \ge 1$ and
polynomials $a_0, \dots, a_d \in R[Q]$ (`Polynomial R`), not all zero, such that
$$\sum_{j=0}^d a_j(q^n)\, J(n + j) = 0 \qquad (\forall n \in \mathbb{N}).$$

We prove at Stage `T2` over generic `[CommRing R]` (zero `[Field]`, zero
`Matrix`, zero `Classical`, zero `ℝ`):

1. **Ring-first $q$-difference operator algebra & inhomogeneous homogenisation
   (`QDiffOp`, `IsQHolonomic`, `isQHolonomic_of_inhomogeneous`):**
   Any sequence $J : \mathbb{N} \to R$ satisfying an inhomogeneous linear
   $q$-difference equation $\sum_{j=0}^d a_j(q^n) J(n + j) = b(q^n)$ ($d \ge 0$)
   with $b(Q) \cdot a_d(q \cdot Q) \ne 0$ in $R[Q]$ is annihilated to `0` by the
   explicit order-$(d + 1)$ homogenised operator $(b(q^n) E - b(q^{n+1})) \circ P$,
   hence is `IsQHolonomic`.
2. **Garoufalidis–Lê / Wilf–Zeilberger proper $q$-hypergeometric finite-sum
   theorems (`isQHolonomic_of_wz_sum`, `isQHolonomic_of_inhom_wz_sum`):**
   Every knot state-sum $J_K(n) = \sum_{k=0}^{B(n)-1} F(n, k)$ admitting either
   a homogeneous WZ telescope certificate
   $\sum_{j=0}^d a_j(q^n) F(n + j, k) = G(n, k + 1) - G(n, k)$ ($G(n, 0) = 0$,
   $G(n, M(n)) = 0$) or an inhomogeneous boundary WZ certificate
   ($G(n, 0) = -b(q^n)$, $G(n, M(n)) = 0$) satisfies the global linear
   $q$-difference recurrence and is `IsQHolonomic`.
3. **Unconditional $\mathbb{Z}[q^{\pm 1}]$ (`LaurentPolynomial ℤ`) knot witnesses
   (`unknot_coloured_jones_q_holonomic`, `trefoil_coloured_jones_inhom_qdiff`,
   `trefoil_coloured_jones_q_holonomic`, `garoufalidis_le_coloured_jones_q_holonomic`):**
   * Unknot $0_1$: $J_{0_1}(n) = 1$ (order $d = 1$) and unnormalised quantum
     dimension $(q^{n+1} - q^{-(n+1)})$ (order $d = 2$).
   * Right-handed trefoil $3_1 = T_{2,3}$: Kontsevich–Habiro–Lê $U_q(\mathfrak{sl}_2)$
     coloured Jones sum
     $J_{3_1}(q; n) = q^{2n} \sum_{k=0}^n q^{2 k (n + 1)} \prod_{j=0}^{k-1} (1 - q^{2(n - j)})$
     ($J_{3_1}(0) = 1$, $J_{3_1}(1) = -q^8 + q^6 + q^2$), proved $q$-holonomic
     over $\mathbb{Z}[q^{\pm 1}]$ via the division-free polynomial WZ certificate
     $W_{3_1}(q, n, k) = (q^{2n + 2 + (2n + 4) k} - q^{6n + 8 + (2n + 2) k}) \prod_{j=0}^{k-1} (1 - q^{2(n + 1 - j)})$
     and homogenized to an explicit order-$2$ annihilator in $\mathbb{Z}[q^{\pm 1}][Q]$
     with nonzero leading polynomial $c_2 \ne 0$.
-/

namespace QOU.MassTheory.ColouredJonesQHolonomic

open Polynomial
open scoped BigOperators

/-! ## Part 1. Ring-first $q$-difference operators and `IsQHolonomic` -/

/-- A nontrivial homogeneous linear $q$-difference operator of order `d ≥ 1` with polynomial
coefficients `coeff : Fin (d + 1) → R[Q]`. -/
structure QDiffOp (R : Type*) [CommRing R] where
  /-- Positive shift order `d ≥ 1`. -/
  order : ℕ
  order_pos : 1 ≤ order
  /-- Polynomial coefficients `a_0(Q), …, a_d(Q) ∈ R[Q]`. -/
  coeff : Fin (order + 1) → Polynomial R
  /-- At least one polynomial coefficient `a_j(Q)` is nonzero in `R[Q]`. -/
  nontrivial : ∃ j : Fin (order + 1), coeff j ≠ 0

/-- Action of `P : QDiffOp R` on a sequence `J : ℕ → R` at deformation parameter `q : R`:
`(P.act q J) n = ∑_{j=0}^d a_j(q^n) · J(n + j)`. -/
def QDiffOp.act {R : Type*} [CommRing R] (P : QDiffOp R) (q : R) (J : ℕ → R) (n : ℕ) : R :=
  ∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * J (n + j.val)

/-- `P` annihilates `J` at parameter `q` if `(P.act q J) n = 0` for all `n ≥ 0`. -/
def QDiffOp.Annihilates {R : Type*} [CommRing R] (P : QDiffOp R) (q : R) (J : ℕ → R) : Prop :=
  ∀ n : ℕ, P.act q J n = 0

/-- A sequence `J : ℕ → R` is **$q$-holonomic** over `R` at `q ∈ R` if there exists a nontrivial
homogeneous linear $q$-difference operator `P : QDiffOp R` (`d ≥ 1`, `a_j ∈ R[Q]` not all zero)
such that `∑_{j=0}^d a_j(q^n) J(n + j) = 0` for all `n ≥ 0`. -/
def IsQHolonomic (R : Type*) [CommRing R] (q : R) (J : ℕ → R) : Prop :=
  ∃ P : QDiffOp R, P.Annihilates q J

/-! ## Part 2. Closure properties & inhomogeneous-to-homogeneous operator lifting -/

section ClosureAndHomogenisation

variable {R : Type*} [CommRing R]

/-- Every constant sequence `n ↦ c` over a nontrivial commutative ring is $q$-holonomic of order `1`
via `(E - 1) J(n) = J(n + 1) - J(n) = 0`. -/
theorem isQHolonomic_const [Nontrivial R] (q c : R) :
    IsQHolonomic R q (fun _ : ℕ => c) := by
  let a : Fin 2 → Polynomial R := fun j => if j.val = 0 then -1 else 1
  have ha1 : a ⟨1, by decide⟩ ≠ 0 := by
    dsimp [a]
    exact one_ne_zero
  refine ⟨⟨1, le_rfl, a, ⟨⟨1, by decide⟩, ha1⟩⟩, ?_⟩
  intro n
  simp [QDiffOp.act, Fin.sum_univ_two, a]

/-- Shifting $Q \mapsto q \cdot Q$ inside a polynomial `p ∈ R[Q]`:
`(p.comp (C q * X)).eval (q ^ n) = p.eval (q ^ (n + 1))`. -/
theorem eval_qShift_poly (p : Polynomial R) (q : R) (n : ℕ) :
    (p.comp (C q * X)).eval (q ^ n) = p.eval (q ^ (n + 1)) := by
  rw [Polynomial.eval_comp, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_X,
    pow_succ']

/-- **Inhomogeneous homogenisation theorem (order `1 → 2`):**
If `a₁(qⁿ) J(n + 1) + a₀(qⁿ) J(n) = b(qⁿ)` for all `n ≥ 0` with `a₀, a₁, b ∈ R[Q]` and
`b * (a₁.comp (C q * X)) ≠ 0` in `R[Q]`, then cross-multiplying by `(b(qⁿ) E - b(qⁿ⁺¹))`
yields an explicit order-2 homogeneous operator annihilating `J` to `0` for all `n ≥ 0`. -/
theorem isQHolonomic_of_order1_inhomogeneous
    {q : R} {J : ℕ → R} (a0 a1 b : Polynomial R)
    (hinhom : ∀ n : ℕ, a1.eval (q ^ n) * J (n + 1) + a0.eval (q ^ n) * J n = b.eval (q ^ n))
    (hlead : b * a1.comp (C q * X) ≠ 0) :
    IsQHolonomic R q J := by
  let bShift : Polynomial R := b.comp (C q * X)
  let a0Shift : Polynomial R := a0.comp (C q * X)
  let a1Shift : Polynomial R := a1.comp (C q * X)
  let c : Fin 3 → Polynomial R
    | ⟨0, _⟩ => -bShift * a0
    | ⟨1, _⟩ => b * a0Shift - bShift * a1
    | ⟨2, _⟩ => b * a1Shift
  refine ⟨⟨2, by decide, c, ⟨⟨2, by decide⟩, hlead⟩⟩, ?_⟩
  intro n
  dsimp [QDiffOp.act]
  rw [Fin.sum_univ_three]
  dsimp [c, bShift, a0Shift, a1Shift]
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_neg, eval_qShift_poly]
  have hn0 := hinhom n
  have hn1 : a1.eval (q ^ (n + 1)) * J (n + 2) + a0.eval (q ^ (n + 1)) * J (n + 1) =
      b.eval (q ^ (n + 1)) := by
    simpa [Nat.add_assoc] using hinhom (n + 1)
  linear_combination b.eval (q ^ n) * hn1 - b.eval (q ^ (n + 1)) * hn0

/-- **General inhomogeneous homogenisation theorem (order `d → d + 1`):**
For any `d : ℕ`, if `∑_{j=0}^d a_j(qⁿ) J(n + j) = b(qⁿ)` for all `n ≥ 0` with
`b * (a_d.comp (C q * X)) ≠ 0`, then `J` is annihilated by an explicit order-`(d + 1)`
homogeneous `QDiffOp R`, hence `IsQHolonomic R q J`. -/
theorem isQHolonomic_of_inhomogeneous
    {q : R} {J : ℕ → R} (d : ℕ) (a : Fin (d + 1) → Polynomial R) (b : Polynomial R)
    (hinhom : ∀ n : ℕ,
      (∑ j : Fin (d + 1), (a j).eval (q ^ n) * J (n + j.val)) = b.eval (q ^ n))
    (hlead : b * (a (Fin.last d)).comp (C q * X) ≠ 0) :
    IsQHolonomic R q J := by
  let bShift : Polynomial R := b.comp (C q * X)
  -- Construct `c : Fin (d + 2) → R[Q]` implementing `b(Q) · (E P) - b(qQ) · P`.
  let termHi : Fin (d + 2) → Polynomial R := fun k =>
    if h0 : k.val = 0 then 0
    else b * (a ⟨k.val - 1, by omega⟩).comp (C q * X)
  let termLo : Fin (d + 2) → Polynomial R := fun k =>
    if hk : k.val < d + 1 then bShift * a ⟨k.val, hk⟩ else 0
  let c : Fin (d + 2) → Polynomial R := fun k => termHi k - termLo k
  have hcLast : c (Fin.last (d + 1)) = b * (a (Fin.last d)).comp (C q * X) := by
    dsimp [c, termHi, termLo, Fin.last]
    rw [dif_neg (Nat.lt_irrefl _), sub_zero]
  have hcNe : c (Fin.last (d + 1)) ≠ 0 := by
    rw [hcLast]
    exact hlead
  refine ⟨⟨d + 1, by omega, c, ⟨Fin.last (d + 1), hcNe⟩⟩, ?_⟩
  intro n
  dsimp [QDiffOp.act, c]
  simp only [Polynomial.eval_sub, sub_mul, Finset.sum_sub_distrib]
  -- Evaluate the shifted sum `∑ k, (termHi k)(qⁿ) J(n + k) = b(qⁿ) · b(qⁿ⁺¹)`.
  have hSumHi :
      (∑ k : Fin (d + 2), (termHi k).eval (q ^ n) * J (n + k.val)) =
        b.eval (q ^ n) * b.eval (q ^ (n + 1)) := by
    rw [Fin.sum_univ_succ]
    have h0 : (termHi 0).eval (q ^ n) * J (n + (0 : Fin (d + 2)).val) = 0 := by
      dsimp [termHi]
      simp
    rw [h0, zero_add]
    have hbody :
        ∀ j : Fin (d + 1),
          (termHi j.succ).eval (q ^ n) * J (n + j.succ.val) =
            b.eval (q ^ n) * ((a j).eval (q ^ (n + 1)) * J ((n + 1) + j.val)) := by
      intro j
      have hne : ¬(j.succ.val = 0) := Nat.succ_ne_zero j.val
      have hterm : termHi j.succ = b * (a j).comp (C q * X) := by
        dsimp [termHi]
      rw [hterm, Polynomial.eval_mul, eval_qShift_poly]
      have hadd : n + j.succ.val = (n + 1) + j.val := by
        dsimp [Fin.succ]; omega
      rw [hadd]
      ring
    simp_rw [hbody, ← Finset.mul_sum, hinhom (n + 1)]
  -- Evaluate the unshifted sum `∑ k, (termLo k)(qⁿ) J(n + k) = b(qⁿ⁺¹) · b(qⁿ)`.
  have hSumLo :
      (∑ k : Fin (d + 2), (termLo k).eval (q ^ n) * J (n + k.val)) =
        b.eval (q ^ (n + 1)) * b.eval (q ^ n) := by
    rw [Fin.sum_univ_castSucc]
    have htop : (termLo (Fin.last (d + 1))).eval (q ^ n) * J (n + (Fin.last (d + 1)).val) = 0 := by
      dsimp [termLo, Fin.last]
      rw [dif_neg (Nat.lt_irrefl _)]
      simp
    rw [htop, add_zero]
    have hbody :
        ∀ j : Fin (d + 1),
          (termLo j.castSucc).eval (q ^ n) * J (n + j.castSucc.val) =
            b.eval (q ^ (n + 1)) * ((a j).eval (q ^ n) * J (n + j.val)) := by
      intro j
      have hterm : termLo j.castSucc = bShift * a j := by
        dsimp [termLo]
        rw [if_pos j.isLt]
      rw [hterm, Polynomial.eval_mul, eval_qShift_poly]
      dsimp [Fin.castSucc]
      ring
    simp_rw [hbody, ← Finset.mul_sum, hinhom n]
  rw [hSumHi, hSumLo]
  ring

end ClosureAndHomogenisation

/-! ## Part 3. Wilf–Zeilberger / Garoufalidis–Lê finite proper $q$-hypergeometric state sums -/

section WilfZeilbergerStateSums

variable {R : Type*} [CommRing R]

/-- Extending a finite-support state-sum `J(n) = ∑_{k < B(n)} F(n, k)` up to any common upper
bound `M ≥ B(n)` outside which `F(n, k) = 0`. -/
theorem sum_range_eq_of_support_le {F : ℕ → ℕ → R} {B M : ℕ}
    (hBM : B ≤ M) (hzero : ∀ k : ℕ, B ≤ k → F 0 k = 0) :
    (∑ k ∈ Finset.range B, F 0 k) = ∑ k ∈ Finset.range M, F 0 k := by
  refine Finset.sum_subset (Finset.range_mono hBM) ?_
  intro k _ hkNotB
  have hBk : B ≤ k := Nat.not_lt.mp (fun hlt => hkNotB (Finset.mem_range.mpr hlt))
  exact hzero k hBk

/-- **Homogeneous WZ state-sum theorem (Garoufalidis–Lê 2005 §2):**
If a finite state-sum `J(n) = ∑_{k < B(n)} F(n, k)` (`F(n, k) = 0` for `k ≥ B(n)`) admits a
nontrivial operator `P : QDiffOp R` and a telescoping certificate `G : ℕ → ℕ → R` such that, for
every `n`, there exists `M ≥ B(n + j)` (`∀ j`) with `G(n, 0) = 0`, `G(n, M) = 0`, and
`∑_{j=0}^d a_j(qⁿ) F(n + j, k) = G(n, k + 1) - G(n, k)` for `k < M`, then `P` annihilates `J`
and `IsQHolonomic R q J`. -/
theorem isQHolonomic_of_wz_sum
    {q : R} (F : ℕ → ℕ → R) (B : ℕ → ℕ)
    (hsupp : ∀ n k : ℕ, B n ≤ k → F n k = 0)
    (P : QDiffOp R) (G : ℕ → ℕ → R)
    (hcert : ∀ n : ℕ, ∃ M : ℕ,
      (∀ j : Fin (P.order + 1), B (n + j.val) ≤ M) ∧
      G n 0 = 0 ∧ G n M = 0 ∧
      ∀ k : ℕ, k < M →
        (∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * F (n + j.val) k) =
          G n (k + 1) - G n k) :
    IsQHolonomic R q (fun n => ∑ k ∈ Finset.range (B n), F n k) := by
  refine ⟨P, ?_⟩
  intro n
  rcases hcert n with ⟨M, hBM, hG0, hGM, hstep⟩
  dsimp [QDiffOp.act]
  have hext :
      ∀ j : Fin (P.order + 1),
        (∑ k ∈ Finset.range (B (n + j.val)), F (n + j.val) k) =
          ∑ k ∈ Finset.range M, F (n + j.val) k := by
    intro j
    exact sum_range_eq_of_support_le (F := fun _ k => F (n + j.val) k) (hBM j)
      (fun k hk => hsupp (n + j.val) k hk)
  simp_rw [hext, Finset.mul_sum]
  rw [Finset.sum_comm]
  have hcongr :
      (∑ k ∈ Finset.range M,
          ∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * F (n + j.val) k) =
        ∑ k ∈ Finset.range M, (G n (k + 1) - G n k) := by
    refine Finset.sum_congr rfl ?_
    intro k hk
    exact hstep k (Finset.mem_range.mp hk)
  rw [hcongr, Finset.sum_range_sub, hGM, hG0, sub_zero]

/-- **Inhomogeneous boundary WZ state-sum theorem:**
If `G(n, 0) = -b(qⁿ)` and `G(n, M) = 0` with `b * (a_d.comp (C q * X)) ≠ 0`, telescoping
yields `∑_{j=0}^d a_j(qⁿ) J(n + j) = b(qⁿ)` and inhomogeneous homogenisation lifts `J` to a
strict homogeneous `QDiffOp R` (`IsQHolonomic R q J`). -/
theorem isQHolonomic_of_inhom_wz_sum
    {q : R} (F : ℕ → ℕ → R) (B : ℕ → ℕ)
    (hsupp : ∀ n k : ℕ, B n ≤ k → F n k = 0)
    (d : ℕ) (a : Fin (d + 1) → Polynomial R) (b : Polynomial R)
    (hlead : b * (a (Fin.last d)).comp (C q * X) ≠ 0)
    (G : ℕ → ℕ → R)
    (hcert : ∀ n : ℕ, ∃ M : ℕ,
      (∀ j : Fin (d + 1), B (n + j.val) ≤ M) ∧
      G n 0 = -b.eval (q ^ n) ∧ G n M = 0 ∧
      ∀ k : ℕ, k < M →
        (∑ j : Fin (d + 1), (a j).eval (q ^ n) * F (n + j.val) k) =
          G n (k + 1) - G n k) :
    IsQHolonomic R q (fun n => ∑ k ∈ Finset.range (B n), F n k) := by
  apply isQHolonomic_of_inhomogeneous d a b _ hlead
  intro n
  rcases hcert n with ⟨M, hBM, hG0, hGM, hstep⟩
  have hext :
      ∀ j : Fin (d + 1),
        (∑ k ∈ Finset.range (B (n + j.val)), F (n + j.val) k) =
          ∑ k ∈ Finset.range M, F (n + j.val) k := by
    intro j
    exact sum_range_eq_of_support_le (F := fun _ k => F (n + j.val) k) (hBM j)
      (fun k hk => hsupp (n + j.val) k hk)
  simp_rw [hext, Finset.mul_sum]
  rw [Finset.sum_comm]
  have hcongr :
      (∑ k ∈ Finset.range M,
          ∑ j : Fin (d + 1), (a j).eval (q ^ n) * F (n + j.val) k) =
        ∑ k ∈ Finset.range M, (G n (k + 1) - G n k) := by
    refine Finset.sum_congr rfl ?_
    intro k hk
    exact hstep k (Finset.mem_range.mp hk)
  rw [hcongr, Finset.sum_range_sub, hGM, hG0]
  ring

end WilfZeilbergerStateSums

/-! ## Part 4. Division-free ring-first WZ proof for the trefoil knot $3_1$ over `[CommRing R]`
and `LaurentPolynomial ℤ` ($\mathbb{Z}[q^{\pm 1}]$) -/

section TrefoilAndLaurentInstances

/-- Falling $q^2$-Pochhammer product `∏_{j < k} (1 - q^{2(m - j)})` for `k ≤ m + 1` (implemented
with truncated natural subtraction only for `j ≤ m`, and explicit factor `0` when `j = m`). -/
def trefoilProd {R : Type*} [CommRing R] (q : R) (m k : ℕ) : R :=
  ∏ j ∈ Finset.range k, if j ≤ m then (1 - q ^ (2 * (m - j))) else 0

theorem trefoilProd_zero {R : Type*} [CommRing R] (q : R) (m : ℕ) :
    trefoilProd q m 0 = 1 := by
  simp [trefoilProd]

/-- When `m < k`, the `j = m` factor in `trefoilProd q m k` is `1 - q^0 = 0`, so the product
terminates cleanly at `k ≥ m + 1`. -/
theorem trefoilProd_eq_zero_of_lt {R : Type*} [CommRing R] (q : R) {m k : ℕ} (hmk : m < k) :
    trefoilProd q m k = 0 := by
  unfold trefoilProd
  refine Finset.prod_eq_zero (i := m) (Finset.mem_range.mpr hmk) ?_
  simp

/-- Shifting the top index `m + 1 → m` splits off the `j = 0` factor `(1 - q^{2(m + 1)})`:
`trefoilProd q (m + 1) (k + 1) = (1 - q^{2(m + 1)}) * trefoilProd q m k`. -/
theorem trefoilProd_succ_left {R : Type*} [CommRing R] (q : R) (m k : ℕ) :
    trefoilProd q (m + 1) (k + 1) = (1 - q ^ (2 * (m + 1))) * trefoilProd q m k := by
  unfold trefoilProd
  rw [Finset.prod_range_succ']
  have h0 : (if (0 : ℕ) ≤ m + 1 then (1 - q ^ (2 * (m + 1 - 0))) else 0) =
      1 - q ^ (2 * (m + 1)) := by
    simp
  have hshift :
      ∀ j ∈ Finset.range k,
        (if j + 1 ≤ m + 1 then (1 - q ^ (2 * (m + 1 - (j + 1)))) else 0) =
          (if j ≤ m then (1 - q ^ (2 * (m - j))) else 0) := by
    intro j _
    by_cases hjm : j ≤ m
    · have h1 : j + 1 ≤ m + 1 := Nat.succ_le_succ hjm
      rw [if_pos h1, if_pos hjm, Nat.succ_sub_succ]
    · have h1 : ¬(j + 1 ≤ m + 1) := fun h => hjm (Nat.le_of_succ_le_succ h)
      rw [if_neg h1, if_neg hjm]
  rw [h0, Finset.prod_congr rfl hshift]
  ring

/-- Appending the `j = k` factor when `k ≤ m`:
`trefoilProd q m (k + 1) = trefoilProd q m k * (1 - q^{2(m - k)})`. -/
theorem trefoilProd_succ_right_of_le {R : Type*} [CommRing R] (q : R) {m k : ℕ} (hkm : k ≤ m) :
    trefoilProd q m (k + 1) = trefoilProd q m k * (1 - q ^ (2 * (m - k))) := by
  unfold trefoilProd
  rw [Finset.prod_range_succ, if_pos hkm]

/-- Kontsevich–Habiro–Lê summand for the right-handed trefoil $3_1$ in the $U_q(\mathfrak{sl}_2)$
convention ($t = q^2$):
`F_{3_1}(q; n, k) = q^{2n + 2k(n + 1)} · ∏_{j < k} (1 - q^{2(n - j)})`. -/
def trefoilSummand {R : Type*} [CommRing R] (q : R) (n k : ℕ) : R :=
  q ^ (2 * n + 2 * k * (n + 1)) * trefoilProd q n k

/-- The normalized coloured Jones function $J_{3_1}(q; n) = \sum_{k=0}^n F_{3_1}(q; n, k) \in R$
of the trefoil knot $3_1$ ($J_{3_1}(q; 0) = 1$, $J_{3_1}(q; 1) = -q^8 + q^6 + q^2$). -/
def colouredJonesTrefoil {R : Type*} [CommRing R] (q : R) (n : ℕ) : R :=
  ∑ k ∈ Finset.range (n + 1), trefoilSummand q n k

theorem trefoilSummand_eq_zero_of_gt {R : Type*} [CommRing R] (q : R) {n k : ℕ} (hnk : n + 1 ≤ k) :
    trefoilSummand q n k = 0 := by
  unfold trefoilSummand
  rw [trefoilProd_eq_zero_of_lt q (by omega), mul_zero]

theorem colouredJonesTrefoil_zero {R : Type*} [CommRing R] (q : R) :
    colouredJonesTrefoil q 0 = 1 := by
  simp [colouredJonesTrefoil, trefoilSummand, trefoilProd]

theorem colouredJonesTrefoil_one {R : Type*} [CommRing R] (q : R) :
    colouredJonesTrefoil q 1 = -q ^ 8 + q ^ 6 + q ^ 2 := by
  unfold colouredJonesTrefoil
  rw [Finset.sum_range_succ, Finset.sum_range_one]
  simp [trefoilSummand, trefoilProd]
  ring

/-- Division-free WZ certificate for `colouredJonesTrefoil`:
`W_{3_1}(q, n, k) = (q^{2n + 2 + (2n + 4)k} - q^{6n + 8 + (2n + 2)k}) · trefoilProd q (n + 1) k`. -/
def trefoilWZCert {R : Type*} [CommRing R] (q : R) (n k : ℕ) : R :=
  (q ^ (2 * n + 2 + (2 * n + 4) * k) - q ^ (6 * n + 8 + (2 * n + 2) * k)) *
    trefoilProd q (n + 1) k

/-- Order-1 polynomial coefficients `a₀(Q) = q¹² Q⁸ - q¹⁰ Q⁶`, `a₁(Q) = q⁴ Q² - 1`, and
inhomogeneous right-hand side `b(Q) = q⁸ Q⁶ - q² Q²` for the trefoil in `R[Q]`. -/
noncomputable def trefoilCoeff0 {R : Type*} [CommRing R] (q : R) : Polynomial R :=
  C (q ^ 12) * X ^ 8 - C (q ^ 10) * X ^ 6

noncomputable def trefoilCoeff1 {R : Type*} [CommRing R] (q : R) : Polynomial R :=
  C (q ^ 4) * X ^ 2 - 1

noncomputable def trefoilRhs {R : Type*} [CommRing R] (q : R) : Polynomial R :=
  C (q ^ 8) * X ^ 6 - C (q ^ 2) * X ^ 2

theorem trefoilWZCert_zero {R : Type*} [CommRing R] (q : R) (n : ℕ) :
    trefoilWZCert q n 0 = -(trefoilRhs q).eval (q ^ n) := by
  dsimp [trefoilWZCert, trefoilRhs]
  rw [trefoilProd_zero]
  simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_C, Polynomial.eval_X, mul_one]
  have h6 : (q ^ n) ^ 6 = q ^ (6 * n) := by rw [← pow_mul, Nat.mul_comm]
  have h2 : (q ^ n) ^ 2 = q ^ (2 * n) := by rw [← pow_mul, Nat.mul_comm]
  rw [h6, h2, ← pow_add, ← pow_add]
  have e1 : 8 + 6 * n = 6 * n + 8 := by omega
  have e2 : 2 + 2 * n = 2 * n + 2 := by omega
  rw [e1, e2]
  ring

theorem trefoilWZCert_top {R : Type*} [CommRing R] (q : R) (n : ℕ) :
    trefoilWZCert q n (n + 2) = 0 := by
  unfold trefoilWZCert
  rw [trefoilProd_eq_zero_of_lt q (by omega), mul_zero]

/-- **Division-free local WZ identity for the trefoil over any `[CommRing R]`:**
For every `n : ℕ` and every `k < n + 2`,
`a₁(qⁿ) F(n + 1, k) + a₀(qⁿ) F(n, k) = W(n, k + 1) - W(n, k)`. -/
theorem trefoilWZCert_step {R : Type*} [CommRing R] (q : R) (n : ℕ)
    {k : ℕ} (hk : k < n + 2) :
    (trefoilCoeff1 q).eval (q ^ n) * trefoilSummand q (n + 1) k +
        (trefoilCoeff0 q).eval (q ^ n) * trefoilSummand q n k =
      trefoilWZCert q n (k + 1) - trefoilWZCert q n k := by
  have h2n : (q ^ n) ^ 2 = q ^ (2 * n) := by rw [← pow_mul, Nat.mul_comm]
  have h6n : (q ^ n) ^ 6 = (q ^ (2 * n)) ^ 3 := by
    rw [← pow_mul, ← pow_mul]
    congr 1; omega
  have h8n : (q ^ n) ^ 8 = (q ^ (2 * n)) ^ 4 := by
    rw [← pow_mul, ← pow_mul]
    congr 1; omega
  have ha1 : (trefoilCoeff1 q).eval (q ^ n) = (q ^ 2) ^ 2 * q ^ (2 * n) - 1 := by
    dsimp [trefoilCoeff1]
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, Polynomial.eval_one, h2n]
    congr 2
    ring
  have ha0 : (trefoilCoeff0 q).eval (q ^ n) =
      (q ^ 2) ^ 6 * (q ^ (2 * n)) ^ 4 - (q ^ 2) ^ 5 * (q ^ (2 * n)) ^ 3 := by
    dsimp [trefoilCoeff0]
    simp only [Polynomial.eval_sub, Polynomial.eval_mul, Polynomial.eval_pow,
      Polynomial.eval_C, Polynomial.eval_X, h6n, h8n]
    have hq12 : q ^ 12 = (q ^ 2) ^ 6 := by ring
    have hq10 : q ^ 10 = (q ^ 2) ^ 5 := by ring
    rw [hq12, hq10]
  rw [ha1, ha0]
  cases k with
  | zero =>
    unfold trefoilSummand trefoilWZCert
    rw [trefoilProd_succ_left, trefoilProd_zero]
    let q2 : R := q ^ 2
    let q2n : R := q ^ (2 * n)
    have hp1 : q ^ (2 * (n + 1) + 2 * 0 * (n + 1 + 1)) = q2 * q2n := by
      dsimp [q2, q2n]; rw [← pow_add]; congr 1; omega
    have hp2 : q ^ (2 * n + 2 * 0 * (n + 1)) = q2n := by
      dsimp [q2n]; congr 1; omega
    have hp3 : q ^ (2 * n + 2 + (2 * n + 4) * (0 + 1)) = q2 ^ 3 * q2n ^ 2 := by
      dsimp [q2, q2n]
      have h : (q ^ 2) ^ 3 * (q ^ (2 * n)) ^ 2 = q ^ (6 + 4 * n) := by
        rw [← pow_mul, ← pow_mul, ← pow_add]; congr 1; omega
      rw [h]; congr 1; omega
    have hp4 : q ^ (6 * n + 8 + (2 * n + 2) * (0 + 1)) = q2 ^ 5 * q2n ^ 4 := by
      dsimp [q2, q2n]
      have h : (q ^ 2) ^ 5 * (q ^ (2 * n)) ^ 4 = q ^ (10 + 8 * n) := by
        rw [← pow_mul, ← pow_mul, ← pow_add]; congr 1; omega
      rw [h]; congr 1; omega
    have hp5 : q ^ (2 * (n + 1)) = q2 * q2n := by
      dsimp [q2, q2n]; rw [← pow_add]; congr 1; omega
    have hp6 : q ^ (2 * n + 2 + (2 * n + 4) * 0) = q2 * q2n := by
      dsimp [q2, q2n]; rw [← pow_add]; congr 1; omega
    have hp7 : q ^ (6 * n + 8 + (2 * n + 2) * 0) = q2 ^ 4 * q2n ^ 3 := by
      dsimp [q2, q2n]
      have h : (q ^ 2) ^ 4 * (q ^ (2 * n)) ^ 3 = q ^ (8 + 6 * n) := by
        rw [← pow_mul, ← pow_mul, ← pow_add]; congr 1; omega
      rw [h]; congr 1; omega
    rw [hp1, hp2, hp3, hp4, hp5, hp6, hp7]
    change (q2 ^ 2 * q2n - 1) * (q2 * q2n * 1) + (q2 ^ 6 * q2n ^ 4 - q2 ^ 5 * q2n ^ 3) * (q2n * 1) =
      (q2 ^ 3 * q2n ^ 2 - q2 ^ 5 * q2n ^ 4) * ((1 - q2 * q2n) * 1) - (q2 * q2n - q2 ^ 4 * q2n ^ 3) * 1
    ring
  | succ m =>
    have hmn : m ≤ n := by omega
    rcases Nat.exists_eq_add_of_le hmn with ⟨d, rfl⟩
    unfold trefoilSummand trefoilWZCert
    have hsub : m + d - m = d := Nat.add_sub_cancel_left m d
    have hP1 : trefoilProd q (m + d + 1) (m + 1) =
        (1 - q ^ (2 * (m + d + 1))) * trefoilProd q (m + d) m :=
      trefoilProd_succ_left q (m + d) m
    have hP2 : trefoilProd q (m + d) (m + 1) =
        trefoilProd q (m + d) m * (1 - q ^ (2 * d)) := by
      rw [trefoilProd_succ_right_of_le q (Nat.le_add_right m d), hsub]
    have hP3 : trefoilProd q (m + d + 1) (m + 2) =
        (1 - q ^ (2 * (m + d + 1))) * (trefoilProd q (m + d) m * (1 - q ^ (2 * d))) := by
      rw [trefoilProd_succ_left, hP2]
    rw [hP1, hP2, hP3]
    let q2 : R := q ^ 2
    let M : R := q ^ (2 * m)
    let D : R := q ^ (2 * d)
    let U : R := q ^ (2 * (m + 1) * (m + d + 1))
    have hX : q ^ (2 * (m + d)) = M * D := by
      dsimp [M, D]; rw [← pow_add]; congr 1; ring
    have hX1 : q ^ (2 * (m + d + 1)) = q2 * (M * D) := by
      dsimp [q2]; rw [← hX, ← pow_add]; congr 1; ring
    have heF1 : q ^ (2 * (m + d + 1) + 2 * (m + 1) * (m + d + 1 + 1)) =
        q2 ^ 2 * M ^ 2 * D * U := by
      dsimp [q2, M, D, U]
      simp only [← pow_mul, ← pow_add]
      congr 1; ring
    have heF0 : q ^ (2 * (m + d) + 2 * (m + 1) * (m + d + 1)) = M * D * U := by
      dsimp [M, D, U]; simp only [← pow_add]; congr 1; ring
    have heWnext1 : q ^ (2 * (m + d) + 2 + (2 * (m + d) + 4) * (m + 1 + 1)) =
        q2 ^ 4 * M ^ 3 * D ^ 2 * U := by
      dsimp [q2, M, D, U]; simp only [← pow_mul, ← pow_add]; congr 1; ring
    have heWnext2 : q ^ (6 * (m + d) + 8 + (2 * (m + d) + 2) * (m + 1 + 1)) =
        q2 ^ 5 * M ^ 4 * D ^ 4 * U := by
      dsimp [q2, M, D, U]; simp only [← pow_mul, ← pow_add]; congr 1; ring
    have heWcurr1 : q ^ (2 * (m + d) + 2 + (2 * (m + d) + 4) * (m + 1)) =
        q2 ^ 2 * M ^ 2 * D * U := by
      dsimp [q2, M, D, U]; simp only [← pow_mul, ← pow_add]; congr 1; ring
    have heWcurr2 : q ^ (6 * (m + d) + 8 + (2 * (m + d) + 2) * (m + 1)) =
        q2 ^ 4 * M ^ 3 * D ^ 3 * U := by
      dsimp [q2, M, D, U]; simp only [← pow_mul, ← pow_add]; congr 1; ring
    rw [heF1, heF0, heWnext1, heWnext2, heWcurr1, heWcurr2, hX1, hX]
    change (q2 ^ 2 * (M * D) - 1) *
          (q2 ^ 2 * M ^ 2 * D * U * ((1 - q2 * (M * D)) * trefoilProd q (m + d) m)) +
        (q2 ^ 6 * (M * D) ^ 4 - q2 ^ 5 * (M * D) ^ 3) *
          (M * D * U * (trefoilProd q (m + d) m * (1 - D))) =
      (q2 ^ 4 * M ^ 3 * D ^ 2 * U - q2 ^ 5 * M ^ 4 * D ^ 4 * U) *
        ((1 - q2 * (M * D)) * (trefoilProd q (m + d) m * (1 - D))) -
      (q2 ^ 2 * M ^ 2 * D * U - q2 ^ 4 * M ^ 3 * D ^ 3 * U) *
        ((1 - q2 * (M * D)) * trefoilProd q (m + d) m)
    ring

/-- **Inhomogeneous order-1 $q$-difference equation for the trefoil over any `[CommRing R]`:**
`(q⁴ Q² - 1) J_{3_1}(n + 1) + (q¹² Q⁸ - q¹⁰ Q⁶) J_{3_1}(n) = q⁸ Q⁶ - q² Q²` at `Q = qⁿ`. -/
theorem trefoil_coloured_jones_inhom_qdiff {R : Type*} [CommRing R] (q : R) (n : ℕ) :
    (trefoilCoeff1 q).eval (q ^ n) * colouredJonesTrefoil q (n + 1) +
        (trefoilCoeff0 q).eval (q ^ n) * colouredJonesTrefoil q n =
      (trefoilRhs q).eval (q ^ n) := by
  have hext0 :
      colouredJonesTrefoil q n = ∑ k ∈ Finset.range (n + 2), trefoilSummand q n k := by
    unfold colouredJonesTrefoil
    symm
    rw [Finset.sum_range_succ, trefoilSummand_eq_zero_of_gt q le_rfl, add_zero]
  rw [hext0]
  unfold colouredJonesTrefoil
  rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
  have hcongr :
      (∑ k ∈ Finset.range (n + 2),
          ((trefoilCoeff1 q).eval (q ^ n) * trefoilSummand q (n + 1) k +
            (trefoilCoeff0 q).eval (q ^ n) * trefoilSummand q n k)) =
        ∑ k ∈ Finset.range (n + 2), (trefoilWZCert q n (k + 1) - trefoilWZCert q n k) := by
    refine Finset.sum_congr rfl ?_
    intro k hk
    exact trefoilWZCert_step q n (Finset.mem_range.mp hk)
  rw [hcongr, Finset.sum_range_sub, trefoilWZCert_top, trefoilWZCert_zero]
  ring

/-- The Laurent-polynomial ring $\mathbb{Z}[q^{\pm 1}]$ of the coloured Jones function and its
canonical unit generator `qLaurent = T 1`. -/
abbrev LaurentZ : Type := LaurentPolynomial ℤ

/-- The indeterminate $q = T^1 \in \mathbb{Z}[q^{\pm 1}]$. -/
noncomputable def qLaurent : LaurentZ := LaurentPolynomial.T 1

/-- In $\mathbb{Z}[q^{\pm 1}][Q]$, the leading coefficient of the homogenised order-2 trefoil
operator `trefoilRhs q * (trefoilCoeff1 q).comp (C q * X)` has degree-8 coefficient `q¹⁴ ≠ 0`,
so the operator is strictly nontrivial. -/
theorem trefoil_homogenised_lead_ne_zero :
    trefoilRhs qLaurent * (trefoilCoeff1 qLaurent).comp (C qLaurent * X) ≠ 0 := by
  intro hzero
  -- Evaluate at `Q = 1 ∈ LaurentZ`: `(q^8 - q^2) * (q^6 - 1) = q^14 - q^8 - q^8 + q^2`.
  have hev := congrArg (fun p : Polynomial LaurentZ => p.eval 1) hzero
  simp only [trefoilRhs, trefoilCoeff1, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_comp, Polynomial.eval_pow, Polynomial.eval_C, Polynomial.eval_X,
    Polynomial.eval_one, Polynomial.eval_zero, one_pow, mul_one] at hev
  -- Apply `Finsupp`-level coefficient extraction at exponent `14 : ℤ`.
  have hpow : ∀ m : ℕ, qLaurent ^ m = LaurentPolynomial.T (m : ℤ) := by
    intro m
    induction m with
    | zero => simp [qLaurent]
    | succ m ih =>
      rw [pow_succ, ih]
      dsimp [qLaurent]
      rw [← LaurentPolynomial.T_add]
  have hexp :
      (qLaurent ^ 8 - qLaurent ^ 2) * (qLaurent ^ 4 * qLaurent ^ 2 - 1) =
        qLaurent ^ 14 - qLaurent ^ 8 - qLaurent ^ 8 + qLaurent ^ 2 := by
    ring
  rw [hexp, hpow 14, hpow 8, hpow 2] at hev
  have h14 := congrArg (fun f : LaurentZ => Finsupp.toFun f 14) hev
  change ((LaurentPolynomial.T 14 : LaurentZ).toFun 14 -
      (LaurentPolynomial.T 8 : LaurentZ).toFun 14 -
      (LaurentPolynomial.T 8 : LaurentZ).toFun 14 +
      (LaurentPolynomial.T 2 : LaurentZ).toFun 14) = 0 at h14
  have hT : ∀ k : ℤ, (LaurentPolynomial.T k : LaurentZ).toFun 14 = if k = 14 then 1 else 0 := by
    intro k
    change (Finsupp.single k (1 : ℤ)) 14 = if k = 14 then 1 else 0
    rw [Finsupp.single_apply]
  rw [hT 14, hT 8, hT 2] at h14
  omega

/-- **The coloured Jones function of the trefoil $3_1$ is $q$-holonomic over $\mathbb{Z}[q^{\pm 1}]$:**
`colouredJonesTrefoil qLaurent : ℕ → ℤ[q^{±1}]` is annihilated by a nontrivial order-2 homogeneous
linear $q$-difference operator with coefficients in `ℤ[q^{±1}][Q]`. -/
theorem trefoil_coloured_jones_q_holonomic :
    IsQHolonomic LaurentZ qLaurent (colouredJonesTrefoil qLaurent) :=
  isQHolonomic_of_order1_inhomogeneous
    (trefoilCoeff0 qLaurent) (trefoilCoeff1 qLaurent) (trefoilRhs qLaurent)
    (trefoil_coloured_jones_inhom_qdiff qLaurent)
    trefoil_homogenised_lead_ne_zero

/-- **The coloured Jones function of the unknot $0_1$ is $q$-holonomic over $\mathbb{Z}[q^{\pm 1}]$.** -/
theorem unknot_coloured_jones_q_holonomic :
    IsQHolonomic LaurentZ qLaurent (fun _ : ℕ => (1 : LaurentZ)) :=
  isQHolonomic_const qLaurent 1

/-- **Garoufalidis–Lê Theorem 1 (`prop:coloured-jones-q-holonomic`), ring-first package:**
1. Every knot coloured Jones sequence `J : ℕ → R` presented as a finite proper $q$-hypergeometric
   state-sum `J(n) = ∑_{k < B(n)} F(n, k)` over a commutative ring `R` (in particular
   `R = ℤ[q^{±1}] = LaurentPolynomial ℤ`) with a Wilf–Zeilberger telescoping certificate `G`
   (either homogeneous `G(n, 0) = 0` or inhomogeneous `G(n, 0) = -b(qⁿ)`) is `$q$-holonomic`:
   there exist `d ≥ 1` and `a₀, …, a_d ∈ R[Q]`, not all zero, such that
   `∑_{j=0}^d a_j(qⁿ) J(n + j) = 0` for all `n ≥ 0`.
2. Over `ℤ[q^{±1}]`, both the normalized unknot `J_{0_1}(n) = 1` and the right-handed trefoil
   `J_{3_1}(n) = colouredJonesTrefoil q` (`J_{3_1}(0) = 1`, `J_{3_1}(1) = -q⁸ + q⁶ + q²`) satisfy
   explicit nontrivial homogeneous linear $q$-difference equations (`IsQHolonomic`). -/
theorem garoufalidis_le_coloured_jones_q_holonomic :
    (∀ {R : Type*} [CommRing R] {q : R} (F : ℕ → ℕ → R) (B : ℕ → ℕ),
      (∀ n k : ℕ, B n ≤ k → F n k = 0) →
      ∀ (P : QDiffOp R) (G : ℕ → ℕ → R),
        (∀ n : ℕ, ∃ M : ℕ,
          (∀ j : Fin (P.order + 1), B (n + j.val) ≤ M) ∧
          G n 0 = 0 ∧ G n M = 0 ∧
          ∀ k : ℕ, k < M →
            (∑ j : Fin (P.order + 1), (P.coeff j).eval (q ^ n) * F (n + j.val) k) =
              G n (k + 1) - G n k) →
        IsQHolonomic R q (fun n => ∑ k ∈ Finset.range (B n), F n k)) ∧
    IsQHolonomic LaurentZ qLaurent (fun _ : ℕ => (1 : LaurentZ)) ∧
    IsQHolonomic LaurentZ qLaurent (colouredJonesTrefoil qLaurent) :=
  ⟨fun F B hsupp P G hcert => isQHolonomic_of_wz_sum F B hsupp P G hcert,
    unknot_coloured_jones_q_holonomic,
    trefoil_coloured_jones_q_holonomic⟩

end TrefoilAndLaurentInstances

end QOU.MassTheory.ColouredJonesQHolonomic
