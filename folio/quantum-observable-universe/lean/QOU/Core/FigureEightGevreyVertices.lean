/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Core.FigureEightGevreyMajorants
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# Gevrey majorants for the `4₁` saddle series, step 3: the vertex coefficients

Owner, 2026-12-07: "Do both lean and paper at the same time". This bounds every coefficient
`p_{m,j}` of the exponent `p_m(y) = Σ_j p_{m,j} y^j` (`pTerm`), for every `K`, `m ≥ 1` and `j`,
from the `G` and Todd majorants of `FigureEightGevreyMajorants`. These are the per-vertex
bounds of the paper proof (`docs/audits/2026-12-07-41-gevrey-one-majorant-proof.md`, §1).

* `derivN_at`: `(f^{(s)})_j = (j+1)(j+2)⋯(j+s) · f_{j+s}`, a product, with no factorial
  division.
* `gDeriv_bound`: `ν((G^{(s)})_j) ≤ 5·3^{j+s−1}·(j+1)⋯(j+s−1)` for `s ≥ 1`.
* `pTerm_bound`: the three vertex families.
  - V1, `j = m + 2`: `ν ≤ 5·3^m/((m+1)(m+2))`.
  - V2, `j = m`: `ν ≤ 5·3^{m−1}/(2m)`.
  - V3, `j + 4r = m + 2` with `1 ≤ r ≤ K`: `ν ≤ 9^r · 5·3^{j+2r−2}·(j+1)⋯(j+2r−2)`.

Every bound is rational and no measured value enters.
-/

set_option autoImplicit false

namespace QOU.Core.FigureEightGevreyVertices

open QOU.Core.FigureEightFormalSaddleSeries QOU.Core.FigureEightFormalSaddleChecks
open QOU.Core.FigureEightGevreyMajorants Q3
open Finset

/-! ## List helpers -/

theorem at'_ge {l : List Q3} {i : ℕ} (hi : l.length ≤ i) : at' l i = zero := by
  have h : l[i]? = none := List.getElem?_eq_none hi
  simp [at', List.getD_eq_getElem?_getD, h]

theorem smul_zero' (r : ℚ) : smul r zero = zero := by simp [smul, zero]

theorem smul_one' (x : Q3) : smul 1 x = x := by cases x; simp [smul]

theorem smul_smul' (a b : ℚ) (x : Q3) : smul a (smul b x) = smul (a * b) x := by
  simp only [smul, mul_assoc]

theorem add_zero_zero : add zero zero = zero := by simp [add, zero]

theorem padd_length (f g : List Q3) : (padd f g).length = max f.length g.length := by
  simp [padd]

theorem at'_padd (f g : List Q3) (i : ℕ) : at' (padd f g) i = add (at' f i) (at' g i) := by
  rcases lt_or_ge i (max f.length g.length) with h | h
  · unfold padd; exact at'_map_range h
  · rw [at'_ge (by rw [padd_length]; exact h), at'_ge (le_of_max_le_left h),
      at'_ge (le_of_max_le_right h), add_zero_zero]

theorem nu_at'_map_range_le {F : ℕ → Q3} {n i : ℕ} {c : ℚ} (h0 : 0 ≤ c)
    (h : i < n → nu (F i) ≤ c) : nu (at' ((List.range n).map F) i) ≤ c := by
  rcases lt_or_ge i n with hi | hi
  · rw [at'_map_range hi]; exact h hi
  · rw [at'_map_range_ge hi, nu_zero]; exact h0

/-! ## Derivatives as products -/

/-- `(f^{(s)})_j = (j+1)⋯(j+s) · f_{j+s}`. -/
theorem derivN_at (s : ℕ) : ∀ (f : List Q3) (j : ℕ),
    at' (derivN s f) j = smul (∏ i ∈ range s, ((j + i + 1 : ℕ) : ℚ)) (at' f (j + s)) := by
  induction s with
  | zero => intro f j; simp [derivN, smul_one']
  | succ s ih =>
    intro f j
    show at' (derivN s _) j = _
    rw [ih]
    have hD : at' ((List.range (f.length - 1)).map fun i =>
        smul ((i + 1 : ℕ) : ℚ) (at' f (i + 1))) (j + s) =
        smul ((j + s + 1 : ℕ) : ℚ) (at' f (j + s + 1)) := by
      rcases lt_or_ge (j + s) (f.length - 1) with h | h
      · exact at'_map_range h
      · rw [at'_map_range_ge h, at'_ge (by omega), smul_zero']
    rw [hD, smul_smul', prod_range_succ, show j + (s + 1) = j + s + 1 by omega]

/-- `(j+1)⋯(j+s) ≥ 0`. -/
theorem prod_nonneg' (j s : ℕ) : (0 : ℚ) ≤ ∏ i ∈ range s, ((j + i + 1 : ℕ) : ℚ) :=
  Finset.prod_nonneg fun _ _ => by positivity

/-- **Derivatives of `G`.** `ν((G^{(s)})_j) ≤ 5·3^{j+s−1}·(j+1)⋯(j+s−1)` for `s ≥ 1`. -/
theorem gDeriv_bound {M s : ℕ} (hs : 1 ≤ s) (j : ℕ) :
    nu (at' (derivN s (gCoeffs M)) j) ≤
      5 * 3 ^ (j + s - 1) * ∏ i ∈ range (s - 1), ((j + i + 1 : ℕ) : ℚ) := by
  rw [derivN_at, nu_smul, abs_of_nonneg (prod_nonneg' _ _)]
  obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  rw [prod_range_succ, Nat.add_sub_cancel]
  have hP := prod_nonneg' j t
  have hpos : (0 : ℚ) < ((j + t + 1 : ℕ) : ℚ) := by positivity
  rcases lt_or_ge (j + (t + 1)) M with h | h
  · have hg := g_bound (n := M) (j := j + (t + 1)) (by omega) h
    rw [show j + (t + 1) - 1 = j + t by omega] at hg
    rw [show j + (t + 1) - 1 = j + t by omega]
    have hc : ((j + (t + 1) : ℕ) : ℚ) = ((j + t + 1 : ℕ) : ℚ) := by norm_cast
    rw [hc] at hg
    calc (∏ x ∈ range t, ((j + x + 1 : ℕ) : ℚ)) * ((j + t + 1 : ℕ) : ℚ) *
          nu (at' (gCoeffs M) (j + (t + 1)))
        ≤ (∏ x ∈ range t, ((j + x + 1 : ℕ) : ℚ)) * ((j + t + 1 : ℕ) : ℚ) *
          (5 * 3 ^ (j + t) / ((j + t + 1 : ℕ) : ℚ)) := by gcongr
      _ = 5 * 3 ^ (j + t) * ∏ i ∈ range t, ((j + i + 1 : ℕ) : ℚ) := by
        rw [mul_assoc, mul_comm ((j + t + 1 : ℕ) : ℚ), div_mul_cancel₀ _ hpos.ne']
        ring
  · have hlen : (gCoeffs M).length ≤ j + (t + 1) := by simp [gCoeffs]; omega
    rw [at'_ge hlen, nu_zero, mul_zero]
    positivity

/-! ## The three vertex families -/

/-- The V3 weight for a given `r`: `9^r · 5·3^{j+2r−2}·(j+1)⋯(j+2r−2)`. -/
def v3Weight (j r : ℕ) : ℚ :=
  9 ^ r * (5 * 3 ^ (j + 2 * r - 2) * ∏ i ∈ range (2 * r - 2), ((j + i + 1 : ℕ) : ℚ))

theorem v3Weight_nonneg (j r : ℕ) : 0 ≤ v3Weight j r := by
  unfold v3Weight; have := prod_nonneg' j (2 * r - 2); positivity

/-- The vertex bound `w(m, j)` for a coefficient of `p_m`. -/
def vertexBound (K m j : ℕ) : ℚ :=
  (if j = m + 2 then 5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ)) else 0) +
  (if j = m then 5 * 3 ^ (m - 1) / (2 * (m : ℚ)) else 0) +
  ∑ r ∈ range (K + 1), if 1 ≤ r ∧ j + 4 * r = m + 2 then v3Weight j r else 0

theorem nu_cubic_le (K m j : ℕ) (hm : 1 ≤ m) :
    nu (at' ((List.range (m + 3)).map fun (j : ℕ) =>
      if j = m + 2 ∧ 3 ≤ j then smul (1 / ((j : ℕ) : ℚ)) (at' (gCoeffs (2 * K + 4)) (j - 1))
      else zero) j) ≤
      (if j = m + 2 then 5 * 3 ^ m / (((m + 1 : ℕ) : ℚ) * ((m + 2 : ℕ) : ℚ)) else 0) := by
  refine nu_at'_map_range_le (by split_ifs <;> positivity) fun _ => ?_
  by_cases hj : j = m + 2
  · subst hj
    rw [if_pos ⟨rfl, by omega⟩, if_pos rfl, nu_smul]
    have hp : (0 : ℚ) < ((m + 2 : ℕ) : ℚ) := by positivity
    have hq : (0 : ℚ) < ((m + 1 : ℕ) : ℚ) := by positivity
    rw [abs_of_pos (by positivity : (0 : ℚ) < 1 / ((m + 2 : ℕ) : ℚ)),
      show m + 2 - 1 = m + 1 by omega]
    have hg : nu (at' (gCoeffs (2 * K + 4)) (m + 1)) ≤ 5 * 3 ^ m / ((m + 1 : ℕ) : ℚ) := by
      rcases lt_or_ge (m + 1) (2 * K + 4) with h | h
      · have := g_bound (n := 2 * K + 4) (j := m + 1) (by omega) h
        simpa using this
      · rw [at'_ge (by simp [gCoeffs]; omega), nu_zero]; positivity
    calc 1 / ((m + 2 : ℕ) : ℚ) * nu (at' (gCoeffs (2 * K + 4)) (m + 1))
        ≤ 1 / ((m + 2 : ℕ) : ℚ) * (5 * 3 ^ m / ((m + 1 : ℕ) : ℚ)) := by gcongr
      _ = _ := by rw [div_mul_div_comm, one_mul, mul_comm ((m + 2 : ℕ) : ℚ)]
  · rw [if_neg (fun h => hj h.1), if_neg hj, nu_zero]

theorem nu_half_le (K m j : ℕ) (hm : 1 ≤ m) :
    nu (at' ((List.range (m + 1)).map fun (j : ℕ) =>
      if j = m then smul (1 / 2) (at' (gCoeffs (2 * K + 4)) j) else zero) j) ≤
      (if j = m then 5 * 3 ^ (m - 1) / (2 * (m : ℚ)) else 0) := by
  refine nu_at'_map_range_le (by split_ifs <;> positivity) fun _ => ?_
  by_cases hj : j = m
  · subst hj
    rw [if_pos rfl, if_pos rfl, nu_smul, abs_of_pos (by norm_num : (0 : ℚ) < 1 / 2)]
    have hpos : (0 : ℚ) < (j : ℚ) := by exact_mod_cast hm
    have hg : nu (at' (gCoeffs (2 * K + 4)) j) ≤ 5 * 3 ^ (j - 1) / j := by
      rcases lt_or_ge j (2 * K + 4) with h | h
      · exact g_bound hm h
      · rw [at'_ge (by simp [gCoeffs]; omega), nu_zero]; positivity
    calc 1 / 2 * nu (at' (gCoeffs (2 * K + 4)) j) ≤ 1 / 2 * (5 * 3 ^ (j - 1) / j) := by gcongr
      _ = _ := by rw [div_mul_div_comm, one_mul]
  · rw [if_neg hj, if_neg hj, nu_zero]

theorem nu_bern_le (K m j : ℕ) :
    nu (at' ((List.range (m + 1)).map fun (j : ℕ) =>
      lsum ((List.range (K + 1)).map fun r =>
        if 1 ≤ r ∧ 4 * r ≤ m + 2 ∧ j + 4 * r = m + 2 then
          mul (at' (toddCoeffs (2 * K + 2)) (2 * r)) (at' (derivN (2 * r - 1) (gCoeffs (2 * K + 4))) j)
        else zero)) j) ≤
      ∑ r ∈ range (K + 1), if 1 ≤ r ∧ j + 4 * r = m + 2 then v3Weight j r else 0 := by
  refine nu_at'_map_range_le
    (sum_nonneg fun r _ => by split_ifs <;> first | exact v3Weight_nonneg j r | rfl) fun _ => ?_
  refine (nu_lsum_le _ _).trans (sum_le_sum fun r hr => ?_)
  have hrK := mem_range.mp hr
  by_cases h : 1 ≤ r ∧ j + 4 * r = m + 2
  · rw [if_pos ⟨h.1, by omega, h.2⟩, if_pos h]
    refine (nu_mul_le _ _).trans ?_
    have ht : nu (at' (toddCoeffs (2 * K + 2)) (2 * r)) ≤ 9 ^ r := by
      have := todd_bound (n := 2 * K + 2) (k := 2 * r) (by omega)
      rwa [pow_mul, show (3 : ℚ) ^ 2 = 9 by norm_num] at this
    have hd := gDeriv_bound (M := 2 * K + 4) (s := 2 * r - 1) (by omega) j
    rw [show j + (2 * r - 1) - 1 = j + 2 * r - 2 by omega,
      show 2 * r - 1 - 1 = 2 * r - 2 by omega] at hd
    unfold v3Weight
    exact mul_le_mul ht hd (nu_nonneg _) (by positivity)
  · rw [if_neg (fun h' => h ⟨h'.1, h'.2.2⟩), if_neg h, nu_zero]

/-- **Vertex bounds.** Every coefficient of `p_m` (`m ≥ 1`) is bounded by `vertexBound`. -/
theorem pTerm_bound (K m j : ℕ) (hm : 1 ≤ m) : nu (at' (pTerm K m) j) ≤ vertexBound K m j := by
  unfold pTerm vertexBound
  simp only
  rw [at'_padd, at'_padd]
  refine (nu_add_le _ _).trans ?_
  have h1 := nu_cubic_le K m j hm
  have h2 := (nu_add_le _ _).trans (add_le_add (nu_half_le K m j hm) (nu_bern_le K m j))
  linarith

end QOU.Core.FigureEightGevreyVertices
