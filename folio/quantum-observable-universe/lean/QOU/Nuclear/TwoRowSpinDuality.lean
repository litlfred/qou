/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Ring.Units
import Mathlib.Tactic.LinearCombination
import QOU.Nuclear.BlockSimilarityInvariants

/-!
# Two-row Hecke blocks and `U_q(sl₂)` spin blocks: duality and spectral relations

Mathlib only, any commutative ring `R`, `q : Rˣ` (no `ℝ`, no empirical input). Bean `qou-brng`.

Jimbo's quantum Schur–Weyl duality (Jimbo 1986) says that on `V^{⊗n}`, `V = R²`, the Hecke
algebra `H_n(q)` and `U_q(sl₂)` are each other's commutants, and
`V^{⊗n} ≅ ⊕_{k ≤ n/2} L(n−2k) ⊗ S^{(n−k,k)}`. The two-row Hecke block `λ = (a, b)` is paired with
the spin-`(a−b)/2` block, and multiplicities swap: `S^λ` occurs `dim L(a−b) = a−b+1` times and
`L(a−b)` occurs `dim S^λ = f^λ` times.

This file proves the pieces of that picture that are finite algebra, and names the rest:

1. **The `U_q(sl₂)` side, concretely.** `qnum` is the quantum integer `[k]` as a Laurent
   polynomial (no division). On `ℕ → R` the operators `Kop m`, `Eop`, `Fop m` act on weight
   vectors `vᵢ` by `K vᵢ = q^{m−2i} vᵢ`, `F vᵢ = [m−i] vᵢ₊₁`, `E vᵢ₊₁ = [i+1] vᵢ`. Vectors
   supported on `0..m` form the spin-`m/2` module `L(m)`: it is stable (`supported_Fop`,
   `supported_Eop`) and the `U_q(sl₂)` relations hold (`K_E`, `K_F`, `commutator`).
2. **The Casimir is a scalar on `L(m)`** (`casimir_eq_smul`): the cleared Casimir
   `(q−q⁻¹)² FE + qK + q⁻¹K⁻¹` acts by `q^{m+1} + q^{−(m+1)}`.
3. **Spectral relation across the duality** (`jm_spectral`, `jmBar_spectral`): the Jucys–Murphy
   content sum `Σ_{cells} q^{2c}` of the two-row diagram `(a, b)` satisfies
   `(q² − 1)·JM(a,b) + 1 + q⁻² = q^{a+b−1} · cas(a − b)`,
   with `cas(m) = q^{m+1} + q^{−(m+1)}` the Casimir eigenvalue on the dual spin block.
4. **Separation** (`cas_sub`, `jm_injective`): for `q` of infinite order in a domain, the content
   sum separates the two-row shapes of a fixed `n`, so (by
   `BlockSimilarityInvariants.interpolation_idempotent`) each block idempotent is a polynomial in
   the one JM central element, or equivalently in the Casimir.
5. **The duality itself is a named hypothesis** (`TwoRowJimboData`): a complete orthogonal family
   of isotypic idempotents on which the JM sum and the Casimir act by the block scalars. From it,
   `jm_casimir_operator` derives the operator identity `(q²−1)J + (1+q⁻²) = q^{n−1} C` and
   `block_eq_poly_casimir` writes every block as a polynomial in `C`.

The multiplicity swap at the level of `K`-characters, `[2]ⁿ = Σ_k f^{(n−k,k)} [n−2k+1]`, is already
proved as `QOU.Nuclear.QDimNormalisation.qdim_normalisation_general`; `trace_K_eq_qnum` below
identifies `[m+1]` as the `K`-character of `L(m)`.

Audit and literature: `docs/audits/2026-12-04-block-invariants-and-spin-duality.md`.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TwoRowSpinDuality

open Finset

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ### Laurent monomials and quantum integers -/

/-- The Laurent monomial `q^k`, `k ∈ ℤ`. -/
def qp (k : ℤ) : R := ((q ^ k : Rˣ) : R)

@[simp] theorem qp_zero : qp q 0 = (1 : R) := by simp [qp]

theorem qp_add (a b : ℤ) : qp q (a + b) = (qp q a : R) * qp q b := by
  simp [qp, zpow_add, Units.val_mul]

theorem qp_congr {a b : ℤ} (h : a = b) : qp q a = (qp q b : R) := by rw [h]

/-- Rewrite `q^c` as `q^a · q^b` when `c = a + b`. -/
theorem qp_split (a b c : ℤ) (h : c = a + b) : qp q c = (qp q a : R) * qp q b := by
  rw [h, qp_add]

theorem qp_neg_mul (a : ℤ) : qp q (-a) * qp q a = (1 : R) := by
  rw [← qp_add, neg_add_cancel, qp_zero]

/-- The quantum integer `[k] = q^{k−1} + q^{k−3} + ⋯ + q^{1−k}`, a Laurent polynomial. -/
def qnum (k : ℕ) : R := ∑ t ∈ range k, qp q ((k : ℤ) - 1 - 2 * t)

@[simp] theorem qnum_zero : qnum q 0 = (0 : R) := by simp [qnum]

theorem qnum_succ (k : ℕ) : qnum q (k + 1) = qp q k + qp q (-1) * (qnum q k : R) := by
  rw [qnum, sum_range_succ', qnum, mul_sum, add_comm]
  congr 1
  · simp
  · refine sum_congr rfl (fun t _ => ?_)
    rw [← qp_add]
    congr 1
    push_cast
    ring

/-- `(q − q⁻¹)[k] = q^k − q^{−k}`. -/
theorem qnum_clear (k : ℕ) :
    (qp q 1 - qp q (-1)) * qnum q k = qp q k - (qp q (-(k : ℤ)) : R) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [qnum_succ]
    have h1 : qp q ((k + 1 : ℕ) : ℤ) = qp q 1 * (qp q k : R) := qp_split q _ _ _ (by push_cast; ring)
    have h4 : qp q (-(((k + 1 : ℕ)) : ℤ)) = qp q (-1) * (qp q (-(k : ℤ)) : R) :=
      qp_split q _ _ _ (by push_cast; ring)
    rw [h1, h4]
    linear_combination (qp q (-1)) * ih

/-! ### The spin-`m/2` module of `U_q(sl₂)` -/

/-- `K vᵢ = q^{m−2i} vᵢ`. -/
def Kop (m : ℕ) (v : ℕ → R) : ℕ → R := fun i => qp q ((m : ℤ) - 2 * i) * v i

/-- `K⁻¹ vᵢ = q^{−(m−2i)} vᵢ`. -/
def Kinv (m : ℕ) (v : ℕ → R) : ℕ → R := fun i => qp q (-((m : ℤ) - 2 * i)) * v i

/-- `F vᵢ = [m−i] vᵢ₊₁`. -/
def Fop (m : ℕ) (v : ℕ → R) : ℕ → R
  | 0 => 0
  | j + 1 => qnum q (m - j) * v j

/-- `E vᵢ₊₁ = [i+1] vᵢ`. -/
def Eop (v : ℕ → R) : ℕ → R := fun i => qnum q (i + 1) * v (i + 1)

/-- A vector of the spin-`m/2` module: supported on the weights `0, …, m`. -/
def Supported (m : ℕ) (v : ℕ → R) : Prop := ∀ i, m < i → v i = 0

theorem supported_Kop {m : ℕ} {v : ℕ → R} (hv : Supported m v) : Supported m (Kop q m v) :=
  fun i hi => by simp [Kop, hv i hi]

theorem supported_Eop {m : ℕ} {v : ℕ → R} (hv : Supported m v) : Supported m (Eop q v) :=
  fun i hi => by simp [Eop, hv (i + 1) (by omega)]

theorem supported_Fop {m : ℕ} {v : ℕ → R} (hv : Supported m v) : Supported m (Fop q m v) := by
  intro i hi
  cases i with
  | zero => rfl
  | succ j =>
    rcases Nat.lt_or_ge m j with h | h
    · simp [Fop, hv j h]
    · have : m - j = 0 := by omega
      simp [Fop, this]

/-- `K E = q² E K`. -/
theorem K_E (m : ℕ) (v : ℕ → R) : Kop q m (Eop q v) = fun i => qp q 2 * Eop q (Kop q m v) i := by
  funext i
  simp only [Kop, Eop]
  rw [qp_split q 2 ((m : ℤ) - 2 * ((i + 1 : ℕ) : ℤ)) ((m : ℤ) - 2 * i) (by push_cast; ring)]
  ring

/-- `K F = q⁻² F K`. -/
theorem K_F (m : ℕ) (v : ℕ → R) :
    Kop q m (Fop q m v) = fun i => qp q (-2) * Fop q m (Kop q m v) i := by
  funext i
  cases i with
  | zero => simp [Kop, Fop]
  | succ j =>
    simp only [Kop, Fop]
    rw [qp_split q (-2) ((m : ℤ) - 2 * j) ((m : ℤ) - 2 * ((j + 1 : ℕ) : ℤ)) (by push_cast; ring)]
    ring

theorem K_Kinv (m : ℕ) (v : ℕ → R) : Kop q m (Kinv q m v) = v := by
  funext i
  simp only [Kop, Kinv]
  rw [← mul_assoc, mul_comm (qp q _), qp_neg_mul, one_mul]

theorem EF_apply (m : ℕ) (v : ℕ → R) (i : ℕ) :
    Eop q (Fop q m v) i = qnum q (i + 1) * qnum q (m - i) * v i := by
  simp [Eop, Fop, mul_assoc]

theorem FE_apply (m : ℕ) (v : ℕ → R) (i : ℕ) :
    Fop q m (Eop q v) i = qnum q (m + 1 - i) * qnum q i * v i := by
  cases i with
  | zero => simp [Fop]
  | succ j =>
    simp only [Fop, Eop]
    rw [show m + 1 - (j + 1) = m - j by omega]
    ring

/-- **The `U_q(sl₂)` commutator relation** on the spin module:
`(q − q⁻¹)(EF − FE) = K − K⁻¹`. -/
theorem commutator {m : ℕ} {v : ℕ → R} (hv : Supported m v) (i : ℕ) :
    (qp q 1 - qp q (-1)) * (Eop q (Fop q m v) i - Fop q m (Eop q v) i)
      = Kop q m v i - Kinv q m v i := by
  rw [EF_apply, FE_apply]
  simp only [Kop, Kinv]
  rcases Nat.lt_or_ge m i with h | h
  · simp [hv i h]
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [show i + d + 1 - i = d + 1 by omega, show i + d - i = d by omega, qnum_succ, qnum_succ]
    have ci := qnum_clear q i
    have cd := qnum_clear q d
    have e1 : qp q (((i + d : ℕ) : ℤ) - 2 * i) = qp q (d : ℤ) * (qp q (-(i : ℤ)) : R) :=
      qp_split q _ _ _ (by push_cast; ring)
    have e2 : qp q (-(((i + d : ℕ) : ℤ) - 2 * i)) = qp q (i : ℤ) * (qp q (-(d : ℤ)) : R) :=
      qp_split q _ _ _ (by push_cast; ring)
    rw [e1, e2]
    linear_combination (v i * qp q (i : ℤ)) * cd - (v i * qp q (d : ℤ)) * ci

/-- **The Casimir is a scalar on the spin-`m/2` module.** The cleared Casimir
`(q − q⁻¹)² F E + q K + q⁻¹ K⁻¹` acts by `cas m = q^{m+1} + q^{−(m+1)}`. -/
def cas (m : ℕ) : R := qp q ((m : ℤ) + 1) + qp q (-((m : ℤ) + 1))

/-- The cleared Casimir operator. -/
def casimir (m : ℕ) (v : ℕ → R) : ℕ → R := fun i =>
  (qp q 1 - qp q (-1)) ^ 2 * Fop q m (Eop q v) i + qp q 1 * Kop q m v i
    + qp q (-1) * Kinv q m v i

theorem casimir_eq_smul {m : ℕ} {v : ℕ → R} (hv : Supported m v) :
    casimir q m v = cas q m • v := by
  funext i
  simp only [casimir, FE_apply, Kop, Kinv, cas, Pi.smul_apply, smul_eq_mul]
  rcases Nat.lt_or_ge m i with h | h
  · simp [hv i h]
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [show i + d + 1 - i = d + 1 by omega]
    have ci := qnum_clear q i
    have cd := qnum_clear q (d + 1)
    have e1 : qp q (((i + d : ℕ) : ℤ) + 1) = qp q ((d + 1 : ℕ) : ℤ) * (qp q (i : ℤ) : R) :=
      qp_split q _ _ _ (by push_cast; ring)
    have e2 : qp q (-(((i + d : ℕ) : ℤ) + 1)) = qp q (-((d + 1 : ℕ) : ℤ)) * (qp q (-(i : ℤ)) : R) :=
      qp_split q _ _ _ (by push_cast; ring)
    have e3 : qp q 1 * qp q (((i + d : ℕ) : ℤ) - 2 * i)
        = qp q ((d + 1 : ℕ) : ℤ) * (qp q (-(i : ℤ)) : R) := by
      rw [← qp_add, ← qp_add]; congr 1; push_cast; ring
    have e4 : qp q (-1) * qp q (-(((i + d : ℕ) : ℤ) - 2 * i))
        = qp q (-((d + 1 : ℕ) : ℤ)) * (qp q (i : ℤ) : R) := by
      rw [← qp_add, ← qp_add]; congr 1; push_cast; ring
    rw [e1, e2]
    linear_combination (v i) * ((qp q 1 - qp q (-1)) * qnum q i * cd
      + (qp q ((d + 1 : ℕ) : ℤ) - qp q (-((d + 1 : ℕ) : ℤ))) * ci) + v i * e3 + v i * e4

/-- The `K`-character of the spin-`m/2` module is the quantum integer `[m+1]`:
`Σ_{i=0}^{m} q^{m−2i} = [m+1]`. -/
theorem trace_K_eq_qnum (m : ℕ) :
    ∑ i ∈ range (m + 1), qp q ((m : ℤ) - 2 * i) = (qnum q (m + 1) : R) := by
  rw [qnum]
  refine sum_congr rfl (fun i _ => ?_)
  congr 1
  push_cast
  ring

/-! ### Two-row Jucys–Murphy content sums and the spectral relation -/

/-- Geometric sum: `(q² − 1) Σ_{t<n} q^{2t+c} = q^{2n+c} − q^c`. -/
theorem geom (c : ℤ) (n : ℕ) :
    (qp q 2 - 1) * ∑ t ∈ range n, qp q (2 * t + c) = qp q (2 * n + c) - (qp q c : R) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    have h : qp q 2 * qp q (2 * (n : ℤ) + c) = (qp q (2 * ((n + 1 : ℕ) : ℤ) + c) : R) := by
      rw [← qp_add]; congr 1; push_cast; ring
    linear_combination h

/-- The same with `q ↦ q⁻¹`. -/
theorem geomBar (c : ℤ) (n : ℕ) :
    (qp q (-2) - 1) * ∑ t ∈ range n, qp q (-(2 * t) + c)
      = qp q (-(2 * n) + c) - (qp q c : R) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    have h : qp q (-2) * qp q (-(2 * (n : ℤ)) + c) = (qp q (-(2 * ((n + 1 : ℕ) : ℤ)) + c) : R) := by
      rw [← qp_add]; congr 1; push_cast; ring
    linear_combination h

/-- **The Jucys–Murphy content sum of the two-row diagram `(a, b)`**: `Σ_{cells} q^{2·content}`,
first row contents `0, …, a−1`, second row `−1, …, b−2`. -/
def jm (a b : ℕ) : R := ∑ t ∈ range a, qp q (2 * t + 0) + ∑ t ∈ range b, qp q (2 * t + (-2))

/-- The bar image `Σ_{cells} q^{−2·content}`. -/
def jmBar (a b : ℕ) : R :=
  ∑ t ∈ range a, qp q (-(2 * t) + 0) + ∑ t ∈ range b, qp q (-(2 * t) + 2)

/-- **Spectral relation, Hecke block ↔ spin block.** For a two-row diagram `(a, b)`, `b ≤ a`,
`(q² − 1)·JM(a,b) + 1 + q⁻² = q^{a+b−1} · cas(a − b)`. -/
theorem jm_spectral {a b : ℕ} (hab : b ≤ a) :
    (qp q 2 - 1) * jm q a b + 1 + qp q (-2)
      = qp q ((a : ℤ) + b - 1) * (cas q (a - b) : R) := by
  rw [jm, mul_add, geom, geom, cas, mul_add, ← qp_add, ← qp_add]
  have h1 : ((a : ℤ) + b - 1) + (((a - b : ℕ) : ℤ) + 1) = 2 * a + 0 := by push_cast [hab]; ring
  have h2 : ((a : ℤ) + b - 1) + -(((a - b : ℕ) : ℤ) + 1) = 2 * b + (-2) := by push_cast [hab]; ring
  rw [h1, h2, qp_zero]
  ring

/-- **Spectral relation, bar side:** `(q⁻² − 1)·JM̄(a,b) + 1 + q² = q^{−(a+b−1)} · cas(a − b)`. -/
theorem jmBar_spectral {a b : ℕ} (hab : b ≤ a) :
    (qp q (-2) - 1) * jmBar q a b + 1 + qp q 2
      = qp q (-((a : ℤ) + b - 1)) * (cas q (a - b) : R) := by
  rw [jmBar, mul_add, geomBar, geomBar, cas, mul_add, ← qp_add, ← qp_add]
  have h1 : -((a : ℤ) + b - 1) + (((a - b : ℕ) : ℤ) + 1) = -(2 * b) + 2 := by push_cast [hab]; ring
  have h2 : -((a : ℤ) + b - 1) + -(((a - b : ℕ) : ℤ) + 1) = -(2 * a) + 0 := by
    push_cast [hab]; ring
  rw [h1, h2, qp_zero]
  ring

/-! ### Separation of blocks -/

/-- `cas m − cas m' = (q^{m+1} − q^{m'+1})(1 − q^{−(m+m'+2)})`. -/
theorem cas_sub (m m' : ℕ) :
    cas q m - cas q m'
      = (qp q ((m : ℤ) + 1) - qp q ((m' : ℤ) + 1)) * (1 - (qp q (-((m : ℤ) + m' + 2)) : R)) := by
  simp only [cas]
  have e1 : qp q ((m : ℤ) + 1) * qp q (-((m : ℤ) + m' + 2)) = (qp q (-((m' : ℤ) + 1)) : R) := by
    rw [← qp_add]; congr 1; ring
  have e2 : qp q ((m' : ℤ) + 1) * qp q (-((m : ℤ) + m' + 2)) = (qp q (-((m : ℤ) + 1)) : R) := by
    rw [← qp_add]; congr 1; ring
  linear_combination e1 - e2

/-- `q` has infinite order: `q^k = 1` only for `k = 0`. -/
def InfiniteOrder : Prop := ∀ k : ℤ, qp q k = (1 : R) → k = 0

theorem qp_eq_qp_iff [IsDomain R] (hq : InfiniteOrder q) {a b : ℤ} (h : qp q a = (qp q b : R)) :
    a = b := by
  have : qp q (a - b) = (1 : R) := by
    have hb : qp q (-b) * qp q b = (1 : R) := qp_neg_mul q b
    calc qp q (a - b) = qp q a * qp q (-b) := qp_split q _ _ _ (by ring)
      _ = qp q b * qp q (-b) := by rw [h]
      _ = 1 := by rw [mul_comm]; exact hb
  have := hq _ this
  omega

/-- **The Casimir separates spins** when `q` has infinite order in a domain. -/
theorem cas_injective [IsDomain R] (hq : InfiniteOrder q) {m m' : ℕ}
    (h : cas q m = (cas q m' : R)) : m = m' := by
  have h0 := cas_sub q m m'
  rw [h, sub_self] at h0
  rcases mul_eq_zero.mp h0.symm with h1 | h1
  · have := qp_eq_qp_iff q hq (sub_eq_zero.mp h1)
    omega
  · have := hq _ (sub_eq_zero.mp h1).symm
    omega

/-- **The JM content sum separates the two-row shapes of a fixed `n`** (`q` of infinite order,
`q² ≠ 1` follows). -/
theorem jm_injective [IsDomain R] (hq : InfiniteOrder q) {a b a' b' : ℕ} (hab : b ≤ a)
    (hab' : b' ≤ a') (hn : a + b = a' + b') (h : jm q a b = (jm q a' b' : R)) :
    a = a' ∧ b = b' := by
  have s := jm_spectral q hab
  have s' := jm_spectral q hab'
  have hn' : ((a' : ℤ) + b' - 1) = ((a : ℤ) + b - 1) := by
    have : (a' : ℤ) + b' = a + b := by exact_mod_cast hn.symm
    rw [this]
  rw [h, s', hn'] at s
  have hunit : qp q ((a : ℤ) + b - 1) ≠ (0 : R) := (Units.ne_zero _)
  have hc := mul_left_cancel₀ hunit s
  have := cas_injective q hq hc.symm
  omega

/-! ### The duality as a named hypothesis, and what follows from it -/

open QOU.Nuclear.BlockSimilarityInvariants

/-- **Two-row Jimbo duality data on `V^{⊗n}`** (named hypothesis; Jimbo 1986, Martin 1992).
`A` stands for `End(V^{⊗n})`; `e k` is the isotypic idempotent of the pair
`(S^{(n−k,k)}, L(n−2k))`, `k ≤ n/2`; the Hecke JM central sum `J` acts on block `k` by the content
sum of `(n−k, k)` and the `U_q(sl₂)` cleared Casimir `C` by the Casimir eigenvalue of
`L(n−2k)`. The Casimir field is what `casimir_eq_smul` proves on each `L(n−2k)`; the JM field is
Ram's eigenvalue theorem (`QJucysMurphyEigen`). What is assumed is the decomposition. -/
structure TwoRowJimboData (A : Type*) [Ring A] [Algebra R A] (n : ℕ) where
  /-- isotypic idempotents, indexed by the second row `k`. -/
  e : Fin (n / 2 + 1) → A
  complete : CompleteOrthogonalIdempotents e
  /-- the Jucys–Murphy central element. -/
  J : A
  J_eq : J = spectralElement e (fun k => jm q (n - k) k)
  /-- the cleared `U_q(sl₂)` Casimir. -/
  C : A
  C_eq : C = spectralElement e (fun k => cas q (n - 2 * k))

/-- **Operator form of the spectral relation:** on `V^{⊗n}`,
`(q² − 1) J + (1 + q⁻²) = q^{n−1} C`. -/
theorem jm_casimir_operator {A : Type*} [Ring A] [Algebra R A] {n : ℕ}
    (D : TwoRowJimboData q A n) :
    (qp q 2 - 1) • D.J + (1 + qp q (-2) : R) • (1 : A) = qp q ((n : ℤ) - 1) • D.C := by
  have hone : (1 : A) = ∑ k, D.e k := D.complete.complete.symm
  rw [D.J_eq, D.C_eq, spectralElement, spectralElement, hone]
  simp only [smul_sum, smul_smul, ← sum_add_distrib, ← add_smul]
  refine sum_congr rfl (fun k _ => ?_)
  congr 1
  have hk : (k : ℕ) ≤ n - k := by have := k.2; omega
  have s := jm_spectral q hk
  rw [show n - k - k = n - 2 * k by omega,
    show ((n - k : ℕ) : ℤ) + (k : ℕ) - 1 = (n : ℤ) - 1 by have := k.2; push_cast [show (k : ℕ) ≤ n by omega]; ring] at s
  linear_combination s

/-- **Every isotypic block is a polynomial in the Casimir** once the Casimir eigenvalues of the
blocks differ by units (e.g. over a field with `q` of infinite order, by `cas_injective`). -/
theorem block_eq_poly_casimir {A : Type*} [Ring A] [Algebra R A] {n : ℕ}
    (D : TwoRowJimboData q A n) (k : Fin (n / 2 + 1))
    (hz : IsUnit (∏ j ∈ univ.erase k, (cas q (n - 2 * k) - (cas q (n - 2 * j) : R)))) :
    D.e k = (hz.unit⁻¹ : Rˣ) • Polynomial.aeval D.C
      (∏ j ∈ univ.erase k, (Polynomial.X - Polynomial.C (cas q (n - 2 * j) : R))) := by
  rw [D.C_eq]
  exact interpolation_idempotent D.complete (fun k : Fin (n / 2 + 1) => cas q (n - 2 * k)) k hz

end QOU.Nuclear.TwoRowSpinDuality
