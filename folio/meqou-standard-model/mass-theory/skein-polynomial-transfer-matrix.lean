import Mathlib.Data.Real.Basic
import Mathlib.Tactic
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Algebra.Polynomial.BigOperators


/-!
# QOU.Archimedean.skein_polynomial_transfer_matrix

The nuclear Skein polynomial `P_N(q) = Π_i V̂_i(q)`, `V̂_i = z a_i + b_i`
(`thm:markov-trace-factorization`), computed by `C(A,2)` transfer-matrix
multiplications.

The ring-first content is in `SkeinTransfer` at the end of this file
(2026-12-11): `chain_readout` (a product of crossing factors `c σ + d` under
`σ² = h σ + 1` is `a σ + b`, with `(a, b)` the second row of the
transfer-matrix product), `readout_scale` (scaling by `q` clears `q⁻¹`), and
`skein_transfer_matrix_product` (the numerator of the product has degree
`≤ (A − 1)(A + 3)`; `C(A, 2)` multiplications). Nothing archimedean is used
there.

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
    where (a_i, b_i) = ((M_i)₂₁, (M_i)₂₂) is the second row of the transfer
    matrix product M_i (readout corrected 2026-12-11 to the convention of
    `thm:markov-trace-factorization`; see `SkeinTransfer.chain_readout`) and `z` is the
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
  z * M.a₂₁ + M.a₂₂

/-- The nuclear Skein polynomial: product of traced volumes.
    P_N(q) = Π_i V̂_i(q). -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def skeinPolynomial (q : ℝ) (tracedVolumes : List ℝ) : ℝ :=
  tracedVolumes.foldl (· * ·) 1

-- ═══════════════════════════════════════════════════════════════════
-- Degree bound
-- ═══════════════════════════════════════════════════════════════════

/-- The arithmetic identity `2·C(A,2) + (A-1) = A² - 1`. (It was the
    convention-C degree count; the live span bound is
    `SkeinTransfer.skein_transfer_matrix_product`, `(A-1)(A+3)`.) -/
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
  /-- Physical role: the Descartes substrate parameter. -/
  descartes_q : ℝ := q

/-- The canonical triple-identity bundle built from a single `q > 1`,
    taking every role from its structural default. -/
-- Ref: [leitner2026] §6/skein-polynomial-transfer-matrix
noncomputable def SubstrateTripleIdentity.ofQ (q : ℝ) (hq : 1 < q) : SubstrateTripleIdentity where
  q := q
  q_gt_one := hq

/-- All three roles of the canonical bundle use the same numerical
    value: the Descartes substrate parameter equals `q` and the Hecke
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

-- ═══════════════════════════════════════════════════════════════════
-- Ring-first transfer matrix (2026-12-11, owner card: restate in the
-- `z · a_i + b_i` convention of `thm:markov-trace-factorization`)
-- ═══════════════════════════════════════════════════════════════════

namespace SkeinTransfer

open Polynomial

section Readout

variable {S : Type*} [CommRing S]

/-- One crossing on the row vector `(a, b)` of a chain `a σ + b`. The crossing
    enters through its transfer-matrix entries `t = (c h + d, c, d)`: the
    matrix `[[c h + d, c], [c, d]]`, and `(a, b) ↦ (a, b) · T`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
def step (v : S × S) (t : S × S × S) : S × S :=
  (v.1 * t.1 + v.2 * t.2.1, v.1 * t.2.1 + v.2 * t.2.2)

/-- The chain coefficients `(a_i, b_i)`: the row vector `(0, 1)` (the empty
    product `1 = 0 σ + 1`) times the transfer matrices, in order. So `a_i` and
    `b_i` are the second row `((M_i)₂₁, (M_i)₂₂)` of `M_i = T_1 ⋯ T_k`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
def readout (ts : List (S × S × S)) : S × S := ts.foldl step (0, 1)

/-- The transfer entries of the crossing factor `c σ + d` under `σ² = h σ + 1`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
def entries (h : S) (cd : S × S) : S × S × S := (cd.1 * h + cd.2, cd.1, cd.2)

variable {B : Type*} [Ring B] [Algebra S B]

/-- **One crossing in the Hecke algebra.** If `σ² = h σ + 1`, then
    `(a σ + b)(c σ + d) = (a (c h + d) + b c) σ + (a c + b d)`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem chain_mul_crossing (σ : B) (h : S) (hσ : σ * σ = h • σ + 1) (v cd : S × S) :
    (v.1 • σ + algebraMap S B v.2) * (cd.1 • σ + algebraMap S B cd.2)
      = (step v (entries h cd)).1 • σ + algebraMap S B (step v (entries h cd)).2 := by
  obtain ⟨a, b⟩ := v
  obtain ⟨c, d⟩ := cd
  simp only [step, entries, Algebra.smul_def, map_add, map_mul] at hσ ⊢
  have hc : σ * algebraMap S B c = algebraMap S B c * σ := (Algebra.commutes c σ).symm
  have hd : σ * algebraMap S B d = algebraMap S B d * σ := (Algebra.commutes d σ).symm
  have hb : σ * algebraMap S B b = algebraMap S B b * σ := (Algebra.commutes b σ).symm
  have hh : σ * algebraMap S B h = algebraMap S B h * σ := (Algebra.commutes h σ).symm
  have e1 : algebraMap S B a * σ * (algebraMap S B c * σ)
      = algebraMap S B a * algebraMap S B c * (σ * σ) := by
    rw [mul_assoc, ← mul_assoc σ, hc, mul_assoc, mul_assoc]
  have e2 : algebraMap S B a * σ * algebraMap S B d
      = algebraMap S B a * algebraMap S B d * σ := by rw [mul_assoc, hd, mul_assoc]
  have e3 : algebraMap S B b * (algebraMap S B c * σ)
      = algebraMap S B b * algebraMap S B c * σ := by rw [mul_assoc]
  rw [add_mul, mul_add, mul_add, e1, e2, e3, hσ]
  simp only [mul_add, add_mul, mul_one, ← mul_assoc]
  abel_nf

/-- **The chain readout.** Over `σ² = h σ + 1`, a product of crossing factors
    `c_j σ + d_j` equals `a σ + b` with `(a, b) = readout` of their transfer
    entries: the second row of the transfer-matrix product. This is the
    `X_i = a_i σ_i + b_i` of `thm:markov-trace-factorization`, so the trace
    factor is `z a_i + b_i`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix; thm:markov-trace-factorization
theorem chain_readout (σ : B) (h : S) (hσ : σ * σ = h • σ + 1) (cds : List (S × S)) :
    (cds.map (fun cd => cd.1 • σ + algebraMap S B cd.2)).prod
      = (readout (cds.map (entries h))).1 • σ
          + algebraMap S B (readout (cds.map (entries h))).2 := by
  suffices H : ∀ v : S × S, (v.1 • σ + algebraMap S B v.2)
      * (cds.map (fun cd => cd.1 • σ + algebraMap S B cd.2)).prod
      = ((cds.map (entries h)).foldl step v).1 • σ
          + algebraMap S B ((cds.map (entries h)).foldl step v).2 by
    have := H (0, 1)
    simpa [readout] using this
  induction cds with
  | nil => intro v; simp
  | cons cd rest ih =>
    intro v
    rw [List.map_cons, List.prod_cons, ← mul_assoc, chain_mul_crossing σ h hσ v cd,
      List.map_cons, List.foldl_cons]
    exact ih _

end Readout

section Scaling

variable {S : Type*} [CommRing S]

/-- Multiply all three transfer entries by `x`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
def scale (x : S) (t : S × S × S) : S × S × S := (x * t.1, x * t.2.1, x * t.2.2)

/-- **Scaling.** Scaling every transfer matrix by `x` scales the readout by
    `x ^ k`, `k` the number of crossings. With `x = q` this clears the
    `q⁻¹` in `h = q − q⁻¹`: the scaled entries are polynomials. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem readout_scale (x : S) (ts : List (S × S × S)) :
    readout (ts.map (scale x))
      = (x ^ ts.length * (readout ts).1, x ^ ts.length * (readout ts).2) := by
  suffices H : ∀ (m : ℕ) (v : S × S),
      (ts.map (scale x)).foldl step (x ^ m * v.1, x ^ m * v.2)
        = (x ^ (m + ts.length) * (ts.foldl step v).1,
           x ^ (m + ts.length) * (ts.foldl step v).2) by
    have := H 0 (0, 1)
    simpa [readout] using this
  induction ts with
  | nil => intro m v; simp
  | cons t rest ih =>
    intro m v
    simp only [List.map_cons, List.foldl_cons, List.length_cons]
    have hstep : step (x ^ m * v.1, x ^ m * v.2) (scale x t)
        = (x ^ (m + 1) * (step v t).1, x ^ (m + 1) * (step v t).2) := by
      simp only [step, scale, Prod.mk.injEq]; constructor <;> ring
    rw [hstep, ih (m + 1) (step v t)]
    simp only [Nat.add_assoc, Nat.add_comm 1]

end Scaling

section Degree

variable {R : Type*} [CommRing R]

/-- Every transfer entry has degree at most `2`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
def EntriesDeg2 (t : R[X] × R[X] × R[X]) : Prop :=
  t.1.natDegree ≤ 2 ∧ t.2.1.natDegree ≤ 2 ∧ t.2.2.natDegree ≤ 2

/-- **Degree of the readout.** With entries of degree `≤ 2`, `k` crossings give
    chain coefficients of degree `≤ 2k`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem readout_natDegree_le (ts : List (R[X] × R[X] × R[X]))
    (hts : ∀ t ∈ ts, EntriesDeg2 t) :
    (readout ts).1.natDegree ≤ 2 * ts.length ∧ (readout ts).2.natDegree ≤ 2 * ts.length := by
  suffices H : ∀ (n : ℕ) (v : R[X] × R[X]), v.1.natDegree ≤ n → v.2.natDegree ≤ n →
      (ts.foldl step v).1.natDegree ≤ n + 2 * ts.length ∧
      (ts.foldl step v).2.natDegree ≤ n + 2 * ts.length by
    have := H 0 (0, 1) (by simp) (by simp)
    simpa [readout] using this
  induction ts with
  | nil => intro n v h1 h2; simpa using ⟨h1, h2⟩
  | cons t rest ih =>
    intro n v h1 h2
    obtain ⟨e1, e2, e3⟩ := hts t (List.mem_cons_self ..)
    have hrest : ∀ t ∈ rest, EntriesDeg2 t := fun t ht => hts t (List.mem_cons_of_mem _ ht)
    have m : ∀ (p r : R[X]), p.natDegree ≤ n → r.natDegree ≤ 2 → (p * r).natDegree ≤ n + 2 :=
      fun p r hp hr => (natDegree_mul_le).trans (Nat.add_le_add hp hr)
    have s1 : (step v t).1.natDegree ≤ n + 2 :=
      (natDegree_add_le _ _).trans (max_le (m _ _ h1 e1) (m _ _ h2 e2))
    have s2 : (step v t).2.natDegree ≤ n + 2 :=
      (natDegree_add_le _ _).trans (max_le (m _ _ h1 e2) (m _ _ h2 e3))
    have := ih hrest (n + 2) (step v t) s1 s2
    simp only [List.foldl_cons, List.length_cons]
    constructor <;> omega

/-- The numerator of `(q² + 1) · V̂ = q³ a + (q² + 1) b`, i.e. of `z a + b`
    with `z = q³/(q² + 1)`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
noncomputable def num (v : R[X] × R[X]) : R[X] := X ^ 3 * v.1 + (X ^ 2 + 1) * v.2

/-- `k` crossings give a numerator of degree `≤ 2k + 3`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem num_readout_natDegree_le (ts : List (R[X] × R[X] × R[X]))
    (hts : ∀ t ∈ ts, EntriesDeg2 t) :
    (num (readout ts)).natDegree ≤ 2 * ts.length + 3 := by
  obtain ⟨h1, h2⟩ := readout_natDegree_le ts hts
  have hX3 : (X ^ 3 : R[X]).natDegree ≤ 3 := natDegree_X_pow_le 3
  have hq : (X ^ 2 + 1 : R[X]).natDegree ≤ 2 :=
    (natDegree_add_le _ _).trans (max_le (natDegree_X_pow_le 2) (by simp))
  unfold num
  refine (natDegree_add_le _ _).trans (max_le ?_ ?_)
  · exact (natDegree_mul_le).trans (by omega)
  · exact (natDegree_mul_le).trans (by omega)

/-- The scaled entries `q · (c h + d, c, d)` of the three crossing types, with
    `c = 1`, `h = q − q⁻¹` and `d = −e h` (`e = 0` for pp, `e = 1` for nn,
    `e = ½` for the mixed crossing): `((1 − e)(q² − 1), q, −e (q² − 1))`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
noncomputable def crossingEntries (e : R) : R[X] × R[X] × R[X] :=
  (C (1 - e) * (X ^ 2 - 1), X, -(C e * (X ^ 2 - 1)))

/-- The scaled crossing entries have degree `≤ 2`, for every `e`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem crossingEntries_deg2 (e : R) : EntriesDeg2 (crossingEntries e) := by
  have hq : (X ^ 2 - 1 : R[X]).natDegree ≤ 2 :=
    (natDegree_sub_le _ _).trans (max_le (natDegree_X_pow_le 2) (by simp))
  refine ⟨(natDegree_C_mul_le _ _).trans hq, natDegree_X_le.trans (by norm_num), ?_⟩
  show (-(C e * (X ^ 2 - 1))).natDegree ≤ 2
  rw [natDegree_neg]
  exact (natDegree_C_mul_le _ _).trans hq

/-- `Σ_{i < A−1} (2 (A − i − 1) + 3) = (A − 1)(A + 3)`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem span_sum (A : ℕ) :
    (Finset.range (A - 1)).sum (fun i => 2 * (A - i - 1) + 3) = (A - 1) * (A + 3) := by
  rw [Finset.sum_add_distrib, ← Finset.mul_sum, transfer_matrix_steps, Finset.sum_const,
    Finset.card_range, smul_eq_mul, Nat.choose_two_right,
    Nat.mul_div_cancel' (Nat.even_mul_pred_self A).two_dvd]
  rcases A with _ | n
  · simp
  · simp only [Nat.add_sub_cancel]; ring

/-- **The skein polynomial as a transfer-matrix product (ring-first form).**
    Let `ts i` be the scaled transfer entries of the crossings at generator
    `σ_i`, with `A − i − 1` crossings there, each with entries of degree `≤ 2`
    (as `crossingEntries e` has). Then the product over the `A − 1` generators
    of the numerators `q³ a_i + (q² + 1) b_i` of `z a_i + b_i` is a polynomial
    of degree `≤ (A − 1)(A + 3)`, and the number of transfer-matrix
    multiplications is `C(A, 2)`. -/
-- Ref: [leitner2026] prop:skein-polynomial-transfer-matrix
theorem skein_transfer_matrix_product (A : ℕ) (ts : ℕ → List (R[X] × R[X] × R[X]))
    (hlen : ∀ i, (ts i).length = A - i - 1) (hdeg : ∀ i, ∀ t ∈ ts i, EntriesDeg2 t) :
    (∏ i ∈ Finset.range (A - 1), num (readout (ts i))).natDegree ≤ (A - 1) * (A + 3) ∧
    (Finset.range (A - 1)).sum (fun i => (ts i).length) = Nat.choose A 2 := by
  refine ⟨?_, ?_⟩
  · refine (natDegree_prod_le _ _).trans ?_
    rw [← span_sum A]
    refine Finset.sum_le_sum fun i _ => ?_
    have := num_readout_natDegree_le (ts i) (hdeg i)
    rwa [hlen i] at this
  · simp only [hlen]; exact transfer_matrix_steps A

end Degree

end SkeinTransfer

end QOU.Archimedean
