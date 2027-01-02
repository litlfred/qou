import QOU.BraidsAndKnots.DoubleAffinePentagon
import Mathlib.Algebra.Algebra.Opposite

/-!
# The symmetriser of a Hecke algebra as an idempotent

Let `T_0, …, T_{r-1}` satisfy the Hecke relations with `T_i² = (v - v⁻¹) T_i + 1`. `exists_symmetriser`
gives an idempotent `S`, a polynomial in the `T_i`, with `T_i S = S T_i = v S`, if all
`1 + v² + ⋯ + v^{2j}` with `j ≤ r` are invertible.

`sym` is the product over cosets used in `QOU.MassTheory.MTower.CableSymmetriser`, here for a finite
family and without a trace: `S_{k+1} = S'_k ∑_j vʲ T_b ⋯ T_{b+j-1}`. It absorbs every `T_i` on the
right. The same element of the opposite algebra absorbs on the left. The product of the two is a
multiple of each, by the same invertible number, so the two are equal.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HeckeSymmetriserIdempotent

open Finset DoubleAffineHecke DoubleAffinePentagon MulOpposite

variable {k : Type*} [CommRing k] {H : Type*} [Ring H] [Algebra k H]

/-- The relations of the Hecke algebra on `r` generators. -/
structure Hecke (r : ℕ) (h : k) (T : ℕ → H) : Prop where
  sq : ∀ i < r, T i * T i = h • T i + 1
  braid : ∀ i, i + 1 < r → T i * T (i + 1) * T i = T (i + 1) * T i * T (i + 1)
  far : ∀ i j, i + 1 < j → j < r → Commute (T i) (T j)

variable {r : ℕ} {v vi : k} {T : ℕ → H}

lemma Hecke.op {h : k} (D : Hecke r h T) : Hecke r h fun i => op (T i) where
  sq i hi := by rw [← op_mul, D.sq i hi, op_add, op_smul, op_one]
  braid i hi := by simp only [← op_mul, ← mul_assoc]; rw [D.braid i hi]
  far i j h1 h2 := (D.far i j h1 h2).op

/-- `T_b T_{b+1} ⋯ T_{b+j-1}`. -/
def run (T : ℕ → H) (b j : ℕ) : H := asc (fun i => T (b + i)) j

lemma run_succ (b j : ℕ) : run T b (j + 1) = run T b j * T (b + j) := rfl

/-- The sum over cosets. -/
def coset (v : k) (T : ℕ → H) (b m : ℕ) : H := ∑ j ∈ range (m + 1), v ^ j • run T b j

/-- The symmetriser on the generators `b, …, b + m - 1`, not normalised. -/
def sym (v : k) (T : ℕ → H) : ℕ → ℕ → H
  | _, 0 => 1
  | b, m + 1 => sym v T (b + 1) m * coset v T b (m + 1)

lemma map_sym {H' : Type*} [Ring H'] [Algebra k H'] (φ : H →ₐ[k] H') (v : k) (T : ℕ → H) :
    ∀ m b, φ (sym v T b m) = sym v (fun i => φ (T i)) b m
  | 0, b => map_one φ
  | m + 1, b => by
    have e : ∀ j, φ (run T b j) = run (fun i => φ (T i)) b j := fun j => by
      induction j with
      | zero => exact map_one φ
      | succ j ih => rw [run_succ, run_succ, map_mul, ih]
    rw [sym, sym, map_mul, map_sym φ v T m, coset, coset, map_sum]
    simp only [map_smul, e]

/-- The number `∏_{j=1}^{m} (1 + v² + ⋯ + v^{2j})`. -/
def factor (v : k) (m : ℕ) : k := ∏ j ∈ range m, ∑ i ∈ range (j + 2), (v * v) ^ i

section

variable {h : k} (D : Hecke r h T)
include D

lemma run_far {b j i : ℕ} (h1 : b + j < i) (h2 : i < r) : Commute (run T b j) (T i) :=
  asc_comm fun l hl => D.far (b + l) i (by omega) h2

lemma run_shift {b j i : ℕ} (h1 : b ≤ i) (h2 : i + 1 < b + j) (h3 : b + j ≤ r) :
    run T b j * T i = T (i + 1) * run T b j := by
  induction j with
  | zero => omega
  | succ j ih =>
    rw [run_succ]
    rcases Nat.lt_or_ge (i + 1) (b + j) with h4 | h4
    · rw [mul_assoc, ← (D.far i (b + j) h4 (by omega)).eq, ← mul_assoc, ih h4 (by omega), mul_assoc]
    · obtain ⟨l, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
      obtain rfl : i = b + l := by omega
      have c := run_far D (b := b) (j := l) (i := b + l + 1) (by omega) (by omega)
      have e := D.braid (b + l) (by omega)
      change run T b l * T (b + l) * T (b + l + 1) * T (b + l) =
        T (b + l + 1) * (run T b l * T (b + l) * T (b + l + 1))
      calc _ = run T b l * (T (b + l) * T (b + l + 1) * T (b + l)) := by simp only [mul_assoc]
        _ = run T b l * T (b + l + 1) * (T (b + l) * T (b + l + 1)) := by
          rw [e]; simp only [mul_assoc]
        _ = _ := by rw [c.eq]; simp only [mul_assoc]

/-- **The symmetriser absorbs the generators on the right.** -/
theorem sym_mul (hv : v * h + 1 = v * v) : ∀ m b i, b ≤ i → i < b + m → b + m ≤ r →
    sym v T b m * T i = v • sym v T b m
  | 0, b, i, h1, h2, _ => by omega
  | m + 1, b, i, h1, h2, h3 => by
    obtain ⟨p, rfl⟩ : ∃ p, i = b + p := ⟨i - b, by omega⟩
    have ih := sym_mul hv m (b + 1)
    set S := sym v T (b + 1) m with hS
    change S * coset v T b (m + 1) * T (b + p) = v • (S * coset v T b (m + 1))
    have term : ∀ j ∈ range (m + 2), j ≠ p → j ≠ p + 1 →
        S * (v ^ j • run T b j) * T (b + p) = v • (S * (v ^ j • run T b j)) := by
      intro j hj n1 n2
      have hj' := mem_range.1 hj
      rw [mul_smul_comm, smul_mul_assoc, mul_assoc]
      rcases Nat.lt_or_ge j p with h4 | h4
      · rw [(run_far D (b := b) (j := j) (i := b + p) (by omega) (by omega)).eq, ← mul_assoc,
          ih (b + p) (by omega) (by omega) (by omega), smul_mul_assoc]
        exact smul_comm _ _ _
      · rw [run_shift D (by omega) (by omega) (by omega), ← mul_assoc,
          ih (b + p + 1) (by omega) (by omega) (by omega), smul_mul_assoc]
        exact smul_comm _ _ _
    have hp1 : p ∈ range (m + 2) := mem_range.2 (by omega)
    have hp2 : p + 1 ∈ (range (m + 2)).erase p := mem_erase.2 ⟨by omega, mem_range.2 (by omega)⟩
    have e : run T b (p + 1) * T (b + p) = h • run T b (p + 1) + run T b p := by
      rw [run_succ, mul_assoc, D.sq _ (by omega), mul_add, mul_one, mul_smul_comm]
    have hc : v ^ p + v ^ (p + 1) * h = v * v ^ (p + 1) := by
      linear_combination v ^ p * hv
    have key : S * (v ^ p • run T b p) * T (b + p) + S * (v ^ (p + 1) • run T b (p + 1)) * T (b + p) =
        v • (S * (v ^ p • run T b p)) + v • (S * (v ^ (p + 1) • run T b (p + 1))) := by
      have e1 : S * (v ^ p • run T b p) * T (b + p) = v ^ p • (S * run T b (p + 1)) := by
        rw [mul_smul_comm, smul_mul_assoc, run_succ, mul_assoc]
      have e2 : S * (v ^ (p + 1) • run T b (p + 1)) * T (b + p) =
          (v ^ (p + 1) * h) • (S * run T b (p + 1)) + v ^ (p + 1) • (S * run T b p) := by
        rw [mul_smul_comm, smul_mul_assoc, mul_assoc, e, mul_add, mul_smul_comm, smul_add, smul_smul]
      rw [e1, e2, ← add_assoc, ← add_smul, hc, mul_smul_comm, mul_smul_comm, smul_smul, smul_smul,
        ← pow_succ', ← pow_succ', add_comm]
    rw [coset, mul_sum, sum_mul, smul_sum, ← add_sum_erase _ _ hp1, ← add_sum_erase _ _ hp2,
      ← add_sum_erase _ _ hp1, ← add_sum_erase _ _ hp2, ← add_assoc, ← add_assoc, key]
    congr 1
    refine sum_congr rfl fun j hj => ?_
    simp only [mem_erase] at hj
    exact term j hj.2.2 hj.2.1 hj.1

omit D in
/-- What absorbs the generators multiplies the symmetriser of the opposite algebra by `factor`. -/
lemma mul_unop_sym {S : H} (hS : ∀ i < r, S * T i = v • S) : ∀ m b, b + m ≤ r →
    S * unop (sym v (fun i => op (T i)) b m) = factor v m • S
  | 0, b, _ => by simp [sym, factor]
  | m + 1, b, hb => by
    have e : ∀ j ≤ m + 1, S * unop (run (fun i => op (T i)) b j) = v ^ j • S := by
      intro j hj
      induction j with
      | zero => simp [run, asc]
      | succ j ih =>
        rw [run_succ, unop_mul, unop_op, ← mul_assoc, hS _ (by omega), smul_mul_assoc, ih (by omega),
          smul_smul, pow_succ']
    have e2 : S * unop (coset v (fun i => op (T i)) b (m + 1)) =
        (∑ i ∈ range (m + 2), (v * v) ^ i) • S := by
      rw [coset, unop_sum, mul_sum, sum_smul]
      refine sum_congr rfl fun j hj => ?_
      rw [unop_smul, mul_smul_comm, e j (by have := mem_range.1 hj; omega), smul_smul, mul_pow]
    rw [sym, unop_mul, ← mul_assoc, e2, smul_mul_assoc, mul_unop_sym hS m (b + 1) (by omega),
      smul_smul, factor, factor, prod_range_succ, mul_comm]

omit D in
lemma commute_sym {z : H} (hz : ∀ i < r, Commute (T i) z) : ∀ m b, b + m ≤ r →
    Commute (sym v T b m) z
  | 0, b, _ => Commute.one_left z
  | m + 1, b, hb => (commute_sym hz m (b + 1) (by omega)).mul_left <|
      Commute.sum_left _ _ _ fun j hj => Commute.smul_left
        (asc_comm fun l hl => hz _ (by have := mem_range.1 hj; omega)) _

/-- **The idempotent symmetriser.** `μ` is an inverse of `∏_{j=1}^{r} (1 + v² + ⋯ + v^{2j})`. -/
theorem symmetriser (hv : v * h + 1 = v * v) {μ : k} (hμ : μ * factor v r = 1) :
    Symmetriser r v T (μ • sym v T 0 r) ∧ Central r T (μ • sym v T 0 r) := by
  set R := sym v T 0 r with hR
  set L := unop (sym v (fun i => op (T i)) 0 r) with hL
  have hr : ∀ i < r, R * T i = v • R := fun i hi => sym_mul D hv r 0 i (by omega) (by omega) (by omega)
  have hl : ∀ i < r, T i * L = v • L := fun i hi => by
    have := congrArg unop (sym_mul D.op hv r 0 i (by omega) (by omega) (by omega))
    simpa only [unop_mul, unop_op, unop_smul] using this
  have e1 : R * L = factor v r • R := mul_unop_sym hr r 0 (by omega)
  have e2 : R * L = factor v r • L := by
    have := mul_unop_sym (T := fun i => op (T i)) (S := op L) (v := v) (r := r)
      (fun i hi => by rw [← op_mul, hl i hi, op_smul]) r 0 (by omega)
    have h3 := congrArg unop this
    rw [unop_mul, unop_op, unop_smul, unop_op] at h3
    have h5 : unop (unop (sym v (fun i => op (op (T i))) 0 r)) = R :=
      congrArg (fun z => unop (unop z))
        (map_sym (AlgEquiv.opOp k H).toAlgHom v T r 0).symm
    rwa [h5] at h3
  have e3 : R = L := by
    have h4 := congrArg (μ • ·) (e1.symm.trans e2)
    simpa only [smul_smul, hμ, one_smul] using h4
  refine ⟨⟨?_, fun i hi => ?_, fun i hi => ?_⟩, fun z hz => ?_⟩
  · change μ • R * μ • R = μ • R
    rw [smul_mul_assoc, mul_smul_comm]
    nth_rw 2 [e3]
    rw [e1, smul_smul μ (factor v r), hμ, one_smul]
  · rw [mul_smul_comm, e3, hl i hi, smul_comm]
  · rw [smul_mul_assoc, hr i hi, smul_comm]
  · exact (commute_sym hz r 0 (by omega)).smul_left _

end

/-- The Hecke relations are part of the relations of the double affine Hecke algebra. -/
lemma Hecke.of_data {h q : k} {U x : ℕ → H} {w : H} (D : Data r h q T U x w) : Hecke r h T where
  sq i hi := by
    have : T i * T i = T i * (U i + algebraMap k H h) := by rw [← D.quad i hi]
    rw [this, mul_add, D.TU i hi, ← Algebra.commutes, ← Algebra.smul_def, add_comm]
  braid := D.braid
  far := D.far

end QOU.BraidsAndKnots.HeckeSymmetriserIdempotent
