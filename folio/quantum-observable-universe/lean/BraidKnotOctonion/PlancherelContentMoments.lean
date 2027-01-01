/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.StarTranspositionWords
import BraidKnotOctonion.JucysMurphyMoments
import BraidKnotOctonion.QPlancherelProcess

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# One step of the Plancherel growth process

Let `d_μ` be the dimension of the Specht module of `μ ⊢ q`. The Plancherel growth process goes from
`μ` to `μ + s` with probability `d_{μ+s} / ((q + 1) d_μ)`, and at time `q` its law is the Plancherel
measure `d_μ² / q!`. This file gives the moments of the content `c(s)` of the new cell, without
denominators:

* `Σ_s d_{μ+s} = (q + 1) d_μ` and `Σ_s d_{μ+s} c(s) = 0`;
* `Σ_s d_{μ+s} c(s)² = q (q + 1) d_μ`, so the conditional variance does not depend on `μ`;
* `Σ_μ d_μ Σ_s d_{μ+s} c(s)⁴ ≤ 24 q² (q + 1)!`.

They are the coefficients of the powers of the last Jucys–Murphy element `J = Σ_{j<q} (j q)`: the
moment of order `l` pairs `J^l` with the character of `μ`. The transposition `(j q)` moves `q`, and
`(i q)(j q)` fixes `q` only for `i = j`, which gives the first two moments. For the fourth one, the
average over the Plancherel measure keeps only the coefficient of the identity, and a word of four
letters whose product is the identity has at most two different letters.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Equiv Finset Module MonoidAlgebra QOU.Mathlib
open QOU.BraidKnot.Specht QOU.BraidKnot.SpechtClassification QOU.BraidKnot.GelfandZetlinTrace
open QOU.BraidKnot.JucysMurphy (jucysMurphy cellContent)
open MathlibExt.CharacterSecondMoment (nchar nchar_one)
open MathlibExt.PermutationLengthOverlap (len)

/-- The dimension of the Specht module of `μ`. -/
noncomputable def dimS (μ : YoungDiagram) : ℕ := finrank ℂ (SpechtSubmodule (k := ℂ) μ)

theorem dimS_pos (μ : YoungDiagram) : 0 < dimS μ := by
  haveI := spechtSubmodule_nontrivial (k := ℂ) μ
  exact finrank_pos

theorem dimS_eq (μ : YoungDiagram) : dimS μ = numStandardYoungTableaux μ := by
  rw [dimS, SpechtFinrankWired.specht_finrank_eq_numSYT_wired,
    SYTEncodingBridge.numSYT_eq_numStandardYoungTableaux]

/-- The moment of order `l`, as a pairing of `J^l` with the character. -/
theorem moment_eq (q l : ℕ) (μ : PartitionIndex q) :
    ((q : ℂ) + 1) * dimS μ.1 *
        ∑ σ : Perm (Fin q), starCoeff ℂ q l σ * nchar (spechtRepAt (k := ℂ) μ.2) σ =
      ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
        (dimS (addCell μ.1 s.1 s.2) : ℂ) * (cellContent s.1 : ℂ) ^ l :=
  (moment_jucysMurphy_last q l μ).trans
    (sum_congr (by ext; simp only [mem_univ]) fun _ _ => rfl)

/-- A power of `J` that has, on `S_q`, only the coefficient `a` of the identity. -/
theorem moment_of_single (q l : ℕ) (a : ℤ) (μ : PartitionIndex q)
    (h : ∀ σ : Perm (Fin q), starCoeff ℂ q l σ = if σ = 1 then (a : ℂ) else 0) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
        (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 ^ l = a * ((q + 1) * dimS μ.1) := by
  haveI := spechtSubmodule_nontrivial (k := ℂ) μ.1
  have h1 := moment_eq q l μ
  simp only [h, ite_mul, zero_mul, sum_ite_eq', mem_univ, if_true] at h1
  rw [nchar_one, mul_one] at h1
  have : ((∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 ^ l : ℤ) : ℂ) =
      ((a * ((q + 1) * dimS μ.1) : ℤ) : ℂ) := by
    push_cast
    rw [← h1]; ring
  exact_mod_cast this

theorem incl_last {q : ℕ} (σ : Perm (Fin q)) : incl q σ (Fin.last q) = Fin.last q := by
  by_contra h
  obtain ⟨j, hj⟩ := Fin.exists_castSucc_eq.2 h
  have h1 : incl q σ (σ⁻¹ j).castSucc = j.castSucc := by
    rw [incl_castSucc]; exact congrArg _ (σ.apply_symm_apply j)
  exact absurd ((incl q σ).injective (h1.trans hj)) (Fin.castSucc_lt_last _).ne

theorem incl_eq_one {q : ℕ} (σ : Perm (Fin q)) : incl q σ = 1 ↔ σ = 1 :=
  ⟨fun h => incl_injective q (h.trans (map_one _).symm), fun h => by rw [h, map_one]⟩

/-- **Total mass**: `Σ_s d_{μ+s} = (q + 1) d_μ`. -/
theorem sum_dim (q : ℕ) (μ : PartitionIndex q) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s}, (dimS (addCell μ.1 s.1 s.2) : ℤ) =
      (q + 1) * dimS μ.1 := by
  have h := moment_of_single q 0 1 μ fun σ => by
    rw [starCoeff, pow_zero, Int.cast_one, MonoidAlgebra.one_def, MonoidAlgebra.coeff_single]
    exact Finsupp.single_apply.trans (if_congr (eq_comm.trans (incl_eq_one σ)) rfl rfl)
  simpa using h

/-- **The content of the new cell has mean zero**: `Σ_s d_{μ+s} c(s) = 0`. -/
theorem sum_dim_content (q : ℕ) (μ : PartitionIndex q) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 = 0 := by
  have h := moment_of_single q 1 0 μ fun σ => by
    rw [starCoeff_eq, filter_false_of_mem, card_empty]
    · simp
    · intro w _ h
      have h1 := congrArg (fun π => π (Fin.last q)) h
      simp only [starProd, mul_one, swap_apply_right, incl_last] at h1
      exact absurd h1 (Fin.castSucc_lt_last _).ne
  simpa using h

/-- **The conditional variance is `q`**: `Σ_s d_{μ+s} c(s)² = q (q + 1) d_μ`. -/
theorem sum_dim_content_sq (q : ℕ) (μ : PartitionIndex q) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 ^ 2 = q * ((q + 1) * dimS μ.1) := by
  refine moment_of_single q 2 q μ fun σ => ?_
  have key : ∀ w : Fin 2 → Fin q, starProd 2 w = incl q σ ↔ w 0 = w 1 ∧ σ = 1 := by
    intro w
    have e : starProd 2 w = swap (w 0).castSucc (Fin.last q) * swap (w 1).castSucc
        (Fin.last q) := by
      simp only [starProd, mul_one]; rfl
    rw [e]
    constructor
    · intro h
      have h1 := congrArg (fun π => π (Fin.last q)) h
      simp only [Perm.mul_apply, swap_apply_right, incl_last] at h1
      have h2 : w 0 = w 1 := by
        by_contra hne
        rw [swap_apply_of_ne_of_ne (fun h => hne (Fin.castSucc_injective _ h).symm)
          (Fin.castSucc_lt_last _).ne] at h1
        exact absurd h1 (Fin.castSucc_lt_last _).ne
      refine ⟨h2, ?_⟩
      rw [h2, swap_mul_self] at h
      exact (incl_eq_one σ).1 h.symm
    · rintro ⟨h1, rfl⟩
      rw [h1, swap_mul_self, map_one]
  rw [starCoeff_eq]
  simp only [key]
  split_ifs with hσ
  · simp only [hσ, and_true]
    rw [Int.cast_natCast]
    congr 1
    rw [← Fintype.card_subtype]
    refine (Fintype.card_congr (β := Fin q)
        ⟨fun w => w.1 0, fun i => ⟨fun _ => i, rfl⟩, fun w => ?_, fun i => rfl⟩).trans
        (Fintype.card_fin q)
    refine Subtype.ext (funext fun i => ?_)
    fin_cases i
    · rfl
    · exact w.2
  · simp [hσ]

/-- Orthogonality of the columns, for the column of the identity. -/
theorem sum_dim_sq_nchar (q : ℕ) (σ : Perm (Fin q)) :
    ∑ μ : PartitionIndex q, (dimS μ.1 : ℂ) ^ 2 * nchar (spechtRepAt (k := ℂ) μ.2) σ =
      if σ = 1 then (q.factorial : ℂ) else 0 := by
  have h := factorial_mul_coeff_one (k := ℂ) q (single σ 1)
  rw [MonoidAlgebra.coeff_single, Finsupp.single_apply] at h
  rw [mul_ite, mul_one, mul_zero] at h
  rw [h]
  refine sum_congr rfl fun μ _ => ?_
  have hd : (dimS μ.1 : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (dimS_pos μ.1).ne'
  rw [Representation.asAlgebraHom_single, one_smul, nchar]
  change (dimS μ.1 : ℂ) ^ 2 * (_ / (dimS μ.1 : ℂ)) = (dimS μ.1 : ℂ) * _
  rw [sq, mul_assoc, mul_div_cancel₀ _ hd]

/-- The words of four letters whose product is the identity: at most `24 q²`. -/
theorem card_words_four (q : ℕ) :
    (univ.filter fun w : Fin 4 → Fin q => starProd 4 w = 1).card ≤ 24 * q ^ 2 := by
  rcases Nat.eq_zero_or_pos q with rfl | hq
  · simp
  have hq0 : (0 : ℚ) < q := by exact_mod_cast hq
  have hq1 : (1 : ℚ) ≤ q := by exact_mod_cast hq
  have hr : ((q : ℚ)⁻¹) * q = 1 := inv_mul_cancel₀ hq0.ne'
  have hr0 : (0 : ℚ) < (q : ℚ)⁻¹ := inv_pos.2 hq0
  have h := sum_letters_le hq hr 4
  have h1 : ((univ.filter fun w : Fin 4 → Fin q => starProd 4 w = 1).card : ℚ) * (q : ℚ)⁻¹ ^ 2 ≤
      24 := by
    refine le_trans ?_ (h.trans (by norm_num [Nat.factorial]))
    rw [← nsmul_eq_mul, ← sum_const]
    refine (sum_le_sum fun w hw => ?_).trans
      (sum_le_sum_of_subset_of_nonneg (subset_univ _) fun w _ _ => by positivity)
    have h2 := (two_mul_letters_le 4 w).1
    rw [(mem_filter.1 hw).2] at h2
    have h3 : len (1 : Perm (Fin (q + 1))) = 0 := by simp [len]
    exact pow_le_pow_of_le_one hr0.le (inv_le_one_of_one_le₀ hq1) (by omega)
  have h4 : ((univ.filter fun w : Fin 4 → Fin q => starProd 4 w = 1).card : ℚ) ≤
      24 * (q : ℚ) ^ 2 := by
    calc _ = ((univ.filter fun w : Fin 4 → Fin q => starProd 4 w = 1).card : ℚ) *
          (q : ℚ)⁻¹ ^ 2 * (q : ℚ) ^ 2 := by rw [mul_assoc, ← mul_pow, hr, one_pow, mul_one]
      _ ≤ _ := by gcongr
  exact_mod_cast h4

/-- **The fourth moment, on average**: `Σ_μ d_μ Σ_s d_{μ+s} c(s)⁴ ≤ 24 q² (q + 1)!`. -/
theorem sum_dim_content_four (q : ℕ) :
    ∑ μ : PartitionIndex q, (dimS μ.1 : ℤ) * ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 ^ 4 ≤ 24 * q ^ 2 * (q + 1).factorial := by
  have h : ((∑ μ : PartitionIndex q, (dimS μ.1 : ℤ) * ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 ^ 4 : ℤ) : ℂ) =
      ((((univ.filter fun w : Fin 4 → Fin q => starProd 4 w = 1).card : ℤ) *
        (q + 1).factorial : ℤ) : ℂ) := by
    push_cast
    simp only [← moment_eq]
    calc _ = ((q : ℂ) + 1) * ∑ σ : Perm (Fin q), starCoeff ℂ q 4 σ *
          ∑ μ : PartitionIndex q, (dimS μ.1 : ℂ) ^ 2 * nchar (spechtRepAt (k := ℂ) μ.2) σ := by
          simp only [mul_sum]
          rw [sum_comm]
          exact sum_congr rfl fun σ _ => sum_congr rfl fun μ _ => by ring
      _ = _ := by
          simp only [sum_dim_sq_nchar, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
          rw [starCoeff_eq, map_one, Nat.factorial_succ]
          push_cast; ring
  have h' : (∑ μ : PartitionIndex q, (dimS μ.1 : ℤ) * ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
      (dimS (addCell μ.1 s.1 s.2) : ℤ) * cellContent s.1 ^ 4) =
      ((univ.filter fun w : Fin 4 → Fin q => starProd 4 w = 1).card : ℤ) *
        (q + 1).factorial := by exact_mod_cast h
  rw [h']
  have := card_words_four q
  gcongr
  exact_mod_cast this

/-- The branching rule for the dimensions. -/
theorem dimS_branching {n : ℕ} (Λ : PartitionIndex (n + 1)) :
    dimS Λ.1 = ∑ c : {c : ℕ × ℕ // IsCornerCell Λ.1 c}, dimS (eraseCorner Λ.1 c.1 c.2) := by
  have hc : Λ.1.cells.card = n + 1 := Λ.2
  simp only [dimS_eq]
  exact numStandardYoungTableaux_branching (by omega)

/-- **One step of the growth process**: the Plancherel measure of level `n + 1` is the image of the
one of level `n`. -/
theorem sum_dim_sq_step {M : Type*} [CommRing M] (n : ℕ) (g : YoungDiagram → M) :
    ∑ Λ : PartitionIndex (n + 1), (dimS Λ.1 : M) ^ 2 * g Λ.1 =
      ∑ μ : PartitionIndex n, (dimS μ.1 : M) * ∑ s : {s : ℕ × ℕ // IsAddableCell μ.1 s},
        (dimS (addCell μ.1 s.1 s.2) : M) * g (addCell μ.1 s.1 s.2) := by
  have h1 : ∀ Λ : QOU.QPlancherelProcess.Level (n + 1), (dimS Λ.1 : M) ^ 2 * g Λ.1 =
      ∑ μ : QOU.QPlancherelProcess.Level n,
        if QOU.QPlancherelProcess.Covers μ.1 Λ.1 then
          (dimS μ.1 : M) * ((dimS Λ.1 : M) * g Λ.1) else 0 := fun Λ => by
    rw [← sum_filter, ← sum_mul, QOU.QPlancherelProcess.sum_covers_corner Λ
      fun μ => (dimS μ : M), ← Nat.cast_sum, ← dimS_branching ⟨Λ.1, Λ.2⟩]
    ring
  calc _ = ∑ Λ : QOU.QPlancherelProcess.Level (n + 1), (dimS Λ.1 : M) ^ 2 * g Λ.1 := rfl
    _ = ∑ μ : QOU.QPlancherelProcess.Level n, ∑ Λ : QOU.QPlancherelProcess.Level (n + 1),
        if QOU.QPlancherelProcess.Covers μ.1 Λ.1 then
          (dimS μ.1 : M) * ((dimS Λ.1 : M) * g Λ.1) else 0 := by
        rw [sum_congr rfl fun Λ _ => h1 Λ, sum_comm]
    _ = _ := by
        refine sum_congr rfl fun μ _ => ?_
        rw [← sum_filter, ← mul_sum, QOU.QPlancherelProcess.sum_covers_addable μ
          fun Λ => (dimS Λ : M) * g Λ]

/-- `Σ_μ d_μ² = n!`. -/
theorem sum_dim_sq (n : ℕ) : ∑ μ : PartitionIndex n, (dimS μ.1 : ℤ) ^ 2 = n.factorial := by
  have h := sum_dim_sq_nchar n 1
  have h1 : ∀ μ : PartitionIndex n, nchar (spechtRepAt (k := ℂ) μ.2) 1 = 1 := fun μ => by
    haveI := spechtSubmodule_nontrivial (k := ℂ) μ.1
    exact nchar_one _
  simp only [h1, mul_one, if_true] at h
  exact_mod_cast h

/-- The sum of the contents of the cells. -/
def contentSum (μ : YoungDiagram) : ℤ := ∑ x ∈ μ.cells, cellContent x

theorem contentSum_addCell (μ : YoungDiagram) {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    contentSum (addCell μ s hs) = contentSum μ + cellContent s := by
  have h : (addCell μ s hs).cells = insert s μ.cells := rfl
  rw [contentSum, h, sum_insert (fun h => hs.1 h), add_comm]; rfl

/-! ### Two elementary facts for the error bound -/

theorem abs_cube_le {ε : ℝ} (hε : 0 < ε) (y : ℝ) : |y| ^ 3 ≤ (ε * y ^ 2 + y ^ 4 / ε) / 2 := by
  have h : |y| ^ 3 * ε * 2 ≤ ε ^ 2 * y ^ 2 + y ^ 4 := by
    have h1 : y ^ 4 = (|y| ^ 2) ^ 2 := by rw [sq_abs]; ring
    rw [h1, ← sq_abs y]
    nlinarith [mul_nonneg (sq_nonneg (ε - |y|)) (sq_nonneg |y|)]
  rw [le_div_iff₀ two_pos]
  have e : ε * y ^ 2 + y ^ 4 / ε = (ε ^ 2 * y ^ 2 + y ^ 4) / ε := by
    rw [eq_div_iff hε.ne', add_mul, div_mul_cancel₀ _ hε.ne']; ring
  rw [e, le_div_iff₀ hε]
  linarith

theorem two_mul_sum_range (s : ℝ) (n : ℕ) :
    ∑ j ∈ range n, s ^ 2 * j / 2 = s ^ 2 * n * (n - 1) / 4 := by
  induction n with
  | zero => simp
  | succ n ih => rw [sum_range_succ, ih]; push_cast; ring

end QOU.BraidKnot.PlancherelContentMoments
