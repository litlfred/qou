/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Two-Row $H_{3A} \downarrow H_3$ Frobenius-Reciprocity Multiplicity Identities & Intensive Convex-Bound Obstruction

Bean `7gfc` (Milestone `qou-5vkl`).
Formalizes strictly over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0` custom `axiom`s, `0` `[Field]` binders, `0` `field_simp` calls, `0` transcendental
tokens) the exact representation-theoretic identities governing the $H_{3A} \downarrow H_3$
Frobenius-Reciprocity (FR) pullback weights on all Temperley–Lieb / Convention-D 2-row partitions
$\lambda = (a, b)$ ($a \ge b \ge 0$, $a + b = n = 3A$):

1. **§1 — Universal 2-Row Content-Complement & FR $(2, 1)$-Fraction Formula over `[CommRing R]`:**
   For any 2-row partition $\lambda = (a, b)$ with total content $C(a, b) = (a(a - 1) + b(b - 3)) / 2$:
   - Proves the universal polynomial identity
     $$(a + b)(a + b - 1) - \bigl(a(a - 1) + b(b - 3)\bigr) = 2 b (a + 1),$$
     showing that the central Frobenius-Reciprocity $(2, 1)$-weight fraction
     $f_{21}(a, b) := 2 m^{(a, b)}_{(2, 1)} / \dim V^{(a, b)} = 1 - \chi^{(a, b)}(s_1) / \dim V^{(a, b)}$
     equals $2 b (a + 1) / ((a + b)(a + b - 1))$ across every 2-row Young diagram!
   - Verifies the exact branching multiplicities $(m^\lambda_{(3)}, m^\lambda_{(2, 1)}, 0)$,
     $\dim V^\lambda = m^\lambda_{(3)} + 2 m^\lambda_{(2, 1)}$, and cleared identity
     $n(n - 1) \cdot (2 m^\lambda_{(2, 1)}) = 2 b (a + 1) \cdot \dim V^\lambda$ across all 16
     two-row irreps of $H_6$ ($A = 2$), $H_9$ ($A = 3$), and $H_{12}$ ($A = 4$).

2. **§2 — Composite-Nucleus Strict Interiority ($0 \le f_{21} \le 1 - 15 / (4 n(n - 1))$) & Convex-Hull
   Intensive Rescaling Bound over `[OrderedRing]`:**
   - Proves over `[IsStrictOrderedRing R]` that for **every** 2-row partition $(a, b)$ ($a \ge b \ge 0$)
     with $a \ge 3$ (which holds for **every** 2-row partition of $n = 3A \ge 6$, i.e. all composite
     nuclei $A \ge 2$ since $2 a \ge a + b \ge 6 \implies a \ge 3$),
     $$0 \le 4 \cdot 2 b (a + 1) \le 4 (a + b)(a + b - 1) - 15 < 4 (a + b)(a + b - 1).$$
   - Consequently, for any candidate $H_3$ $(2, 1)$-weight $w_{21} \in R$, the cleared central FR
     pullback weight $W_{\mathrm{FR}}(a, b; w_{21}) := n(n - 1) + 2 b (a + 1)(w_{21} - 1)$ lies
     strictly inside the $A$-independent interval bounded by $n(n - 1) \min(1, w_{21})$ and
     $n(n - 1) \max(1, w_{21})$, proving algebraically why central FR pullback stays $O(1)$ intensive.

-- Ref: [sagan2001] B. E. Sagan, The Symmetric Group, 2nd ed., GTM 203, Springer (2001)
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-/

set_option autoImplicit false

namespace QOU.Nuclear.TwoRowFrobeniusPullbackWeights

/-! ## §1. Universal 2-Row Content-Complement Identity & $H_6 / H_9 / H_{12}$ Branching Certificates -/

section TwoRowContentAndBranching

variable {R : Type*} [CommRing R]

/-- Twice the total cell content $2 \sum_{\square \in (a, b)} c(\square) = a(a - 1) + b(b - 3)$
of a 2-row Young diagram $(a, b)$ over `[CommRing R]`. -/
def twoRowDoubleContent (a b : R) : R :=
  a * (a - 1) + b * (b - 3)

/-- Numerator $2 b (a + 1)$ of the normalized Frobenius-Reciprocity $(2, 1)$-sector fraction
$2 m^{(a, b)}_{(2, 1)} / \dim V^{(a, b)} = 2 b (a + 1) / ((a + b)(a + b - 1))$. -/
def twoRowFR21Num (a b : R) : R :=
  2 * b * (a + 1)

/-- Denominator $(a + b)(a + b - 1) = n(n - 1)$ of the normalized 2-row FR $(2, 1)$-fraction. -/
def twoRowFRDen (a b : R) : R :=
  (a + b) * (a + b - 1)

/-- Cleared central FR pullback weight $n(n - 1) w_{\mathrm{FR}}(a, b; w_{21})$ on $V^{(a, b)}$
when $V_{(3)}$ carries weight $1$, $V_{(2, 1)}$ carries weight $w_{21}$, and $m^{(a, b)}_{(1, 1, 1)} = 0$. -/
def twoRowCentralFRWeightClear (a b w21 : R) : R :=
  twoRowDoubleContent a b * 1 + twoRowFR21Num a b * w21

/-- **Universal 2-Row Content-Complement & Central FR Weight Identity over `[CommRing R]`:**
1. `(a + b)(a + b - 1) - (a(a - 1) + b(b - 3)) = 2 b (a + 1)` identically;
2. `twoRowCentralFRWeightClear a b w21 = twoRowFRDen a b + twoRowFR21Num a b * (w21 - 1)`;
3. At $w_{21} = 1$, `twoRowCentralFRWeightClear a b 1 = twoRowFRDen a b`. -/
theorem twoRow_content_complement_and_fr_weight (a b w21 : R) :
    twoRowFRDen a b - twoRowDoubleContent a b = twoRowFR21Num a b ∧
      twoRowCentralFRWeightClear a b w21 =
        twoRowFRDen a b + twoRowFR21Num a b * (w21 - 1) ∧
      twoRowCentralFRWeightClear a b 1 = twoRowFRDen a b := by
  unfold twoRowCentralFRWeightClear twoRowFRDen twoRowDoubleContent twoRowFR21Num
  exact ⟨by ring, by ring, by ring⟩

/-- **Exact $S_n \downarrow S_3$ Branching & FR $(2, 1)$-Fraction Certificates across all 16
Two-Row Partitions of $H_6$ ($A = 2$), $H_9$ ($A = 3$), and $H_{12}$ ($A = 4$):**
verifies $n(n - 1) \cdot (2 m^{(a, b)}_{(2, 1)}) = 2 b (a + 1) \cdot (m^{(a, b)}_{(3)} + 2 m^{(a, b)}_{(2, 1)})$
on every 2-row Young diagram of $6, 9, 12$ strands:
- $H_6$: $(6,0)\mapsto(1,0)$, $(5,1)\mapsto(3,1)$, $(4,2)\mapsto(3,3)$, $(3,3)\mapsto(1,2)$;
- $H_9$: $(9,0)\mapsto(1,0)$, $(8,1)\mapsto(6,1)$, $(7,2)\mapsto(15,6)$, $(6,3)\mapsto(20,14)$, $(5,4)\mapsto(14,14)$;
- $H_{12}$: $(12,0)\mapsto(1,0)$, $(11,1)\mapsto(9,1)$, $(10,2)\mapsto(36,9)$, $(9,3)\mapsto(84,35)$,
  $(8,4)\mapsto(125,75)$, $(7,5)\mapsto(117,90)$, $(6,6)\mapsto(48,42)$. -/
theorem twoRow_branching_certificates_H6_H9_H12 :
    -- H_6 (n = 6, n(n-1) = 30): dims 1, 5, 9, 5
    twoRowFRDen (6 : ℤ) 0 * (2 * 0) = twoRowFR21Num 6 0 * (1 + 2 * 0) ∧
      twoRowFRDen (5 : ℤ) 1 * (2 * 1) = twoRowFR21Num 5 1 * (3 + 2 * 1) ∧
      twoRowFRDen (4 : ℤ) 2 * (2 * 3) = twoRowFR21Num 4 2 * (3 + 2 * 3) ∧
      twoRowFRDen (3 : ℤ) 3 * (2 * 2) = twoRowFR21Num 3 3 * (1 + 2 * 2) ∧
      -- H_9 (n = 9, n(n-1) = 72): dims 1, 8, 27, 48, 42
      twoRowFRDen (9 : ℤ) 0 * (2 * 0) = twoRowFR21Num 9 0 * (1 + 2 * 0) ∧
      twoRowFRDen (8 : ℤ) 1 * (2 * 1) = twoRowFR21Num 8 1 * (6 + 2 * 1) ∧
      twoRowFRDen (7 : ℤ) 2 * (2 * 6) = twoRowFR21Num 7 2 * (15 + 2 * 6) ∧
      twoRowFRDen (6 : ℤ) 3 * (2 * 14) = twoRowFR21Num 6 3 * (20 + 2 * 14) ∧
      twoRowFRDen (5 : ℤ) 4 * (2 * 14) = twoRowFR21Num 5 4 * (14 + 2 * 14) ∧
      -- H_12 (n = 12, n(n-1) = 132): dims 1, 11, 54, 154, 275, 297, 132
      twoRowFRDen (12 : ℤ) 0 * (2 * 0) = twoRowFR21Num 12 0 * (1 + 2 * 0) ∧
      twoRowFRDen (11 : ℤ) 1 * (2 * 1) = twoRowFR21Num 11 1 * (9 + 2 * 1) ∧
      twoRowFRDen (10 : ℤ) 2 * (2 * 9) = twoRowFR21Num 10 2 * (36 + 2 * 9) ∧
      twoRowFRDen (9 : ℤ) 3 * (2 * 35) = twoRowFR21Num 9 3 * (84 + 2 * 35) ∧
      twoRowFRDen (8 : ℤ) 4 * (2 * 75) = twoRowFR21Num 8 4 * (125 + 2 * 75) ∧
      twoRowFRDen (7 : ℤ) 5 * (2 * 90) = twoRowFR21Num 7 5 * (117 + 2 * 90) ∧
      twoRowFRDen (6 : ℤ) 6 * (2 * 42) = twoRowFR21Num 6 6 * (48 + 2 * 42) := by
  unfold twoRowFRDen twoRowFR21Num
  decide

end TwoRowContentAndBranching

/-! ## §2. Composite-Nucleus Strict Interiority & Convex-Hull Intensive Bound over `[OrderedRing]` -/

section ConvexHullIntensiveBound

/-- **Composite-Nucleus Strict Interiority & $A$-Independent Convex-Hull Bound Theorem:**
over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every 2-row diagram $(a, b)$
with $0 \le b \le a$ and $3 \le a$ (satisfied by **every** 2-row partition of $n = 3A \ge 6$):
1. `(b - 3 / 2)^2` cleared by $4$ gives $4 \cdot \mathrm{twoRowDoubleContent}\;a\;b = 4 a (a - 1) + (2 b - 3)^2 - 9 \ge 15 > 0$,
   so `4 * twoRowFR21Num a b + 15 ≤ 4 * twoRowFRDen a b` and hence
   `0 ≤ twoRowFR21Num a b < twoRowFRDen a b`;
2. Whenever $w_{21} \le 1$, `twoRowFRDen a b * w21 < twoRowCentralFRWeightClear a b w21 ≤ twoRowFRDen a b`;
3. Whenever $1 \le w_{21}$, `twoRowFRDen a b ≤ twoRowCentralFRWeightClear a b w21 < twoRowFRDen a b * w21`. -/
theorem twoRow_fr_weight_strictly_bounded_for_composite_A
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (a b : R) (hb0 : 0 ≤ b) (hba : b ≤ a) (ha3 : 3 ≤ a) :
    0 ≤ twoRowFR21Num a b ∧
      4 * twoRowFR21Num a b + 15 ≤ 4 * twoRowFRDen a b ∧
      twoRowFR21Num a b < twoRowFRDen a b ∧
      (∀ w21 : R, w21 < 1 →
        twoRowFRDen a b * w21 < twoRowCentralFRWeightClear a b w21 ∧
          twoRowCentralFRWeightClear a b w21 ≤ twoRowFRDen a b) ∧
      (∀ w21 : R, 1 < w21 →
        twoRowFRDen a b ≤ twoRowCentralFRWeightClear a b w21 ∧
          twoRowCentralFRWeightClear a b w21 < twoRowFRDen a b * w21) := by
  have _ := hba
  have ha1_pos : 0 < a + 1 := by linarith
  have h2b_nonneg : 0 ≤ 2 * b := by linarith
  have hnum_nonneg : 0 ≤ twoRowFR21Num a b := by
    unfold twoRowFR21Num
    exact mul_nonneg h2b_nonneg (le_of_lt ha1_pos)
  have hsq_b : 0 ≤ (2 * b - 3) ^ 2 := sq_nonneg (2 * b - 3)
  have hsq_a : 0 ≤ (a - 3) ^ 2 := sq_nonneg (a - 3)
  have ha_ge6 : 24 ≤ 4 * a * (a - 1) := by
    have hid : 4 * a * (a - 1) - 24 = 4 * (a - 3) ^ 2 + 20 * (a - 3) := by ring
    linarith
  have h4gap :
      4 * twoRowFRDen a b - 4 * twoRowFR21Num a b =
        4 * a * (a - 1) + (2 * b - 3) ^ 2 - 9 := by
    unfold twoRowFRDen twoRowFR21Num; ring
  have hgap15 : 4 * twoRowFR21Num a b + 15 ≤ 4 * twoRowFRDen a b := by linarith
  have hlt : twoRowFR21Num a b < twoRowFRDen a b := by linarith
  have hgap_pos : 0 < twoRowFRDen a b - twoRowFR21Num a b := sub_pos.mpr hlt
  refine ⟨hnum_nonneg, hgap15, hlt, ?_, ?_⟩
  · intro w21 hw
    have h1mw_pos : 0 < 1 - w21 := sub_pos.mpr hw
    have hlow :
        twoRowCentralFRWeightClear a b w21 - twoRowFRDen a b * w21 =
          (twoRowFRDen a b - twoRowFR21Num a b) * (1 - w21) := by
      unfold twoRowCentralFRWeightClear twoRowDoubleContent twoRowFRDen twoRowFR21Num; ring
    have hlow_pos : 0 < (twoRowFRDen a b - twoRowFR21Num a b) * (1 - w21) :=
      mul_pos hgap_pos h1mw_pos
    have hhigh :
        twoRowFRDen a b - twoRowCentralFRWeightClear a b w21 =
          twoRowFR21Num a b * (1 - w21) := by
      unfold twoRowCentralFRWeightClear twoRowDoubleContent twoRowFRDen twoRowFR21Num; ring
    have hhigh_nonneg : 0 ≤ twoRowFR21Num a b * (1 - w21) :=
      mul_nonneg hnum_nonneg (le_of_lt h1mw_pos)
    exact ⟨by linarith, by linarith⟩
  · intro w21 hw
    have hwm1_pos : 0 < w21 - 1 := sub_pos.mpr hw
    have hlow :
        twoRowCentralFRWeightClear a b w21 - twoRowFRDen a b =
          twoRowFR21Num a b * (w21 - 1) := by
      unfold twoRowCentralFRWeightClear twoRowDoubleContent twoRowFRDen twoRowFR21Num; ring
    have hlow_nonneg : 0 ≤ twoRowFR21Num a b * (w21 - 1) :=
      mul_nonneg hnum_nonneg (le_of_lt hwm1_pos)
    have hhigh :
        twoRowFRDen a b * w21 - twoRowCentralFRWeightClear a b w21 =
          (twoRowFRDen a b - twoRowFR21Num a b) * (w21 - 1) := by
      unfold twoRowCentralFRWeightClear twoRowDoubleContent twoRowFRDen twoRowFR21Num; ring
    have hhigh_pos : 0 < (twoRowFRDen a b - twoRowFR21Num a b) * (w21 - 1) :=
      mul_pos hgap_pos hwm1_pos
    exact ⟨by linarith, by linarith⟩

end ConvexHullIntensiveBound

end QOU.Nuclear.TwoRowFrobeniusPullbackWeights
