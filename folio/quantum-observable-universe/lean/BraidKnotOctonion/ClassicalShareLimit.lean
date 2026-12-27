/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.CentralIdempotentSignTwist
import BraidKnotOctonion.ClassicalShareBound
import BraidKnotOctonion.ClassicalShareConcentration
import Mathlib.Order.Filter.AtTopBot.Finite

/-!
# The shares of the three channels tend to the classical shares

Content block:
[`prop:classical-share-limit`](../../mass-archimedean-realisation/classical-share-limit.md).

Let `u > 0` be a unit of an Archimedean ordered commutative ring. Give `λ ⊢ n` the weight `d_u(λ)²`,
where `d_u(λ) = [n]! / ∏ [h(□)]`. The shares of the channels `(3)`, `(2, 1)` and `(1, 1, 1)` tend to
`1/4`, `1/2` and `1/4`.

**Why.** The shares are functions of `θ / D`, where `D` is the weighted dimension and `θ` is the
weighted trace of a 3-cycle. Conjugation of diagrams exchanges the first and the last channel. It
remains to show `θ / D → 0`. Take `a = n / J`. The diagrams with all rows and columns at most `a + 1`
add at most `a² D / ((n - 1)(n - 2))` to `θ`, and this is at most `5 D / J²`. The long diagrams carry
a part of `D` that tends to zero for each `J`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.ClassicalShare

open Finset QOU.BraidKnot QOU.BraidKnot.SpechtClassification QOU.BraidKnot.FirstThreeLabels
open QOU.BraidKnot.GelfandZetlinTrace
open QOU.SchurWeyl.PlancherelWeightBar (hookProd qFact qInt)
open QOU.BraidKnot.CentralIdempotentInvolution (sytTranspose contentVec_sytTranspose)

attribute [-instance] SeminormalCharacterConnector.instFintypeSYT

variable {m : ℕ}

/-! ### Conjugate diagrams -/

theorem extensions_transpose_le (i : PartitionIndex (m + 3)) (a b : ℤ) :
    extensions i.1 a b ≤ extensions i.1.transpose (-a) (-b) := by
  have hN : i.1.cells.card = m + 2 + 1 := i.2
  refine card_le_card_of_injOn sytTranspose (fun T hT => ?_) fun S _ T _ h => ?_
  · obtain ⟨h1, h2⟩ := (mem_filter.1 hT).2
    refine mem_coe.2 (mem_filter.2 ⟨mem_univ _, ?_, ?_⟩)
    · exact (contentVec_sytTranspose (k := 1) hN T (mem_range.2 (by omega))).trans
        (congrArg Neg.neg h1)
    · exact (contentVec_sytTranspose (k := 2) hN T (mem_range.2 (by omega))).trans
        (congrArg Neg.neg h2)
  · refine QOU.Mathlib.StandardYoungTableau.encode_injective (funext fun c => Fin.ext ?_)
    exact congrArg (fun U => QOU.Mathlib.StandardYoungTableau.entry U c.1.2 c.1.1) h

/-- Conjugation of diagrams. -/
def conj {n : ℕ} (i : PartitionIndex n) : PartitionIndex n :=
  ⟨i.1.transpose, (QOU.SchurWeyl.PlancherelWeightBar.card_cells_transpose i.1).trans i.2⟩

theorem conj_conj {n : ℕ} (i : PartitionIndex n) : conj (conj i) = i :=
  Subtype.ext i.1.transpose_transpose

theorem row_conj (i : PartitionIndex (m + 3)) : row (conj i).1 = column i.1 := by
  refine le_antisymm ?_ ?_
  · have h := extensions_transpose_le (conj i) 1 2
    rwa [show (conj i).1.transpose = i.1 from i.1.transpose_transpose] at h
  · have h := extensions_transpose_le i (-1) (-2)
    rwa [neg_neg, neg_neg] at h

variable {R : Type*} [CommRing R]

/-- The weighted multiplicity of the channel `(3)`. -/
noncomputable def rowSum {n : ℕ} (w : PartitionIndex n → R) : R := ∑ i, w i * row i.1

/-- The weighted multiplicity of the channel `(1, 1, 1)`. -/
noncomputable def columnSum {n : ℕ} (w : PartitionIndex n → R) : R := ∑ i, w i * column i.1

theorem rowSum_eq {w : PartitionIndex (m + 3) → R} (hw : ∀ i, w (conj i) = w i) :
    rowSum w = columnSum w :=
  sum_nbij' conj conj (fun _ _ => mem_univ _) (fun _ _ => mem_univ _) (fun i _ => conj_conj i)
    (fun i _ => conj_conj i) fun i _ => by
      rw [hw, ← row_conj (conj i), conj_conj]

theorem sideSum_eq {n : ℕ} (w : PartitionIndex n → R) :
    sideSum w = rowSum w + columnSum w := by
  simp only [sideSum, rowSum, columnSum, ← sum_add_distrib, Nat.cast_add, mul_add]

theorem dimSum_eq {n : ℕ} (w : PartitionIndex n → R) :
    dimSum w = rowSum w + 2 * hookSum w + columnSum w := by
  simp only [dimSum, dim, rowSum, columnSum, hookSum, mul_sum, ← sum_add_distrib]
  exact sum_congr rfl fun i _ => by push_cast; ring

theorem traceSum_eq {n : ℕ} (w : PartitionIndex n → R) :
    traceSum w = rowSum w - hookSum w + columnSum w := by
  simp only [traceSum, cycleTrace, rowSum, columnSum, hookSum, ← sum_add_distrib,
    ← sum_sub_distrib]
  exact sum_congr rfl fun i _ => by push_cast; ring

variable [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Growth -/

theorem factorial_growth (j J : ℕ) (hJ : 0 < J) :
    ∃ N : ℕ, ∀ n, N ≤ n → j ^ 2 * 16 ^ n ≤ (n / J + 2).factorial := by
  obtain ⟨B, hB⟩ := Filter.eventually_atTop.1
    (Nat.eventually_pow_lt_factorial_sub ((j ^ 2 + 1) * 16 ^ J) 0)
  refine ⟨B * J, fun n hn => ?_⟩
  have h1 : B ≤ n / J := (Nat.le_div_iff_mul_le hJ).2 hn
  have h2 : n < (n / J + 1) * J := by
    rw [Nat.mul_comm]; exact Nat.lt_mul_div_succ n hJ
  set b := n / J + 2 with hb
  have h3 : n ≤ J * b := by rw [Nat.mul_comm]; exact h2.le.trans (Nat.mul_le_mul_right _ (by omega))
  refine le_trans ?_ (hB b (by omega)).le
  rw [mul_pow, ← pow_mul]
  exact Nat.mul_le_mul ((Nat.le_succ _).trans (Nat.le_self_pow (by omega) _))
    (Nat.pow_le_pow_right (by norm_num) h3)

/-- With `n ≤ s²` and `s` of order `√n`, the exponent `(n / J)²` wins against `s n`. -/
theorem exponent_growth (C J : ℕ) (hC : 0 < C) (hJ : 0 < J) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∃ s : ℕ, 0 < s ∧ n ≤ s * s ∧
      C * (s * n) ≤ (n / J + 1) * (n / J + 2) := by
  refine ⟨(C * J ^ 2 + 1) ^ 2, fun n hn =>
    ⟨n.sqrt + 1, Nat.succ_pos _, (Nat.lt_succ_sqrt n).le, ?_⟩⟩
  have hK : 0 < C * J ^ 2 := by positivity
  set K := C * J ^ 2 with hKd
  have h1 : K + 1 ≤ n.sqrt := Nat.le_sqrt'.2 hn
  have h2 : n.sqrt * n.sqrt ≤ n := Nat.sqrt_le n
  have h3 : K * (n.sqrt + 1) ≤ n := by nlinarith
  have h4 : n ≤ J * (n / J + 1) := (Nat.lt_mul_div_succ n hJ).le
  refine le_trans ?_ (Nat.mul_le_mul_left _ (Nat.le_succ _))
  refine Nat.le_of_mul_le_mul_left ?_ (show 0 < J ^ 2 by positivity)
  calc J ^ 2 * (C * ((n.sqrt + 1) * n)) = K * (n.sqrt + 1) * n := by rw [hKd]; ring
    _ ≤ n * n := Nat.mul_le_mul_right _ h3
    _ ≤ J * (n / J + 1) * (J * (n / J + 1)) := Nat.mul_le_mul h4 h4
    _ = _ := by ring

variable {u v : R}

theorem power_growth [Archimedean R] (hu : 1 < u) (j J : ℕ) (hJ : 0 < J) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∃ s : ℕ, 0 < s ∧ n ≤ s * s ∧
      (j : R) * n.factorial * (n : R) ^ (2 * n) * u ^ (4 * s * n) ≤
        u ^ ((n / J + 1) * (n / J + 2)) := by
  obtain ⟨p, hp⟩ := pow_unbounded_of_one_lt (2 : R) hu
  obtain ⟨N, hN⟩ := exponent_growth (p * j + 6 * p + 4) J (by omega) hJ
  refine ⟨N + 1, fun n hn => ?_⟩
  obtain ⟨s, hs, hns, h⟩ := hN n (by omega)
  refine ⟨s, hs, hns, le_trans ?_ (pow_le_pow_right₀ hu.le h)⟩
  have h2 : ∀ k : ℕ, ((2 ^ k : ℕ) : R) ≤ u ^ (p * k) := fun k => by
    rw [pow_mul]; push_cast
    exact pow_le_pow_left₀ zero_le_two hp.le k
  have h3 : j * n.factorial * n ^ (2 * n) ≤ 2 ^ (j * (s * n) + 6 * (s * n)) := by
    have hn2 : n ≤ 2 ^ (2 * s) := hns.trans (by
      rw [Nat.mul_comm 2, pow_mul, sq]
      exact Nat.mul_le_mul Nat.lt_two_pow_self.le Nat.lt_two_pow_self.le)
    have hsn : 1 ≤ s * n := Nat.mul_pos hs (by omega)
    calc j * n.factorial * n ^ (2 * n) ≤ 2 ^ (j * (s * n)) * n ^ n * n ^ (2 * n) := by
          refine Nat.mul_le_mul_right _ (Nat.mul_le_mul ?_ (Nat.factorial_le_pow n))
          exact Nat.lt_two_pow_self.le.trans
            (Nat.pow_le_pow_right two_pos (Nat.le_mul_of_pos_right _ hsn))
      _ = 2 ^ (j * (s * n)) * n ^ (3 * n) := by
          rw [mul_assoc, ← pow_add]; congr 2; ring
      _ ≤ 2 ^ (j * (s * n)) * (2 ^ (2 * s)) ^ (3 * n) :=
          Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hn2 _)
      _ = _ := by rw [← pow_mul, ← pow_add]; congr 1; ring
  have h4 := ((Nat.cast_le (α := R)).2 h3).trans (h2 _)
  push_cast at h4
  refine (mul_le_mul_of_nonneg_right h4 (pow_nonneg (zero_le_one.trans hu.le) _)).trans_eq ?_
  rw [← pow_add]; congr 1; ring

/-! ### The weighted trace of a 3-cycle -/

theorem hookProd_pos (hu : 0 < u) (hv : 0 < v) (μ : YoungDiagram) : 0 < hookProd u v μ :=
  prod_pos fun _ hc => sum_pos (fun _ _ => mul_pos (pow_pos hu _) (pow_pos hv _))
    ⟨0, mem_range.2 (QPlancherelProcess.hookLength_pos hc)⟩

/-- For each `j` the long diagrams carry at most the part `1/j` of the weighted dimension. -/
theorem exists_longSum_le [Archimedean R] (huv : u * v = 1) (hu : 0 < u) (j J : ℕ) (hJ : 0 < J) :
    ∃ N : ℕ, ∀ m, N ≤ m → ∀ (w : PartitionIndex (m + 3) → R) (c : R), 0 < c →
      (∀ i, w i * hookProd u v i.1 ^ 2 = c) →
        (j : R) * longSum ((m + 3) / J) w ≤ dimSum w := by
  have hv : 0 < v := pos_of_mul_pos_right (huv ▸ one_pos) hu.le
  have key : ∀ {x y : R}, x * y = 1 → 1 < x →
      ∃ N : ℕ, ∀ m, N ≤ m → ∀ (w : PartitionIndex (m + 3) → R) (c : R), 0 < c →
        (∀ i, w i * hookProd x y i.1 ^ 2 = c) →
          (j : R) * longSum ((m + 3) / J) w ≤ dimSum w := by
    intro x y hxy hx
    have hx0 : 0 < x := one_pos.trans hx
    have hy : 0 < y := pos_of_mul_pos_right (hxy ▸ one_pos) hx0.le
    obtain ⟨N, hN⟩ := power_growth hx j J hJ
    refine ⟨N, fun m hm w c hc hB => ?_⟩
    obtain ⟨s, hs, hns, h⟩ := hN (m + 3) (by omega)
    exact mul_longSum_le_of_pow_le hxy hx.le (fun i => (pos_of_mul_pos_left ((hB i).symm ▸ hc)
      (pow_pos (hookProd_pos hx0 hy i.1) 2).le).le) hB hc.le hs hns h
  rcases lt_trichotomy u 1 with h | rfl | h
  · have hv1 : 1 < v := by
      by_contra h'
      exact absurd huv (mul_lt_one_of_nonneg_of_lt_one_left hu.le h (not_lt.1 h')).ne
    obtain ⟨N, hN⟩ := key ((mul_comm v u).trans huv) hv1
    refine ⟨N, fun m hm w c hc hB => hN m hm w c hc fun i => ?_⟩
    rw [← hB i, (QOU.SchurWeyl.PlancherelWeightBar.bar_qFact_hookProd u v i.1).2]
  · obtain rfl : v = 1 := by rwa [one_mul] at huv
    obtain ⟨N, hN⟩ := factorial_growth j J hJ
    exact ⟨N, fun m hm w c hc hB => mul_longSum_le_of_one hc.le hB (hN (m + 3) (by omega))⟩
  · exact key huv h

/-- The weighted trace of a 3-cycle is small against the weighted dimension. -/
theorem exists_traceSum_le [Archimedean R] (huv : u * v = 1) (hu : 0 < u) (k : ℕ) :
    ∃ N : ℕ, ∀ m, N ≤ m → ∀ (w : PartitionIndex (m + 3) → R) (c : R), 0 < c →
      (∀ i, w i * hookProd u v i.1 ^ 2 = c) →
        -dimSum w ≤ k * traceSum w ∧ k * traceSum w ≤ dimSum w := by
  have hv : 0 < v := pos_of_mul_pos_right (huv ▸ one_pos) hu.le
  obtain ⟨N, hN⟩ := exists_longSum_le huv hu (2 * k) (10 * (k + 1)) (by omega)
  refine ⟨max N k, fun m hm w c hc hB => ?_⟩
  have hw : ∀ i, 0 ≤ w i := fun i => (pos_of_mul_pos_left ((hB i).symm ▸ hc)
    (pow_pos (hookProd_pos hu hv i.1) 2).le).le
  have hD : 0 ≤ dimSum w := sum_nonneg fun i _ => mul_nonneg (hw i) (Nat.cast_nonneg _)
  have hk : (0 : R) ≤ k := Nat.cast_nonneg _
  constructor
  · rcases le_total 0 (traceSum w) with h | h
    · exact (neg_nonpos.2 hD).trans (mul_nonneg hk h)
    · have h1 : (k : R) ≤ m + 1 := by exact_mod_cast ((le_max_right N k).trans hm).trans m.le_succ
      exact (neg_dimSum_le hw).trans (mul_le_mul_of_nonpos_right h1 h)
  · have h1 := traceSum_le hw ((m + 3) / (10 * (k + 1)))
    have h2 := hN m ((le_max_left N k).trans hm) w c hc hB
    set a := (m + 3) / (10 * (k + 1))
    have h3 : 2 * k * a ^ 2 ≤ (m + 2) * (m + 1) := by
      have h4 : 10 * (k + 1) * a ≤ m + 3 := Nat.mul_div_le _ _
      have h5 := Nat.pow_le_pow_left h4 2
      nlinarith [Nat.zero_le (k ^ 2 * a ^ 2), Nat.zero_le (k * a ^ 2), Nat.zero_le (a ^ 2)]
    have h3' : (2 * k * a ^ 2 : R) ≤ (m + 2) * (m + 1) := by exact_mod_cast h3
    have hP : (0 : R) < (m + 2) * (m + 1) := by positivity
    refine le_of_mul_le_mul_left ?_ hP
    have h6 := mul_le_mul_of_nonneg_left h1 hk
    have h7 := mul_le_mul_of_nonneg_right h3' hD
    have h8 := mul_le_mul_of_nonneg_left h2 hP.le
    push_cast at h8
    linarith

/-! ### The limit -/

/-- A share converges if `4 Z (s - L)` is a small multiple of the weighted trace. -/
theorem converges_of_trace [Archimedean R] (huv : u * v = 1) (hu : 0 < u)
    (w : ∀ m, PartitionIndex (m + 3) → R) {c : ℕ → R} (hc : ∀ m, 0 < c m)
    (hB : ∀ m i, w m i * hookProd u v i.1 ^ 2 = c m) {s : ℕ → R} {L : R} {e : ℤ} (he : |e| ≤ 2)
    (h : ∀ m, 4 * (hookSum (w m) + sideSum (w m)) * (s m - L) = e * traceSum (w m)) :
    SeqOrderConverges s L := by
  have hv : 0 < v := pos_of_mul_pos_right (huv ▸ one_pos) hu.le
  intro M _ ε hε
  obtain ⟨k, hk⟩ := Archimedean.arch (2 * M : R) hε
  rw [nsmul_eq_mul] at hk
  obtain ⟨N, hN⟩ := exists_traceSum_le huv hu (k + 1)
  refine ⟨N, fun m hm => ?_⟩
  obtain ⟨h1, h2⟩ := hN m hm (w m) (c m) (hc m) (hB m)
  have hw : ∀ i, 0 < w m i := fun i => pos_of_mul_pos_left ((hB m i).symm ▸ hc m)
    (pow_pos (hookProd_pos hu hv i.1) 2).le
  have hZ : 0 < hookSum (w m) + sideSum (w m) := by
    let i : PartitionIndex (m + 3) := ⟨QOU.HookWeightBounds.boxDiagram (m + 3) 1,
      QOU.HookWeightBounds.card_boxDiagram one_pos⟩
    have h3 : 0 < dimSum (w m) := sum_pos (fun i _ => mul_pos (hw i) (Nat.cast_pos.2 (dim_pos i)))
      ⟨i, mem_univ _⟩
    have h4 : 0 ≤ sideSum (w m) := sum_nonneg fun i _ => mul_nonneg (hw i).le (Nat.cast_nonneg _)
    rw [dimSum_eq] at h3
    rw [sideSum_eq] at h4 ⊢
    linarith
  have hside : 0 ≤ sideSum (w m) := sum_nonneg fun i _ => mul_nonneg (hw i).le (Nat.cast_nonneg _)
  have hD : dimSum (w m) ≤ 2 * (hookSum (w m) + sideSum (w m)) := by
    rw [dimSum_eq, sideSum_eq] at *
    linarith
  set Z := hookSum (w m) + sideSum (w m)
  set t := traceSum (w m)
  have hM : (0 : R) ≤ M := Nat.cast_nonneg _
  have ht : ((k + 1 : ℕ) : R) * |t| ≤ 2 * Z := by
    rw [← Nat.abs_cast (k + 1), ← abs_mul]
    exact (abs_le.2 ⟨h1, h2⟩).trans hD
  have he' : |(e : R)| ≤ 2 := by exact_mod_cast he
  have h5 : 4 * Z * |M * (s m - L)| ≤ 2 * M * |t| := by
    rw [← abs_of_pos (show 0 < 4 * Z by linarith), ← abs_mul,
      show 4 * Z * (M * (s m - L)) = M * (e * t) by rw [← h m]; ring, abs_mul, abs_mul,
      abs_of_nonneg hM]
    have := mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right he' (abs_nonneg t)) hM
    linarith
  have hk1 : (0 : R) < (k + 1 : ℕ) := Nat.cast_pos.2 k.succ_pos
  refine abs_lt.1 (lt_of_mul_lt_mul_left ?_ (mul_pos hk1 (show 0 < 4 * Z by linarith)).le)
  have h6 := mul_le_mul_of_nonneg_left h5 hk1.le
  have h7 := mul_le_mul_of_nonneg_left ht (mul_nonneg zero_le_two hM)
  have h8 := mul_le_mul_of_nonneg_left hk (show 0 ≤ 2 * Z by linarith)
  have h9 := mul_pos hZ hε
  have h10 : 0 ≤ (k : R) * (Z * ε) := mul_nonneg (Nat.cast_nonneg _) h9.le
  push_cast at h6 h7 h8 ⊢
  linarith

-- Ref: [feray-meliot2012] (the coherent weights of the same family)
/-- **The shares of the three channels tend to `1/4`, `1/2` and `1/4`.** Let `u > 0` be a unit with
inverse `v`, and let `d m λ` be the `q`-dimension `[n]! / ∏ [h(□)]` of `λ ⊢ n = m + 3` at `q = u`.
Let `s₃`, `s₂₁`, `s₁₁₁` be the shares of the three channels for the weights `d²`. -/
theorem shares_converge [Archimedean R] (huv : u * v = 1) (hu : 0 < u)
    (d : ∀ m, PartitionIndex (m + 3) → R)
    (hd : ∀ m i, d m i * hookProd u v i.1 = qFact u v (m + 3)) {s₃ s₂₁ s₁₁₁ : ℕ → R}
    (h₃ : ∀ m, s₃ m * (hookSum (fun i => d m i ^ 2) + sideSum fun i => d m i ^ 2) =
      rowSum fun i => d m i ^ 2)
    (h₂₁ : ∀ m, s₂₁ m * (hookSum (fun i => d m i ^ 2) + sideSum fun i => d m i ^ 2) =
      hookSum fun i => d m i ^ 2)
    (h₁₁₁ : ∀ m, s₁₁₁ m * (hookSum (fun i => d m i ^ 2) + sideSum fun i => d m i ^ 2) =
      columnSum fun i => d m i ^ 2) {L : R} (hL : 4 * L = 1) :
    SeqOrderConverges s₃ L ∧ SeqOrderConverges s₂₁ (2 * L) ∧ SeqOrderConverges s₁₁₁ L := by
  have hv : 0 < v := pos_of_mul_pos_right (huv ▸ one_pos) hu.le
  have hF : ∀ n, 0 < qFact u v n := fun n => prod_pos fun k _ =>
    sum_pos (fun _ _ => mul_pos (pow_pos hu _) (pow_pos hv _)) ⟨0, mem_range.2 k.succ_pos⟩
  have hB : ∀ m i, d m i ^ 2 * hookProd u v i.1 ^ 2 = qFact u v (m + 3) ^ 2 := fun m i => by
    rw [← mul_pow, hd]
  have hs : ∀ m, rowSum (fun i => d m i ^ 2) = columnSum fun i => d m i ^ 2 := fun m =>
    rowSum_eq fun i => by
      refine congrArg (· ^ 2) (mul_right_cancel₀ (hookProd_pos hu hv i.1).ne' ?_)
      rw [hd, ← hd m (conj i)]
      exact congrArg _ (QOU.SchurWeyl.PlancherelWeightBar.hookProd_transpose u v i.1).symm
  have hc : ∀ m, 0 < qFact u v (m + 3) ^ 2 := fun m => pow_pos (hF _) 2
  refine ⟨converges_of_trace huv hu _ hc hB (e := 1) (by decide) fun m => ?_,
    converges_of_trace huv hu _ hc hB (e := -2) (by decide) fun m => ?_,
    converges_of_trace huv hu _ hc hB (e := 1) (by decide) fun m => ?_⟩
  · have h := h₃ m
    rw [sideSum_eq] at h ⊢
    rw [traceSum_eq]
    push_cast
    linear_combination 4 * h + 2 * hs m -
      (hookSum (fun i => d m i ^ 2) + (rowSum (fun i => d m i ^ 2) +
        columnSum fun i => d m i ^ 2)) * hL
  · have h := h₂₁ m
    rw [sideSum_eq] at h ⊢
    rw [traceSum_eq]
    push_cast
    linear_combination 4 * h - 2 * (hookSum (fun i => d m i ^ 2) + (rowSum (fun i => d m i ^ 2) +
        columnSum fun i => d m i ^ 2)) * hL
  · have h := h₁₁₁ m
    rw [sideSum_eq] at h ⊢
    rw [traceSum_eq]
    push_cast
    linear_combination 4 * h - 2 * hs m -
      (hookSum (fun i => d m i ^ 2) + (rowSum (fun i => d m i ^ 2) +
        columnSum fun i => d m i ^ 2)) * hL

end QOU.BraidKnot.ClassicalShare
