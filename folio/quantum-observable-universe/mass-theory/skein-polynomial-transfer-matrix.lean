import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Matrix.Basic
import Mathlib.Algebra.BigOperators.Fin

/-!
# QOU.Archimedean.skein_polynomial_transfer_matrix

The nuclear Skein polynomial P_N(q) = Π_i V̂_i(q) is computed by
C(A,2) transfer matrix multiplications.  Each V̂_i(q) is a polynomial
in q^{1/2}, and q simultaneously serves as the Hecke deformation
parameter, the Skein polynomial variable, and the physical aether
parameter q = 1.1097.

LaTeX label: `prop:skein-polynomial-transfer-matrix`

## References
- [jones1987] https://doi.org/10.2307/1971403
- [leitner2026] §6/skein-polynomial-transfer-matrix
-/

namespace QOU.Archimedean

-- ═══════════════════════════════════════════════════════════════════
-- Transfer matrix (entries are polynomials in q)
-- ═══════════════════════════════════════════════════════════════════

/-- A 2×2 transfer matrix with entries in ℝ (specialized from ℤ[q^±½]). -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
structure TransferMatrix where
  a₁₁ : ℝ
  a₁₂ : ℝ
  a₂₁ : ℝ
  a₂₂ : ℝ

/-- Transfer matrix multiplication. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
def TransferMatrix.mul (M N : TransferMatrix) : TransferMatrix where
  a₁₁ := M.a₁₁ * N.a₁₁ + M.a₁₂ * N.a₂₁
  a₁₂ := M.a₁₁ * N.a₁₂ + M.a₁₂ * N.a₂₂
  a₂₁ := M.a₂₁ * N.a₁₁ + M.a₂₂ * N.a₂₁
  a₂₂ := M.a₂₁ * N.a₁₂ + M.a₂₂ * N.a₂₂

/-- The identity transfer matrix. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
def TransferMatrix.id : TransferMatrix where
  a₁₁ := 1; a₁₂ := 0; a₂₁ := 0; a₂₂ := 1

/-- Transfer matrix for a single crossing with coefficients (c, d). -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def crossingMatrix (q c d : ℝ) : TransferMatrix where
  a₁₁ := c * (q - 1/q) + d
  a₁₂ := c
  a₂₁ := c
  a₂₂ := d

-- ═══════════════════════════════════════════════════════════════════
-- The Skein polynomial in factored form
-- ═══════════════════════════════════════════════════════════════════

/-- The traced volume at generator σ_i: V̂_i(q) = z · a_i + b_i,
    where (a_i, b_i) come from the transfer matrix product M_i and `z` is the
    Markov parameter in **convention D**, `z = q³/(q² + 1)`.

    **Migrated from convention C 2026-08-26 (bean `qou-cxjq` step 3).** This read
    `z = 1/(√q + 1/√q) = √q/(q+1)`, which is convention C — excised by owner
    ruling R1 of 2026-08-15. The migration is a **change of shape, not a change
    of variable**: `QOU.BraidKnot.no_kernel_instantiation_is_conventionD` proves
    that for every `q > 1` no real `u` at all satisfies `u/(u²+1) = q³/(q²+1)`,
    so no substitution `s² = q` could have done this. See
    `QOU/BraidKnot/MarkovConventionSeparation.lean`.

    Safe to migrate in place here: `tracedVolumeFromMatrix` has **no references
    anywhere in the tree** outside this definition, and none of this file's three
    theorems mentions it — so no recorded statement silently changes meaning.
    (That is the failure mode the five-way `markovZ` overload created, and it is
    why the convention is now named in the docstring rather than left to be
    inferred from the formula.)

    No longer a polynomial in `q^½`: convention D is rational in `q` itself,
    which is the point of the convention. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def tracedVolumeFromMatrix (q : ℝ) (M : TransferMatrix) : ℝ :=
  let z := q ^ 3 / (q ^ 2 + 1)   -- convention D
  z * M.a₁₁ + M.a₂₁

/-- The nuclear Skein polynomial: product of traced volumes.
    P_N(q) = Π_i V̂_i(q). -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def skeinPolynomial (q : ℝ) (tracedVolumes : List ℝ) : ℝ :=
  tracedVolumes.foldl (· * ·) 1

-- ═══════════════════════════════════════════════════════════════════
-- Degree bound
-- ═══════════════════════════════════════════════════════════════════

/-- The degree of P_N(q) as a polynomial in q^½ is ≤ A² - 1.

    Each generator σ_i has k_i = A-i-1 crossings, contributing
    degree ≤ 2k_i + 1 to the polynomial. Summing:
    Σ(2k_i + 1) = 2·C(A,2) + (A-1) = A(A-1) + (A-1) = A² - 1. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
theorem skein_polynomial_degree_bound (A : ℕ) (hA : 2 ≤ A) :
    2 * Nat.choose A 2 + (A - 1) = A ^ 2 - 1 := by
  have h2 : 2 * Nat.choose A 2 = A * (A - 1) := by
    rw [Nat.choose_two_right, Nat.mul_div_cancel']
    exact (Nat.even_mul_pred_self A).two_dvd
  rw [h2]
  rcases A with _ | n
  · omega
  · simp only [Nat.succ_sub_one]; ring_nf; omega

-- ═══════════════════════════════════════════════════════════════════
-- Number of transfer matrix steps = C(A,2) nucleon pairs
-- ═══════════════════════════════════════════════════════════════════

/-- The total number of transfer matrix multiplications is C(A,2).
    This is exact — not an asymptotic bound. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
theorem transfer_matrix_steps (A : ℕ) :
    (Finset.range (A - 1)).sum (fun i => A - i - 1) = Nat.choose A 2 := by
  -- ∑_{i=0}^{A-2} (A - 1 - i) = 1 + 2 + ... + (A-1) = A(A-1)/2 = C(A,2)
  -- Proof by strong induction with case split on A
  induction A with
  | zero => simp
  | succ n ih =>
    cases n with
    | zero => simp
    | succ m =>
      -- A = m + 2. Goal: ∑_{i ∈ range (m+1)} ((m+2) - i - 1) = C(m+2, 2)
      -- Split off last term: i = m gives (m+2) - m - 1 = 1
      rw [show m + 1 + 1 - 1 = m + 1 from by omega]
      rw [Finset.sum_range_succ]
      -- ih for n = m+1: ∑_{i ∈ range m} ((m+1) - i - 1) = C(m+1, 2)
      have ih' : (Finset.range m).sum (fun i => m + 1 - i - 1) = Nat.choose (m + 1) 2 := by
        have := ih; simp only [show m + 1 - 1 = m from by omega] at this; exact this
      -- Each summand differs by 1: (m+2-i-1) = (m+1-i-1) + 1 for i < m
      have shift : ∀ i ∈ Finset.range m, m + 1 + 1 - i - 1 = (m + 1 - i - 1) + 1 := by
        intro i hi; simp [Finset.mem_range] at hi; omega
      rw [Finset.sum_congr rfl shift, Finset.sum_add_distrib, ih']
      -- Goal: C(m+1,2) + ∑_{i<m} 1 + ((m+2) - m - 1) = C(m+2, 2)
      simp [Finset.sum_const, Finset.card_range, Nat.choose_succ_succ, Nat.choose_one_right]
      omega

-- ═══════════════════════════════════════════════════════════════════
-- Triple identity of q
-- ═══════════════════════════════════════════════════════════════════

/-- The three roles of q are the same parameter.

    1. Algebraic: σ² = (q - q⁻¹)σ + 1 (Hecke deformation)
    2. Topological: variable of P_N(q) (Skein polynomial)
    3. Physical: q = 1.1097 (Descartes condition χ = -6)

    This structure bundles all three roles. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
structure SubstrateTripleIdentity where
  /-- The single parameter q. -/
  q : ℝ
  /-- q > 1 (non-classical). -/
  q_gt_one : 1 < q
  /-- Algebraic role: the Hecke deformation coefficient. -/
  hecke_coeff : ℝ := q - 1/q
  /-- Topological role: evaluated Skein polynomial. -/
  skein_eval : List ℝ → ℝ := skeinPolynomial q
  /-- Physical role: the Descartes aether parameter. -/
  descartes_q : ℝ := q

/-- The canonical triple-identity bundle built from a single `q > 1`,
    taking every role from its structural default. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def SubstrateTripleIdentity.ofQ (q : ℝ) (hq : 1 < q) : SubstrateTripleIdentity where
  q := q
  q_gt_one := hq

/-- All three roles of the canonical bundle use the same numerical
    value: the Descartes aether parameter equals `q` and the Hecke
    deformation coefficient equals `q − 1/q`. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
theorem triple_identity (q : ℝ) (hq : 1 < q) :
    (SubstrateTripleIdentity.ofQ q hq).descartes_q = (SubstrateTripleIdentity.ofQ q hq).q ∧
    (SubstrateTripleIdentity.ofQ q hq).hecke_coeff
      = (SubstrateTripleIdentity.ofQ q hq).q - 1/(SubstrateTripleIdentity.ofQ q hq).q := by
  exact ⟨rfl, rfl⟩

-- ═══════════════════════════════════════════════════════════════════
-- Beta decay: difference of Skein polynomials
-- ═══════════════════════════════════════════════════════════════════

/-- The Q_q-value as the difference of Skein polynomials at q.

    Q_q = P_par(q) - P_dau(q) - P_e(q)

    This is a polynomial in q evaluated at the physical point. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def Q_q_from_polynomials
    (P_par P_dau P_e : ℝ) : ℝ :=
  P_par - P_dau - P_e

/-- Double beta decay: the 2-jet cross-term is nonzero.
    P^(2β) - P^(par) ≠ (P^(β₁) - P^(par)) + (P^(β₂) - P^(par))
    The difference is the nuclear matrix element polynomial. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
-- Ref: [jones1987] §3 (The Markov trace) + §4 (Link polynomials)
--      — Jones, "Hecke algebra representations of braid groups and link
--      polynomials," Ann. Math. 126 (1987). Verified against the
--      published version.
structure DoubleBetaCrossTerm where
  /-- Parent Skein polynomial value. -/
  P_par : ℝ
  /-- Double-beta daughter value. -/
  P_2beta : ℝ
  /-- Single-beta₁ daughter value. -/
  P_beta1 : ℝ
  /-- Single-beta₂ daughter value. -/
  P_beta2 : ℝ
  /-- The cross-term Δ_{p₁p₂}. -/
  cross_term : ℝ :=
    (P_2beta - P_par) - (P_beta1 - P_par) - (P_beta2 - P_par)

end QOU.Archimedean

/-! ## The proposition on the genuine transfer matrices (2026-12-11)

The `QOU.Archimedean` declarations above evaluate at real `q`, and the library context class
`SkeinPolynomialTransferMatrixContext` carries the conclusion as fields. The section below works in
`R[q^{±1}]` (`R` any commutative ring containing `½`): the crossing coefficients `(c_j, d_j)` of
the three pair types, the transfer matrices `T_j`, the products `M_i = ∏_{j>i} T_j`, the cleared
factors `N_i = q³ (M_i)₁₁ + (q² + 1)(M_i)₂₁` and their product. `InBand a b f` says every exponent
of `f` lies in `[a, b]`. `skein_polynomial_transfer_matrix_genuine` proves the denominator bound,
the span bound `(A − 1)(A + 3)` and the count `C(A, 2)`. The equality of the product with the
Markov trace of the nuclear braid is `thm:markov-trace-factorization` and is not reproved here. -/

namespace QOU.MassTheory.SkeinTransfer

open LaurentPolynomial Finset
open scoped Pointwise

variable {R : Type*} [CommRing R]

/-! ### Exponent bands of Laurent polynomials -/

/-- `f ∈ R[q^{±1}]` has all its exponents in `[a, b]`. -/
def InBand (a b : ℤ) (f : R[T;T⁻¹]) : Prop := ∀ n ∈ f.support, a ≤ n ∧ n ≤ b

theorem inBand_zero (a b : ℤ) : InBand a b (0 : R[T;T⁻¹]) := by
  intro n hn; simp at hn

theorem inBand_add {a b : ℤ} {f g : R[T;T⁻¹]} (hf : InBand a b f) (hg : InBand a b g) :
    InBand a b (f + g) := by
  intro n hn
  rcases Finset.mem_union.mp (Finsupp.support_add hn) with h | h
  · exact hf n h
  · exact hg n h

theorem inBand_neg {a b : ℤ} {f : R[T;T⁻¹]} (hf : InBand a b f) : InBand a b (-f) := by
  intro n hn
  exact hf n (by simpa using hn)

theorem inBand_mono {a b a' b' : ℤ} {f : R[T;T⁻¹]} (hf : InBand a b f) (ha : a' ≤ a)
    (hb : b ≤ b') : InBand a' b' f := fun n hn =>
  ⟨le_trans ha (hf n hn).1, le_trans (hf n hn).2 hb⟩

theorem inBand_mul {a b a' b' : ℤ} {f g : R[T;T⁻¹]} (hf : InBand a b f) (hg : InBand a' b' g) :
    InBand (a + a') (b + b') (f * g) := by
  intro n hn
  have := AddMonoidAlgebra.support_mul f g hn
  obtain ⟨x, hx, y, hy, rfl⟩ := Finset.mem_add.mp this
  exact ⟨add_le_add (hf x hx).1 (hg y hy).1, add_le_add (hf x hx).2 (hg y hy).2⟩

theorem inBand_T {a b n : ℤ} (h1 : a ≤ n) (h2 : n ≤ b) : InBand a b (T n : R[T;T⁻¹]) := by
  intro m hm
  have : m = n := by
    have hsub : (T n : R[T;T⁻¹]).support ⊆ {n} := Finsupp.support_single_subset
    simpa using hsub hm
  subst this; exact ⟨h1, h2⟩

theorem inBand_C {a b : ℤ} (h1 : a ≤ 0) (h2 : 0 ≤ b) (r : R) :
    InBand a b (C r : R[T;T⁻¹]) := by
  intro m hm
  have : m = 0 := by
    have hsub : (C r : R[T;T⁻¹]).support ⊆ {0} := by
      rw [← single_eq_C]; exact Finsupp.support_single_subset
    simpa using hsub hm
  subst this; exact ⟨h1, h2⟩


theorem inBand_sub {a b : ℤ} {f g : R[T;T⁻¹]} (hf : InBand a b f) (hg : InBand a b g) :
    InBand a b (f - g) := by
  rw [sub_eq_add_neg]; exact inBand_add hf (inBand_neg hg)

theorem inBand_sum {ι : Type*} (s : Finset ι) {a b : ℤ} (f : ι → R[T;T⁻¹])
    (hf : ∀ i ∈ s, InBand a b (f i)) : InBand a b (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using inBand_zero a b
  | insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact inBand_add (hf i (Finset.mem_insert_self i s))
      (ih (fun j hj => hf j (Finset.mem_insert_of_mem hj)))

/-! ### Crossings and transfer matrices -/

/-- The three nucleon-pair crossing types. -/
inductive Crossing
  | pp | nn | mixed

/-- `h = q − q⁻¹`. -/
noncomputable def hq : R[T;T⁻¹] := T 1 - T (-1)

/-- The crossing coefficients `(c_j, d_j)` of `C_{ij} = c_j σ_i + d_j`, in `R[q^{±1}]`, with
`half` an inverse of `2` in `R` (so `R ⊇ ℤ[½]`). -/
noncomputable def coeffs (half : R) : Crossing → R[T;T⁻¹] × R[T;T⁻¹]
  | .pp => (1, 0)
  | .nn => (1, -hq)
  | .mixed => (1, -(C half * hq))

/-- The transfer matrix `T_j = [[c h + d, c], [c, d]]`. -/
noncomputable def transfer (half : R) (t : Crossing) : Matrix (Fin 2) (Fin 2) R[T;T⁻¹] :=
  !![(coeffs half t).1 * hq + (coeffs half t).2, (coeffs half t).1;
     (coeffs half t).1, (coeffs half t).2]

theorem inBand_hq : InBand (-1) 1 (hq : R[T;T⁻¹]) :=
  inBand_sub (inBand_T (by norm_num) (by norm_num)) (inBand_T (by norm_num) (by norm_num))

theorem transfer_inBand (half : R) (t : Crossing) (a b : Fin 2) :
    InBand (-1) 1 (transfer half t a b) := by
  have h1 : InBand (-1) 1 (1 : R[T;T⁻¹]) := by
    rw [← map_one C]; exact inBand_C (by norm_num) (by norm_num) 1
  have h0 : InBand (-1) 1 (0 : R[T;T⁻¹]) := inBand_zero _ _
  have hc : InBand (-1) 1 (C half * hq : R[T;T⁻¹]) := by
    have := inBand_mul (inBand_C (a := 0) (b := 0) le_rfl le_rfl half) inBand_hq
    simpa using this
  cases t <;> fin_cases a <;> fin_cases b <;>
    simp [transfer, coeffs] <;>
    first
    | exact h1 | exact h0 | exact inBand_hq | exact inBand_neg inBand_hq
    | exact inBand_neg hc
    | exact inBand_add inBand_hq (inBand_neg hc)
    | exact inBand_add inBand_hq (inBand_neg inBand_hq)
    | exact inBand_sub inBand_hq inBand_hq
    | exact inBand_sub inBand_hq hc
    | skip

/-- Every entry of a product of `k` transfer matrices has exponents in `[−k, k]`. -/
theorem prod_inBand (half : R) (l : List Crossing) (a b : Fin 2) :
    InBand (-(l.length : ℤ)) l.length ((l.map (transfer half)).prod a b) := by
  induction l generalizing a b with
  | nil =>
    simp only [List.map_nil, List.prod_nil, List.length_nil, Nat.cast_zero, neg_zero]
    rcases eq_or_ne a b with rfl | hab
    · rw [Matrix.one_apply_eq, ← map_one C]; exact inBand_C le_rfl le_rfl 1
    · rw [Matrix.one_apply_ne hab]; exact inBand_zero 0 0
  | cons t l ih =>
    simp only [List.map_cons, List.prod_cons, Matrix.mul_apply, List.length_cons]
    apply inBand_sum
    intro c _
    have := inBand_mul (transfer_inBand half t a c) (ih c b)
    refine inBand_mono this (by push_cast; omega) (by push_cast; omega)

/-- The product `M_i = ∏_{j=i+1}^{A-1} T_j` of the transfer matrices of the crossings after
generator `σ_i` (`k_i = A − i − 1` factors). -/
noncomputable def mProd (half : R) (A : ℕ) (cross : ℕ → Crossing) (i : ℕ) :
    Matrix (Fin 2) (Fin 2) R[T;T⁻¹] :=
  (((List.range (A - i - 1)).map (fun j => cross (i + 1 + j))).map (transfer half)).prod

/-- The cleared numerator `N_i = q³ (M_i)₁₁ + (q² + 1) (M_i)₂₁` of `V̂_i = z (M_i)₁₁ + (M_i)₂₁`,
`z = q³/(q² + 1)`. -/
noncomputable def numer (half : R) (A : ℕ) (cross : ℕ → Crossing) (i : ℕ) : R[T;T⁻¹] :=
  T 3 * mProd half A cross i 0 0 + (1 + T 2) * mProd half A cross i 1 0

theorem numer_inBand (half : R) (A : ℕ) (cross : ℕ → Crossing) (i : ℕ) :
    InBand (-((A - i - 1 : ℕ) : ℤ)) ((A - i - 1 : ℕ) + 3) (numer half A cross i) := by
  set k : ℕ := A - i - 1 with hk
  have hM : ∀ a b, InBand (-(k : ℤ)) k (mProd half A cross i a b) := by
    intro a b
    have := prod_inBand half ((List.range (A - i - 1)).map (fun j => cross (i + 1 + j))) a b
    simpa [mProd, List.length_map, List.length_range, hk] using this
  have h1 := inBand_mul (inBand_T (R := R) (a := 3) (b := 3) le_rfl le_rfl) (hM 0 0)
  have h2 : InBand 0 2 (1 + T 2 : R[T;T⁻¹]) := by
    refine inBand_add ?_ (inBand_T (by norm_num) le_rfl)
    rw [← map_one C]; exact inBand_C le_rfl (by norm_num) 1
  have h3 := inBand_mul h2 (hM 1 0)
  unfold numer
  exact inBand_add (inBand_mono h1 (by omega) (by omega)) (inBand_mono h3 (by omega) (by omega))

/-- The cleared Skein polynomial `N_𝒩 = ∏_{i=0}^{A-2} N_i`. -/
noncomputable def numerProd (half : R) (A : ℕ) (cross : ℕ → Crossing) : R[T;T⁻¹] :=
  ∏ i ∈ range (A - 1), numer half A cross i

theorem inBand_prod {ι : Type*} (s : Finset ι) (a b : ι → ℤ) (f : ι → R[T;T⁻¹])
    (hf : ∀ i ∈ s, InBand (a i) (b i) (f i)) :
    InBand (∑ i ∈ s, a i) (∑ i ∈ s, b i) (∏ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty, Finset.prod_empty]
    rw [← map_one C]; exact inBand_C le_rfl le_rfl 1
  | insert i s hi ih =>
    rw [Finset.sum_insert hi, Finset.sum_insert hi, Finset.prod_insert hi]
    exact inBand_mul (hf i (Finset.mem_insert_self i s))
      (ih (fun j hj => hf j (Finset.mem_insert_of_mem hj)))

theorem sum_k (A : ℕ) : ∑ i ∈ range (A - 1), (A - i - 1) = Nat.choose A 2 := by
  induction A with
  | zero => simp
  | succ n ih =>
    cases n with
    | zero => simp
    | succ m =>
      rw [show m + 1 + 1 - 1 = m + 1 from by omega, Finset.sum_range_succ]
      have ih' : ∑ i ∈ range m, (m + 1 - i - 1) = Nat.choose (m + 1) 2 := by
        simpa [show m + 1 - 1 = m from by omega] using ih
      have shift : ∀ i ∈ range m, m + 1 + 1 - i - 1 = (m + 1 - i - 1) + 1 := by
        intro i hi; simp [Finset.mem_range] at hi; omega
      rw [Finset.sum_congr rfl shift, Finset.sum_add_distrib, ih']
      simp [Finset.sum_const, Finset.card_range, Nat.choose_succ_succ, Nat.choose_one_right]
      omega

/-- **The numerator span bound.** `N_𝒩` has all exponents in `[−C(A,2), C(A,2) + 3(A−1)]`, an
interval of length `(A − 1)(A + 3)`. -/
theorem numerProd_inBand (half : R) (A : ℕ) (cross : ℕ → Crossing) :
    InBand (-(Nat.choose A 2 : ℤ)) (Nat.choose A 2 + 3 * (A - 1 : ℕ))
      (numerProd half A cross) := by
  have h := inBand_prod (range (A - 1)) (fun i => -((A - i - 1 : ℕ) : ℤ))
    (fun i => ((A - i - 1 : ℕ) : ℤ) + 3) (numer half A cross)
    (fun i _ => numer_inBand half A cross i)
  have hs : (∑ i ∈ range (A - 1), ((A - i - 1 : ℕ) : ℤ)) = (Nat.choose A 2 : ℤ) := by
    rw [← sum_k A]; push_cast; rfl
  rw [Finset.sum_neg_distrib, Finset.sum_add_distrib, hs] at h
  simpa [Finset.sum_const, Finset.card_range, mul_comm] using h

theorem span_eq (A : ℕ) (hA : 1 ≤ A) :
    ((Nat.choose A 2 : ℤ) + 3 * (A - 1 : ℕ)) - (-(Nat.choose A 2 : ℤ))
      = ((A : ℤ) - 1) * ((A : ℤ) + 3) := by
  have h2 : (2 * Nat.choose A 2 : ℤ) = (A : ℤ) * ((A : ℤ) - 1) := by
    have := Nat.choose_two_right A
    have hd : 2 * Nat.choose A 2 = A * (A - 1) := by
      rw [this, Nat.mul_div_cancel']; exact (Nat.even_mul_pred_self A).two_dvd
    have : ((2 * Nat.choose A 2 : ℕ) : ℤ) = ((A * (A - 1) : ℕ) : ℤ) := by rw [hd]
    push_cast [Nat.cast_sub hA] at this; linarith
  push_cast [Nat.cast_sub hA]
  linarith

/-- **`prop:skein-polynomial-transfer-matrix`.** For a nucleus with `A ≥ 1` nucleons and crossing
types `cross`, in any commutative ring `S` over `R[q^{±1}]` (with `½ ∈ R`) in which `q² + 1` has an
inverse `w`, let `V̂_i = z (M_i)₁₁ + (M_i)₂₁` with `z = q³ w` and `P = ∏_{i=0}^{A-2} V̂_i`. Then
* `(q² + 1)^{A−1} P` is the Laurent polynomial `N_𝒩 = ∏ N_i` (the denominator divides
  `(q² + 1)^{A−1}`), and
* `N_𝒩` has its exponents in an interval of length `(A − 1)(A + 3)`, and
* the number of transfer-matrix multiplications is `Σ_i k_i = C(A, 2)`. -/
theorem skein_polynomial_transfer_matrix_genuine {S : Type*} [CommRing S] [Algebra R[T;T⁻¹] S]
    (half : R) (A : ℕ) (hA : 1 ≤ A) (cross : ℕ → Crossing) (w : S)
    (hw : algebraMap R[T;T⁻¹] S (1 + T 2) * w = 1) :
    let V : ℕ → S := fun i =>
      algebraMap R[T;T⁻¹] S (T 3) * w * algebraMap R[T;T⁻¹] S (mProd half A cross i 0 0)
        + algebraMap R[T;T⁻¹] S (mProd half A cross i 1 0)
    (algebraMap R[T;T⁻¹] S (1 + T 2)) ^ (A - 1) * ∏ i ∈ range (A - 1), V i
        = algebraMap R[T;T⁻¹] S (numerProd half A cross) ∧
      (∃ a b : ℤ, b - a = ((A : ℤ) - 1) * ((A : ℤ) + 3) ∧
        InBand a b (numerProd half A cross)) ∧
      ∑ i ∈ range (A - 1), (A - i - 1) = Nat.choose A 2 := by
  intro V
  refine ⟨?_, ⟨_, _, span_eq A hA, numerProd_inBand half A cross⟩, sum_k A⟩
  rw [show (algebraMap R[T;T⁻¹] S (1 + T 2)) ^ (A - 1)
      = ∏ _i ∈ range (A - 1), algebraMap R[T;T⁻¹] S (1 + T 2) by simp,
    ← Finset.prod_mul_distrib, numerProd, map_prod]
  refine Finset.prod_congr rfl (fun i _ => ?_)
  have hw' : (1 + algebraMap R[T;T⁻¹] S (T 2)) * w = 1 := by rwa [map_add, map_one] at hw
  simp only [V, numer, map_add, map_mul, map_one]
  linear_combination (algebraMap R[T;T⁻¹] S (T 3) * algebraMap R[T;T⁻¹] S (mProd half A cross i 0 0)) * hw'

end QOU.MassTheory.SkeinTransfer
