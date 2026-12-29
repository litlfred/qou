-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Unknot
import Mathlib.Tactic.IntervalCases

set_option autoImplicit false

/-!
# Ordered-field strand-polygon geometry & collinear-chain rotation (`0` `ℝ` imports)

Extracts the `[Field K] [LinearOrder K] [IsStrictOrderedRing K]` algebraic and piecewise-linear
core of `BraidClosureUnknot` with `0` `ℝ` imports and `0` `noncomputable` definitions:

* `closureRectK`, `closureLevelK`, `closureRectK_injective`, `closureRectK_not_strip`
* `mem_segment_of_xK`: collinearity of `x`-axis-parallel points in `K³`
* `sVertK`, `flatSK`, `flatChainK`, `flat_rotateK`: cyclic re-indexing of the flat strand polygon
  separating the closing rectangle from the `2m + 1` collinear bottom-edge vertices.

(The Euclidean-`ℝ³` `strandPoly` / `DeltaEquiv` wrappers live in
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal`.)
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open Set

section OrderedFieldStrand

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Point at parameter `u` on side `j` of the closing arc at level `a` over `K`. -/
def closureRectK (m a : K) : ℕ → K → K × K
  | 0, u => (m + a * u, -a)
  | 1, u => (m + a, -a + 2 * a * u)
  | 2, u => (m + a - (m + 2 * a) * u, a)
  | 3, u => (-a, a - 2 * a * u)
  | _, u => (-a + a * u, -a)

/-- Reads the level off a point of a closing arc over `K`. -/
def closureLevelK (m : K) (z : K × K) : K := max (max (z.1 - m) (-z.1)) |z.2|

lemma closureLevelK_rect {m a : K} (hm : 0 ≤ m) (ha : 0 < a) {j : ℕ} (hj : j < 5) {u : K}
    (hu : u ∈ Ico (0 : K) 1) : closureLevelK m (closureRectK m a j u) = a := by
  obtain ⟨hu0, hu1⟩ := hu
  have h1 : 0 ≤ a * u := mul_nonneg ha.le hu0
  have h2 : a * u < a := by nlinarith
  have h3 : 0 ≤ (m + 2 * a) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * a) * u < m + 2 * a := by nlinarith
  interval_cases j <;>
    simp only [closureRectK, closureLevelK] <;>
    apply le_antisymm <;>
    simp only [max_le_iff, le_max_iff, abs_le, le_abs] <;>
    first
    | (refine ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩)
    | (right; first | (left; linarith) | (right; linarith))
    | (left; first | (left; linarith) | (right; linarith))

/-- Closing arcs at distinct levels are disjoint and half-open sides are injective over `K`. -/
theorem closureRectK_injective {m a a' : K} (hm : 0 ≤ m) (ha : 0 < a) (ha' : 0 < a')
    {j j' : ℕ} (hj : j < 5) (hj' : j' < 5) {u u' : K} (hu : u ∈ Ico (0 : K) 1)
    (hu' : u' ∈ Ico (0 : K) 1) (h : closureRectK m a j u = closureRectK m a' j' u') :
    a = a' ∧ j = j' ∧ u = u' := by
  have haa : a = a' := by
    have := congrArg (closureLevelK m) h
    rwa [closureLevelK_rect hm ha hj hu, closureLevelK_rect hm ha' hj' hu'] at this
  subst haa
  obtain ⟨hu0, hu1⟩ := hu
  obtain ⟨hu0', hu1'⟩ := hu'
  have h1 : 0 ≤ a * u := mul_nonneg ha.le hu0
  have h2 : a * u < a := by nlinarith
  have h1' : 0 ≤ a * u' := mul_nonneg ha.le hu0'
  have h2' : a * u' < a := by nlinarith
  have h3 : 0 ≤ (m + 2 * a) * u := mul_nonneg (by linarith) hu0
  have h4 : (m + 2 * a) * u < m + 2 * a := by nlinarith
  have h3' : 0 ≤ (m + 2 * a) * u' := mul_nonneg (by linarith) hu0'
  have h4' : (m + 2 * a) * u' < m + 2 * a := by nlinarith
  have h2a : (2 * a) ≠ 0 := by linarith
  have hne : (m + 2 * a) ≠ 0 := by linarith
  refine ⟨rfl, ?_⟩
  by_cases hjj : j = j'
  · subst hjj
    refine ⟨rfl, ?_⟩
    interval_cases j <;> simp only [closureRectK, Prod.mk.injEq] at h <;> obtain ⟨hx, hy⟩ := h
    · exact mul_left_cancel₀ ha.ne' (by linarith)
    · exact mul_left_cancel₀ h2a (by linarith)
    · exact mul_left_cancel₀ hne (by linarith)
    · exact mul_left_cancel₀ h2a (by linarith)
    · exact mul_left_cancel₀ ha.ne' (by linarith)
  · exfalso
    interval_cases j <;> interval_cases j' <;> try exact hjj rfl
    all_goals simp only [closureRectK, Prod.mk.injEq] at h; linarith [h.1, h.2]

/-- A point between two others on a line parallel to the `x`-axis in `K³` lies on `segment K p r`. -/
lemma mem_segment_of_xK {p q r : Fin 3 → K} (h1 : p 1 = q 1) (h1' : r 1 = q 1)
    (h2 : p 2 = q 2) (h2' : r 2 = q 2) (hpq : p 0 ≤ q 0) (hqr : q 0 ≤ r 0) (hpr : p 0 < r 0) :
    q ∈ segment K p r := by
  rw [segment_eq_image']
  have hd : 0 < r 0 - p 0 := by linarith
  refine ⟨(q 0 - p 0) / (r 0 - p 0), ⟨div_nonneg (by linarith) hd.le,
    (div_le_one hd).2 (by linarith)⟩, ?_⟩
  ext i; fin_cases i
  · simp only [Fin.zero_eta, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    rw [div_mul_cancel₀ _ hd.ne']; ring
  · simp [h1, h1']
  · simp [h2, h2']

/-- Vertex `k` of the strand polygon in `K³`. -/
def sVertK (m : ℕ) (a : K) (S : ℕ → K × K) (k : ℕ) : Fin 3 → K :=
  if k < 2 * m then ![(k : K) / 2, (S k).1, (S k).2]
  else ![(closureRectK (m : K) a (k - 2 * m) 0).1, (closureRectK (m : K) a (k - 2 * m) 0).2, 0]

/-- Flat strand coordinates `(-a, 0)` over `K`. -/
def flatSK (a : K) : ℕ → K × K := fun _ => (-a, 0)

/-- Bottom-edge collinear chain in `K³`. -/
def flatChainK (a : K) (j : ℕ) : Fin 3 → K := ![(j : K) / 2, -a, 0]

/-- Cyclic rotation of the flat strand vertex list separates the 4 rectangle corners from the
`2m + 1` bottom-edge vertices over any strict ordered field `K`. -/
theorem flat_rotateK (m : ℕ) (a : K) :
    (List.ofFn (fun i : Fin (2 * m + 5) => sVertK m a (flatSK a) i)).rotate (2 * m + 1) =
      [![(m : K) + a, -a, 0], ![(m : K) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] ++
        List.ofFn fun j : Fin (2 * m + 1) => flatChainK a j := by
  apply List.ext_getElem (by simp)
  intro i h1 h2
  rw [List.getElem_rotate, List.getElem_ofFn]
  simp only [List.length_ofFn] at h1 ⊢
  by_cases hi : i < 4
  · rw [List.getElem_append_left (by simpa using hi)]
    have hmod : (i + (2 * m + 1)) % (2 * m + 5) = i + (2 * m + 1) :=
      Nat.mod_eq_of_lt (by omega)
    simp only [hmod]
    unfold sVertK
    rw [if_neg (by omega), show i + (2 * m + 1) - 2 * m = i + 1 by omega]
    interval_cases i <;> (ext j; fin_cases j <;> simp [closureRectK])
  · obtain ⟨j, rfl⟩ : ∃ j, i = j + 4 := ⟨i - 4, by omega⟩
    rw [List.getElem_append_right (by simp)]
    simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Nat.add_sub_cancel,
      List.getElem_ofFn]
    have hmod : (j + 4 + (2 * m + 1)) % (2 * m + 5) = j := by
      rw [show j + 4 + (2 * m + 1) = j + (2 * m + 5) by omega, Nat.add_mod_right,
        Nat.mod_eq_of_lt (by simp at h2; omega)]
    simp only [hmod]
    unfold sVertK flatChainK flatSK
    split_ifs with hj
    · rfl
    · have : j = 2 * m := by simp at h2; omega
      subst this
      ext k; fin_cases k <;> simp [closureRectK]

end OrderedFieldStrand

end GeomBraid

end QOU.MathlibExt.PL
