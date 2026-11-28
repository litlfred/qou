/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.HookLengthFormula
import BraidKnotOctonion.YoungDiagramCornerReindex
import HeckeTemperleyLieb.QIntegerCanonical
import HeckeTemperleyLieb.QHookDimensionDiagram
import HeckeTemperleyLieb.WenzlWeightVanishing
import MathlibExt.SymmetricGroupPoincare
import Mathlib.Tactic.Ring

/-!
# Schur-Element `↔` `q`-Factorial Product Connection over Commutative Rings (`qou-zwzd` / `B5d`)

Formalizes over generic commutative rings (`[CommRing R]`, **zero `sorry`**, **zero custom
axioms**, **zero `[Field]` / `field_simp`**, **zero transcendental tokens**) the Track-5 (`B5d`)
connection between the Iwahori–Hecke Schur elements of `YoungDiagram` and the Coxeter / Poincaré
`q`-factorial `[n]_Q!`:

1. **Section 1 — Division-Free Laurent Schur Elements & Cleared `(1 - Q)` Bridge (`[CommRing R]`):**
   - Defines `qFactGeo Q n = ∏_{k < n} qIntGeo Q (k + 1)` and proves
     `qFactGeo_eq_poincare_sum : qFactGeo Q n = ∑_{w ∈ S_n} Q^{ℓ(w)}` via
     `SymmetricGroupPoincare.sum_pow_length`.
   - Defines on `μ : YoungDiagram` the hook-product numerator
     `schurHookProd Q μ = ∏_{x ∈ μ.cells} qIntGeo Q (hook μ x)` and the Laurent Schur element
     `schurLaurent Q μ = (Q⁻¹)^{n(μ)} · schurHookProd Q μ` (`Q : Rˣ`), proving:
     * `schurLaurent_cleared_eq_prod_one_sub_pow`:
       `Q^{n(μ)} · ((1 - Q)^{|μ|} · schurLaurent Q μ) = ∏_{x ∈ μ.cells} (1 - Q^{hook μ x})`;
     * `numStandardYoungTableaux_mul_schurLaurent_one`:
       `(f^μ : R) * schurLaurent 1 μ = (|μ|! : R)` for all `μ : YoungDiagram` via the proven
       Frame–Robinson–Thrall hook-length formula (`HookLengthFormula`).

2. **Section 2 — Geometric Hook Bounds `1 ≤ hook μ x ≤ |μ|` & Single-Row / Single-Column
   Poincaré Identities (`[CommRing R]`):**
   - Proves `hook_bounds_of_mem_cells` (`1 ≤ hook μ x ∧ hook μ x ≤ μ.cells.card`) for every
     `μ : YoungDiagram` and `x ∈ μ.cells` via the explicit disjoint arm+leg hook subset of `μ.cells`.
   - Constructs `rowDiagram n` and `colDiagram n` for all `n : ℕ`, proving
     `|rowDiagram n| = n`, `numStandardYoungTableaux (rowDiagram n) = 1`,
     `schurLaurent Q (rowDiagram n) = qFactGeo Q n = ∑_{w ∈ S_n} Q^{ℓ(w)}`, and
     `Q^{n(n-1)/2} · schurLaurent Q (colDiagram n) = qFactGeo Q n`.

3. **Section 3 — All-`n` Burnside–Schur Product Divisibility & Radical-Locus Equivalence (`B5d`):**
   - Over **every `[CommRing R]`** and **every `n : ℕ`**, proves `qFactGeo Q n` divides both
     `∏_{|μ|=n} schurHookProd Q μ` (`qFactGeo_dvd_prod_schurHookProd`) and the
     Wedderburn/Gram-weighted product
     `∏_{|μ|=n} (schurHookProd Q μ)^{(f^μ)^2}` (`qFactGeo_dvd_burnside_prod_schurHookProd`).
   - Over **every integral domain `[CommRing R] [IsDomain R]`**, `Q : Rˣ`, and **every `n : ℕ`**,
     proves the four-way equivalence (`burnside_prod_schurLaurent_ne_zero_iff`):
     `(∏_{|μ|=n} schurLaurent Q μ ^ (f^μ)^2 ≠ 0) ↔ (∀ |μ|=n, schurLaurent Q μ ≠ 0) ↔
      qFactGeo Q n ≠ 0 ↔ (∑_{w ∈ S_n} Q^{ℓ(w)} ≠ 0)`.
   - Evaluates the exact integer-exponent Burnside–Schur product identities on the genuine
     `YoungDiagram.ofRowLens` shapes of `H₂`, `H₃`, and `H₄`:
     * `n = 2`: `Q · (c_{(2)} · c_{(1,1)}) = ([2]_Q!)²`;
     * `n = 3`: `Q⁷ · (c_{(3)} · c_{(2,1)}⁴ · c_{(1³)}) = ([3]_Q!)² · [3]_Q⁴`;
     * `n = 4`: `Q⁵⁰ · (c_{(4)} · c_{(3,1)}⁹ · c_{(2,2)}⁴ · c_{(2,1,1)}⁹ · c_{(1⁴)}) =
       ([4]_Q!)⁶ · [2]_Q²² · [4]_Q¹⁴`.

-- Ref: [geckpfeiffer2000] Geck & Pfeiffer, Characters of Finite Coxeter Groups and Iwahori-Hecke Algebras, Thm. 7.2.6 & §8.1
-- Ref: [wenzl1988] Wenzl, Hecke algebras of type A_n and subfactors, Invent. Math. 92 (1988) 349-383
-- Ref: [macdonald1995] Macdonald, Symmetric Functions and Hall Polynomials, §I.3
-/

set_option autoImplicit false

namespace QOU.Hecke.SchurElementQFactorialProduct

open Finset YoungDiagram
open _root_.QOU.QBeta.WenzlWeight (hook nPart one_le_hook)
open _root_.QOU.QInteger (qIntGeo qIntGeo_def)
open _root_.QOU.Mathlib (numStandardYoungTableaux
  numStandardYoungTableaux_mul_hookLengthProduct fintypeDiagramsOfCard)
open _root_.QOU.Mathlib.PermutationEnumeration (coxeterLength)
open _root_.QOU.MathlibExt.SymmetricGroupPoincare (sum_pow_length)

/-! ## Section 1: Geometric `q`-Factorial & Division-Free Laurent Schur Elements -/

section DefinitionsAndClearedBridge

variable {R : Type*} [CommRing R]

/-- Ring-generic geometric `Q`-factorial `[n]_Q! = ∏_{k < n} (1 + Q + ⋯ + Q^k)`. -/
def qFactGeo (Q : R) (n : ℕ) : R :=
  ∏ k ∈ range n, qIntGeo Q (k + 1)

@[simp]
theorem qFactGeo_zero (Q : R) : qFactGeo Q 0 = 1 := by
  simp [qFactGeo]

theorem qFactGeo_succ (Q : R) (n : ℕ) :
    qFactGeo Q (n + 1) = qFactGeo Q n * qIntGeo Q (n + 1) := by
  simp [qFactGeo, Finset.prod_range_succ]

/-- **Poincaré–Factorial Identity over `[CommRing R]` (`[n]_Q! = ∑_{w ∈ S_n} Q^{ℓ(w)}`):**
At every rank `n : ℕ`, `qFactGeo Q n` equals the Coxeter length generating polynomial of `S_n`. -/
theorem qFactGeo_eq_poincare_sum (Q : R) (n : ℕ) :
    qFactGeo Q n = ∑ w : Equiv.Perm (Fin n), Q ^ coxeterLength w := by
  rw [sum_pow_length Q n, qFactGeo]
  rfl

/-- Hook-product numerator `∏_{x ∈ μ.cells} [hook(x)]_Q` over `[CommRing R]`. -/
def schurHookProd (Q : R) (μ : YoungDiagram) : R :=
  ∏ x ∈ μ.cells, qIntGeo Q (hook μ x)

/-- Division-free Laurent Schur element `c_μ(Q) = Q^{-n(μ)} ∏_{x ∈ μ} [hook(x)]_Q` (`Q : Rˣ`). -/
def schurLaurent (Q : Rˣ) (μ : YoungDiagram) : R :=
  (((Q⁻¹ : Rˣ) : R) ^ nPart μ) * schurHookProd (Q : R) μ

private lemma one_sub_mul_qIntGeo (Q : R) (h : ℕ) :
    (1 - Q) * qIntGeo Q h = 1 - Q ^ h := by
  rw [qIntGeo_def, mul_comm, geom_sum_mul_neg]

/-- **Cleared `(1 - Q)` Schur Identity over `[CommRing R]`:**
`Q^{n(μ)} · ((1 - Q)^{|μ|} · schurLaurent Q μ) = ∏_{x ∈ μ.cells} (1 - Q^{hook μ x})`, matching
`HeckeSchurElements.schurElt_eq` without `[Field]` or division. -/
theorem schurLaurent_cleared_eq_prod_one_sub_pow (Q : Rˣ) (μ : YoungDiagram) :
    (Q : R) ^ nPart μ * ((1 - (Q : R)) ^ μ.cells.card * schurLaurent Q μ) =
      ∏ x ∈ μ.cells, (1 - (Q : R) ^ hook μ x) := by
  have hQinv : (Q : R) ^ nPart μ * (((Q⁻¹ : Rˣ) : R) ^ nPart μ) = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  have hprod :
      (1 - (Q : R)) ^ μ.cells.card * schurHookProd (Q : R) μ =
        ∏ x ∈ μ.cells, (1 - (Q : R) ^ hook μ x) := by
    unfold schurHookProd
    rw [← Finset.prod_const, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun x _ => one_sub_mul_qIntGeo (Q : R) (hook μ x)
  calc
    (Q : R) ^ nPart μ * ((1 - (Q : R)) ^ μ.cells.card * schurLaurent Q μ)
      = ((Q : R) ^ nPart μ * (((Q⁻¹ : Rˣ) : R) ^ nPart μ)) *
          ((1 - (Q : R)) ^ μ.cells.card * schurHookProd (Q : R) μ) := by
          unfold schurLaurent; ring
    _ = ∏ x ∈ μ.cells, (1 - (Q : R) ^ hook μ x) := by
          rw [hQinv, one_mul, hprod]

/-- At `Q = 1`, `schurHookProd 1 μ` equals the integer hook-length product `μ.hookLengthProduct`. -/
theorem schurHookProd_one_eq_hookLengthProduct (μ : YoungDiagram) :
    schurHookProd (1 : R) μ = (μ.hookLengthProduct : R) := by
  unfold schurHookProd YoungDiagram.hookLengthProduct
  rw [Nat.cast_prod]
  refine Finset.prod_congr rfl fun x hx => ?_
  have hx' : (x.1, x.2) ∈ μ := (YoungDiagram.mem_cells x).mp hx
  rw [qIntGeo_def, YoungDiagram.hookLength_eq_of_mem μ hx']
  simp [hook]

/-- **Classical `Q = 1` Frame–Robinson–Thrall Specialization over `[CommRing R]`:**
`(#SYT(μ) : R) * schurLaurent 1 μ = (|μ|! : R)` for every Young diagram `μ`. -/
theorem numStandardYoungTableaux_mul_schurLaurent_one (μ : YoungDiagram) :
    (numStandardYoungTableaux μ : R) * schurLaurent (1 : Rˣ) μ =
      (μ.cells.card.factorial : R) := by
  unfold schurLaurent
  simp only [inv_one, Units.val_one, one_pow, one_mul, schurHookProd_one_eq_hookLengthProduct]
  rw [← Nat.cast_mul, numStandardYoungTableaux_mul_hookLengthProduct]

/-- Every Young diagram has at least one standard Young tableau (`numStandardYoungTableaux μ > 0`). -/
theorem numStandardYoungTableaux_pos (μ : YoungDiagram) :
    0 < numStandardYoungTableaux μ := by
  by_contra hle
  have hz : numStandardYoungTableaux μ = 0 := Nat.eq_zero_of_not_pos hle
  have hhlf := numStandardYoungTableaux_mul_hookLengthProduct μ
  rw [hz, zero_mul] at hhlf
  exact (Nat.factorial_ne_zero μ.cells.card) hhlf.symm

end DefinitionsAndClearedBridge

/-! ## Section 2: Hook Bounds `1 ≤ hook μ x ≤ |μ|` & Single-Row / Single-Column Diagrams -/

section HookBoundsAndExtremalDiagrams

/-- **Geometric Hook Bounds (`1 ≤ hook μ x ≤ |μ|` for All `μ` and `x ∈ μ.cells`):**
The arm `{x.1} × [x.2, rowLen x.1)` and leg `[x.1 + 1, colLen x.2) × {x.2}` form disjoint subsets
of `μ.cells` of combined cardinality `hook μ x`. -/
theorem hook_bounds_of_mem_cells {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) :
    1 ≤ hook μ x ∧ hook μ x ≤ μ.cells.card := by
  refine ⟨one_le_hook hx, ?_⟩
  have hx' : (x.1, x.2) ∈ μ := (YoungDiagram.mem_cells x).mp hx
  have hrow : x.2 < μ.rowLen x.1 := μ.mem_iff_lt_rowLen.mp hx'
  have hcol : x.1 < μ.colLen x.2 := μ.mem_iff_lt_colLen.mp hx'
  let armSet : Finset (ℕ × ℕ) := ({x.1} : Finset ℕ) ×ˢ Finset.Ico x.2 (μ.rowLen x.1)
  let legSet : Finset (ℕ × ℕ) := Finset.Ico (x.1 + 1) (μ.colLen x.2) ×ˢ ({x.2} : Finset ℕ)
  have hdisj : Disjoint armSet legSet := by
    rw [Finset.disjoint_left]
    rintro ⟨a, b⟩ ha hl
    simp only [armSet, legSet, Finset.mem_product, Finset.mem_singleton, Finset.mem_Ico] at ha hl
    omega
  have hsub : armSet ∪ legSet ⊆ μ.cells := by
    rintro ⟨a, b⟩ hab
    rw [YoungDiagram.mem_cells]
    rcases Finset.mem_union.mp hab with ha | hl
    · simp only [armSet, Finset.mem_product, Finset.mem_singleton, Finset.mem_Ico] at ha
      rw [ha.1]
      exact μ.mem_iff_lt_rowLen.mpr ha.2.2
    · simp only [legSet, Finset.mem_product, Finset.mem_singleton, Finset.mem_Ico] at hl
      rw [hl.2]
      exact μ.mem_iff_lt_colLen.mpr hl.1.2
  have hcard : (armSet ∪ legSet).card = hook μ x := by
    rw [Finset.card_union_of_disjoint hdisj]
    simp only [armSet, legSet, Finset.card_product, Finset.card_singleton, Nat.card_Ico,
      one_mul, mul_one, hook]
    omega
  rw [← hcard]
  exact Finset.card_le_card hsub

/-- Single-row Young diagram `(n)` with cells `{0} ×ˢ range n`. -/
def rowDiagram (n : ℕ) : YoungDiagram where
  cells := ({0} : Finset ℕ) ×ˢ range n
  isLowerSet := by
    rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ ⟨ha, hb⟩ hmem
    simp only [Finset.mem_coe, Finset.mem_product, Finset.mem_singleton, Finset.mem_range] at hmem ⊢
    exact ⟨by omega, by omega⟩

/-- Single-column Young diagram `(1^n)` with cells `(range n) ×ˢ {0}`. -/
def colDiagram (n : ℕ) : YoungDiagram where
  cells := range n ×ˢ ({0} : Finset ℕ)
  isLowerSet := by
    rintro ⟨a₁, b₁⟩ ⟨a₂, b₂⟩ ⟨ha, hb⟩ hmem
    simp only [Finset.mem_coe, Finset.mem_product, Finset.mem_singleton, Finset.mem_range] at hmem ⊢
    exact ⟨by omega, by omega⟩

@[simp]
theorem rowDiagram_card (n : ℕ) : (rowDiagram n).cells.card = n := by
  simp [rowDiagram]

@[simp]
theorem colDiagram_card (n : ℕ) : (colDiagram n).cells.card = n := by
  simp [colDiagram]

@[simp]
theorem nPart_rowDiagram (n : ℕ) : nPart (rowDiagram n) = 0 := by
  simp [nPart, rowDiagram]

theorem nPart_colDiagram (n : ℕ) : nPart (colDiagram n) = n * (n - 1) / 2 := by
  unfold nPart colDiagram
  simp only [Finset.sum_product, Finset.sum_singleton]
  exact Finset.sum_range_id n

private lemma rowDiagram_rowLen_zero (n : ℕ) : (rowDiagram n).rowLen 0 = n := by
  apply le_antisymm
  · by_contra hlt
    have hmem : (0, n) ∈ rowDiagram n :=
      (rowDiagram n).mem_iff_lt_rowLen.mpr (by omega)
    rw [ ← YoungDiagram.mem_cells ] at hmem
    simp [rowDiagram] at hmem
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact Nat.zero_le _
    · have hmem : (0, n - 1) ∈ rowDiagram n := by
        rw [← YoungDiagram.mem_cells]
        simp [rowDiagram, Nat.sub_lt hn zero_lt_one]
      have hlt := (rowDiagram n).mem_iff_lt_rowLen.mp hmem
      omega

private lemma rowDiagram_colLen_of_lt {n j : ℕ} (hj : j < n) : (rowDiagram n).colLen j = 1 := by
  apply le_antisymm
  · by_contra hlt
    have hmem : (1, j) ∈ rowDiagram n :=
      (rowDiagram n).mem_iff_lt_colLen.mpr (by omega)
    rw [← YoungDiagram.mem_cells] at hmem
    simp [rowDiagram] at hmem
  · have hmem : (0, j) ∈ rowDiagram n := by
      rw [← YoungDiagram.mem_cells]
      simp [rowDiagram, hj]
    have hlt := (rowDiagram n).mem_iff_lt_colLen.mp hmem
    omega

theorem hook_rowDiagram_of_lt {n j : ℕ} (hj : j < n) :
    hook (rowDiagram n) (0, j) = n - j := by
  simp only [hook, rowDiagram_rowLen_zero, rowDiagram_colLen_of_lt hj]
  omega

private lemma colDiagram_colLen_zero (n : ℕ) : (colDiagram n).colLen 0 = n := by
  apply le_antisymm
  · by_contra hlt
    have hmem : (n, 0) ∈ colDiagram n :=
      (colDiagram n).mem_iff_lt_colLen.mpr (by omega)
    rw [← YoungDiagram.mem_cells] at hmem
    simp [colDiagram] at hmem
  · rcases Nat.eq_zero_or_pos n with rfl | hn
    · exact Nat.zero_le _
    · have hmem : (n - 1, 0) ∈ colDiagram n := by
        rw [← YoungDiagram.mem_cells]
        simp [colDiagram, Nat.sub_lt hn zero_lt_one]
      have hlt := (colDiagram n).mem_iff_lt_colLen.mp hmem
      omega

private lemma colDiagram_rowLen_of_lt {n i : ℕ} (hi : i < n) : (colDiagram n).rowLen i = 1 := by
  apply le_antisymm
  · by_contra hlt
    have hmem : (i, 1) ∈ colDiagram n :=
      (colDiagram n).mem_iff_lt_rowLen.mpr (by omega)
    rw [← YoungDiagram.mem_cells] at hmem
    simp [colDiagram] at hmem
  · have hmem : (i, 0) ∈ colDiagram n := by
      rw [← YoungDiagram.mem_cells]
      simp [colDiagram, hi]
    have hlt := (colDiagram n).mem_iff_lt_rowLen.mp hmem
    omega

theorem hook_colDiagram_of_lt {n i : ℕ} (hi : i < n) :
    hook (colDiagram n) (i, 0) = n - i := by
  simp only [hook, colDiagram_colLen_zero, colDiagram_rowLen_of_lt hi]
  omega

/-- **Single-Row Schur Element Equals `[n]_Q!` for All `n : ℕ` over `[CommRing R]`:**
`schurHookProd Q (rowDiagram n) = qFactGeo Q n` and `schurLaurent Q (rowDiagram n) = qFactGeo Q n`. -/
theorem schurHookProd_rowDiagram {R : Type*} [CommRing R] (Q : R) (n : ℕ) :
    schurHookProd Q (rowDiagram n) = qFactGeo Q n := by
  unfold schurHookProd rowDiagram qFactGeo
  simp only [Finset.prod_product, Finset.prod_singleton]
  have hcongr :
      ∏ j ∈ range n, qIntGeo Q (hook (rowDiagram n) (0, j)) =
        ∏ j ∈ range n, qIntGeo Q (n - j) :=
    Finset.prod_congr rfl fun j hj => by rw [hook_rowDiagram_of_lt (Finset.mem_range.mp hj)]
  change (∏ j ∈ range n, qIntGeo Q (hook (rowDiagram n) (0, j))) = _
  rw [hcongr, ← Finset.prod_range_reflect]
  exact Finset.prod_congr rfl fun k hk => by
    have hklt : k < n := Finset.mem_range.mp hk
    rw [show n - (n - 1 - k) = k + 1 by omega]

theorem schurLaurent_rowDiagram {R : Type*} [CommRing R] (Q : Rˣ) (n : ℕ) :
    schurLaurent Q (rowDiagram n) = qFactGeo (Q : R) n := by
  simp [schurLaurent, schurHookProd_rowDiagram]

/-- `numStandardYoungTableaux (rowDiagram n) = 1` for every `n : ℕ`. -/
theorem numStandardYoungTableaux_rowDiagram (n : ℕ) :
    numStandardYoungTableaux (rowDiagram n) = 1 := by
  have h1 := numStandardYoungTableaux_mul_schurLaurent_one (R := ℤ) (rowDiagram n)
  rw [schurLaurent_rowDiagram 1 n, rowDiagram_card, Units.val_one] at h1
  have hqf1 : qFactGeo (1 : ℤ) n = (n.factorial : ℤ) := by
    rw [qFactGeo_eq_poincare_sum]
    simp [Fintype.card_perm]
  rw [hqf1] at h1
  have hnat : numStandardYoungTableaux (rowDiagram n) * n.factorial = 1 * n.factorial := by
    exact_mod_cast h1.trans (one_mul _).symm
  exact Nat.mul_right_cancel (Nat.factorial_pos n) hnat

/-- **Single-Column Schur Element Equals `Q^{-n(n-1)/2} [n]_Q!` for All `n : ℕ`:** -/
theorem schurHookProd_colDiagram {R : Type*} [CommRing R] (Q : R) (n : ℕ) :
    schurHookProd Q (colDiagram n) = qFactGeo Q n := by
  unfold schurHookProd colDiagram qFactGeo
  simp only [Finset.prod_product, Finset.prod_singleton]
  have hcongr :
      ∏ i ∈ range n, qIntGeo Q (hook (colDiagram n) (i, 0)) =
        ∏ i ∈ range n, qIntGeo Q (n - i) :=
    Finset.prod_congr rfl fun i hi => by rw [hook_colDiagram_of_lt (Finset.mem_range.mp hi)]
  change (∏ i ∈ range n, qIntGeo Q (hook (colDiagram n) (i, 0))) = _
  rw [hcongr, ← Finset.prod_range_reflect]
  exact Finset.prod_congr rfl fun k hk => by
    have hklt : k < n := Finset.mem_range.mp hk
    rw [show n - (n - 1 - k) = k + 1 by omega]

theorem schurLaurent_colDiagram_cleared {R : Type*} [CommRing R] (Q : Rˣ) (n : ℕ) :
    (Q : R) ^ (n * (n - 1) / 2) * schurLaurent Q (colDiagram n) = qFactGeo (Q : R) n := by
  unfold schurLaurent
  rw [nPart_colDiagram, ← mul_assoc, ← mul_pow, Units.mul_inv, one_pow, one_mul,
    schurHookProd_colDiagram]

end HookBoundsAndExtremalDiagrams

/-! ## Section 3: All-`n` Burnside–Schur Product Divisibility, Zero Locus, & `H₂/H₃/H₄` Laws -/

section ProductFormulaAndZeroLocus

private lemma dvd_fintype_prod {ι M : Type*} [Fintype ι] [CommMonoid M] (f : ι → M) (i : ι) :
    f i ∣ ∏ j : ι, f j := by
  classical
  exact ⟨∏ j ∈ Finset.univ.erase i, f j,
    (Finset.mul_prod_erase Finset.univ f (Finset.mem_univ i)).symm⟩

/-- **All-`n` Divisibility (`[n]_Q! ∣ ∏_{|μ|=n} schurHookProd Q μ` over `[CommRing R]`):**
For every commutative ring `R` and every `n : ℕ`, the Poincaré `q`-factorial `qFactGeo Q n`
divides the product of `schurHookProd Q μ` over all Young diagrams of size `n`. -/
theorem qFactGeo_dvd_prod_schurHookProd {R : Type*} [CommRing R] (Q : R) (n : ℕ) :
    qFactGeo Q n ∣ ∏ μ : {μ : YoungDiagram // μ.cells.card = n}, schurHookProd Q μ.1 := by
  rw [← schurHookProd_rowDiagram Q n]
  exact dvd_fintype_prod
    (fun μ : {μ : YoungDiagram // μ.cells.card = n} => schurHookProd Q μ.1)
    ⟨rowDiagram n, rowDiagram_card n⟩

/-- **All-`n` Burnside/Wedderburn Divisibility (`[n]_Q! ∣ ∏_{|μ|=n} schurHookProd^{(f^μ)²}`):**
For every `[CommRing R]` and every `n : ℕ`, `qFactGeo Q n` divides the Gram-multiplicity-weighted
Schur hook product `∏_{|μ|=n} (schurHookProd Q μ)^{(f^μ)^2}`. -/
theorem qFactGeo_dvd_burnside_prod_schurHookProd {R : Type*} [CommRing R] (Q : R) (n : ℕ) :
    qFactGeo Q n ∣
      ∏ μ : {μ : YoungDiagram // μ.cells.card = n},
        schurHookProd Q μ.1 ^ (numStandardYoungTableaux μ.1 ^ 2) := by
  have heq :
      qFactGeo Q n =
        schurHookProd Q (rowDiagram n) ^ (numStandardYoungTableaux (rowDiagram n) ^ 2) := by
    rw [numStandardYoungTableaux_rowDiagram, one_pow, pow_one, schurHookProd_rowDiagram]
  rw [heq]
  exact dvd_fintype_prod
    (fun μ : {μ : YoungDiagram // μ.cells.card = n} =>
      schurHookProd Q μ.1 ^ (numStandardYoungTableaux μ.1 ^ 2))
    ⟨rowDiagram n, rowDiagram_card n⟩

/-- **All-`n` `B5d` Schur-Product ↔ `q`-Factorial Non-Vanishing Equivalence (`[CommRing R] [IsDomain R]`):**
Over every integral domain `R`, unit `Q : Rˣ`, and rank `n : ℕ`:
1. The Burnside/Gram-weighted product `∏_{|μ|=n} schurLaurent Q μ ^ (f^μ)^2` is non-zero
2. **iff** every diagram `|μ| = n` has `schurLaurent Q μ ≠ 0`
3. **iff** `[n]_Q! = qFactGeo (Q : R) n ≠ 0`
4. **iff** the Coxeter Poincaré polynomial `∑_{w ∈ S_n} Q^{ℓ(w)} ≠ 0`. -/
theorem burnside_prod_schurLaurent_ne_zero_iff
    {R : Type*} [CommRing R] [IsDomain R] (Q : Rˣ) (n : ℕ) :
    ((∏ μ : {μ : YoungDiagram // μ.cells.card = n},
        schurLaurent Q μ.1 ^ (numStandardYoungTableaux μ.1 ^ 2)) ≠ 0 ↔
      ∀ μ : {μ : YoungDiagram // μ.cells.card = n}, schurLaurent Q μ.1 ≠ 0) ∧
    ((∀ μ : {μ : YoungDiagram // μ.cells.card = n}, schurLaurent Q μ.1 ≠ 0) ↔
      qFactGeo (Q : R) n ≠ 0) ∧
    (qFactGeo (Q : R) n ≠ 0 ↔
      (∑ w : Equiv.Perm (Fin n), (Q : R) ^ coxeterLength w) ≠ 0) := by
  refine ⟨?_, ?_, ?_⟩
  · rw [Finset.prod_ne_zero_iff]
    constructor
    · intro h μ
      have hp := h μ (Finset.mem_univ μ)
      intro hz
      have hpos : 0 < numStandardYoungTableaux μ.1 ^ 2 :=
        pow_pos (numStandardYoungTableaux_pos μ.1) 2
      rw [hz, zero_pow hpos.ne'] at hp
      exact hp rfl
    · intro h μ _
      exact pow_ne_zero _ (h μ)
  · constructor
    · intro hall
      have hr := hall ⟨rowDiagram n, rowDiagram_card n⟩
      rwa [schurLaurent_rowDiagram] at hr
    · intro hqf μ
      unfold schurLaurent schurHookProd
      refine mul_ne_zero (Units.ne_zero (Q⁻¹ ^ nPart μ.1)) ?_
      rw [Finset.prod_ne_zero_iff]
      intro x hx
      obtain ⟨h1, hle⟩ := hook_bounds_of_mem_cells hx
      rw [μ.2] at hle
      have hmem : hook μ.1 x - 1 ∈ range n := Finset.mem_range.mpr (by omega)
      rw [qFactGeo, Finset.prod_ne_zero_iff] at hqf
      have hfac := hqf (hook μ.1 x - 1) hmem
      rwa [show hook μ.1 x - 1 + 1 = hook μ.1 x by omega] at hfac
  · rw [qFactGeo_eq_poincare_sum]

/-- Concrete Young diagrams of `H₂`, `H₃`, and `H₄` via `YoungDiagram.ofRowLens`. -/
def yd2 : YoungDiagram := ofRowLens [2] (by decide)
def yd11 : YoungDiagram := ofRowLens [1, 1] (by decide)
def yd3 : YoungDiagram := ofRowLens [3] (by decide)
def yd21 : YoungDiagram := ofRowLens [2, 1] (by decide)
def yd111 : YoungDiagram := ofRowLens [1, 1, 1] (by decide)
def yd4 : YoungDiagram := ofRowLens [4] (by decide)
def yd31 : YoungDiagram := ofRowLens [3, 1] (by decide)
def yd22 : YoungDiagram := ofRowLens [2, 2] (by decide)
def yd211 : YoungDiagram := ofRowLens [2, 1, 1] (by decide)
def yd1111 : YoungDiagram := ofRowLens [1, 1, 1, 1] (by decide)

private lemma schurHookProd_ofRowLens {R : Type*} [CommRing R] (Q : R) (l : List ℕ)
    (hl : List.Sorted (· ≥ ·) l) :
    schurHookProd Q (ofRowLens l hl) = ((QOU.Mass.hooks l).map (qIntGeo Q)).prod := by
  unfold schurHookProd
  exact (QOU.Mass.QHookDiagram.hooks_prod_eq (qIntGeo Q) l hl).symm

private lemma nPart_yd :
    nPart yd2 = 0 ∧ nPart yd11 = 1 ∧
    nPart yd3 = 0 ∧ nPart yd21 = 1 ∧ nPart yd111 = 3 ∧
    nPart yd4 = 0 ∧ nPart yd31 = 1 ∧ nPart yd22 = 2 ∧ nPart yd211 = 3 ∧ nPart yd1111 = 6 := by
  decide

/-- **Exact `H₂` (`n = 2`) Burnside–Schur Product Formula over `[CommRing R]`:**
`Q · (c_{(2)}(Q) · c_{(1,1)}(Q)) = ([2]_Q!)²`. -/
theorem schur_burnside_prod_n2 {R : Type*} [CommRing R] (Q : Rˣ) :
    (Q : R) * (schurLaurent Q yd2 * schurLaurent Q yd11) = qFactGeo (Q : R) 2 ^ 2 := by
  have hn := nPart_yd
  have hqi : (Q : R) * ((Q⁻¹ : Rˣ) : R) = 1 := Q.val_inv
  simp only [schurLaurent, yd2, yd11, schurHookProd_ofRowLens]
  rw [show nPart (ofRowLens [2] _) = 0 from hn.1,
    show nPart (ofRowLens [1, 1] _) = 1 from hn.2.1,
    QOU.Mass.hooks_two, QOU.Mass.hooks_one_one]
  simp only [List.map, List.prod_cons, List.prod_nil, qFactGeo, Finset.prod_range_succ,
    Finset.prod_range_zero, pow_zero, pow_one, one_mul, mul_one]
  have h1 : qIntGeo (Q : R) 1 = 1 := by simp [qIntGeo_def]
  rw [h1]
  linear_combination (qIntGeo (Q : R) 2 ^ 2) * hqi

/-- **Exact `H₃` (`n = 3`) Burnside–Schur Product Formula over `[CommRing R]`:**
`Q⁷ · (c_{(3)}(Q) · c_{(2,1)}(Q)⁴ · c_{(1³)}(Q)) = ([3]_Q!)² · [3]_Q⁴` (`= [2]_Q² · [3]_Q⁶`). -/
theorem schur_burnside_prod_n3 {R : Type*} [CommRing R] (Q : Rˣ) :
    (Q : R) ^ 7 * (schurLaurent Q yd3 * schurLaurent Q yd21 ^ 4 * schurLaurent Q yd111) =
      qFactGeo (Q : R) 3 ^ 2 * qIntGeo (Q : R) 3 ^ 4 := by
  have hn := nPart_yd
  have hq7 : (Q : R) ^ 7 * (((Q⁻¹ : Rˣ) : R) ^ 7) = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  simp only [schurLaurent, yd3, yd21, yd111, schurHookProd_ofRowLens]
  rw [show nPart (ofRowLens [3] _) = 0 from hn.2.2.1,
    show nPart (ofRowLens [2, 1] _) = 1 from hn.2.2.2.1,
    show nPart (ofRowLens [1, 1, 1] _) = 3 from hn.2.2.2.2.1,
    QOU.Mass.hooks_three, QOU.Mass.hooks_two_one, QOU.Mass.hooks_one_one_one]
  simp only [List.map, List.prod_cons, List.prod_nil, qFactGeo, Finset.prod_range_succ,
    Finset.prod_range_zero, one_mul, mul_one]
  have h1 : qIntGeo (Q : R) 1 = 1 := by simp [qIntGeo_def]
  rw [h1]
  linear_combination (qIntGeo (Q : R) 2 ^ 2 * qIntGeo (Q : R) 3 ^ 6) * hq7

/-- **Exact `H₄` (`n = 4`) Burnside–Schur Product Formula over `[CommRing R]`:**
`Q⁵⁰ · (c_{(4)} · c_{(3,1)}⁹ · c_{(2,2)}⁴ · c_{(2,1,1)}⁹ · c_{(1⁴)}) = ([4]_Q!)⁶ · [2]_Q²² · [4]_Q¹⁴`
(`= [2]_Q²⁸ · [3]_Q⁶ · [4]_Q²⁰`). -/
theorem schur_burnside_prod_n4 {R : Type*} [CommRing R] (Q : Rˣ) :
    (Q : R) ^ 50 *
        (schurLaurent Q yd4 * schurLaurent Q yd31 ^ 9 * schurLaurent Q yd22 ^ 4 *
          schurLaurent Q yd211 ^ 9 * schurLaurent Q yd1111) =
      qFactGeo (Q : R) 4 ^ 6 * qIntGeo (Q : R) 2 ^ 22 * qIntGeo (Q : R) 4 ^ 14 := by
  have hn := nPart_yd
  have hq50 : (Q : R) ^ 50 * (((Q⁻¹ : Rˣ) : R) ^ 50) = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  simp only [schurLaurent, yd4, yd31, yd22, yd211, yd1111, schurHookProd_ofRowLens]
  rw [show nPart (ofRowLens [4] _) = 0 from hn.2.2.2.2.2.1,
    show nPart (ofRowLens [3, 1] _) = 1 from hn.2.2.2.2.2.2.1,
    show nPart (ofRowLens [2, 2] _) = 2 from hn.2.2.2.2.2.2.2.1,
    show nPart (ofRowLens [2, 1, 1] _) = 3 from hn.2.2.2.2.2.2.2.2.1,
    show nPart (ofRowLens [1, 1, 1, 1] _) = 6 from hn.2.2.2.2.2.2.2.2.2,
    QOU.Mass.hooks_four, QOU.Mass.hooks_three_one, QOU.Mass.hooks_two_two,
    QOU.Mass.hooks_two_one_one, QOU.Mass.hooks_one_four]
  simp only [List.map, List.prod_cons, List.prod_nil, qFactGeo, Finset.prod_range_succ,
    Finset.prod_range_zero, one_mul, mul_one]
  have h1 : qIntGeo (Q : R) 1 = 1 := by simp [qIntGeo_def]
  rw [h1]
  linear_combination
    (qIntGeo (Q : R) 2 ^ 28 * qIntGeo (Q : R) 3 ^ 6 * qIntGeo (Q : R) 4 ^ 20) * hq50

end ProductFormulaAndZeroLocus

end QOU.Hecke.SchurElementQFactorialProduct
