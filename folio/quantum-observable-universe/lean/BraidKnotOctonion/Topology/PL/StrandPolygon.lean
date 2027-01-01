/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.BraidClosure
import BraidKnotOctonion.Topology.PL.BraidClosureUnknot
import BraidKnotOctonion.Topology.PL.CornerPolygon
import BraidKnotOctonion.PLListPolygon

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# The polygon of a strand that a braid returns to its own place

A strand of a braid word of length `m` that ends where it began closes up, in the geometric
closure of `BraidKnotOctonion.Topology.PL.BraidClosure`, to a polygon with `2 m + 5` vertices:
`2 m` in the braid box and five on the closing rectangle.

* `strandPoly m a S`: the polygon, for box positions `S k` and rectangle level `a`.
* `strandPoly_seg_strip`, `strandPoly_seg_arc`: its edges in the box and on the rectangle.
* `strandPoly_pieceInjective`, `strandPoly_isSimple`: it is simple when the box part stays at
  height at most `-1` and `1 ≤ a`.
* `flat_rotate`: with a flat box part, the vertex list is four rectangle corners and a straight
  chain.
* `closureComp_eq_strandPoly`: the closure component of a fixed strand is such a polygon.

Finite vertex data and the order of `ℝ`; no limit, norm or topology. Extracted from the
`QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal` chain by the per-theorem
transcendental strangler (bean `qou-tnz4`). Names and namespace are unchanged. That the polygon is
unknotted uses a path of polygons and stays in that chain.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL
namespace GeomBraid

open Set

section strand

variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)

noncomputable def sVert (k : ℕ) : R3 :=
  if k < 2 * m then ![(k : ℝ) / 2, (S k).1, (S k).2]
  else ![(closureRect m a (k - 2 * m) 0).1, (closureRect m a (k - 2 * m) 0).2, 0]

noncomputable def sYZ (k : ℕ) : ℝ × ℝ := if k < 2 * m then S k else (-a, 0)

noncomputable def strandPoly : Polygon ℝ R3 := polyOf ℝ (N := 2 * m + 2) fun i => sVert m a S i

lemma strandPoly_n : (strandPoly m a S).n = 2 * m + 4 := rfl

lemma strandPoly_v (i : Fin ((strandPoly m a S).n + 1)) :
    (strandPoly m a S).v i = sVert m a S i := rfl

variable {m a S}

lemma strandPoly_lt (i : Fin ((strandPoly m a S).n + 1)) : i.val < 2 * m + 5 := i.isLt

lemma strandPoly_seg_strip (i : Fin ((strandPoly m a S).n + 1)) (hi : i.val < 2 * m) (u : ℝ) :
    (strandPoly m a S).seg i u = ![((i : ℕ) + u) / 2,
      (1 - u) * (S i).1 + u * (sYZ m a S (i + 1)).1,
      (1 - u) * (S i).2 + u * (sYZ m a S (i + 1)).2] := by
  have hn : ((strandPoly m a S).next i).val = i.val + 1 := by
    rw [Polygon.next_val, if_neg (by show ¬ i.val = 2 * m + 4; omega)]
  simp only [Polygon.seg, strandPoly_v, hn]
  unfold sVert sYZ
  rw [if_pos hi]
  by_cases h1 : i.val + 1 < 2 * m
  · rw [if_pos h1, if_pos h1]
    ext j; (fin_cases j <;> simp); ring
  · rw [if_neg h1, if_neg h1]
    have e : i.val + 1 - 2 * m = 0 := by omega
    have e' : ((i.val : ℕ) : ℝ) + 1 = 2 * m := by exact_mod_cast (by omega : i.val + 1 = 2 * m)
    have hm' : (m : ℝ) = (((i.val : ℕ) : ℝ) + 1) / 2 := by linarith
    rw [e]
    ext j; (fin_cases j <;> simp [closureRect, hm']); ring

lemma sVert_zero (hS0 : S 0 = (-a, 0)) : sVert m a S 0 = ![0, -a, 0] := by
  unfold sVert
  split_ifs with h
  · rw [hS0]; ext j; fin_cases j <;> simp
  · have : m = 0 := by omega
    subst this
    ext j; fin_cases j <;> simp [closureRect]

lemma closureRect_one_eq {j : ℕ} (hj : j < 4) (m' : ℝ) :
    closureRect m' a j 1 = closureRect m' a (j + 1) 0 := by
  interval_cases j <;> simp only [closureRect] <;> ext <;> simp <;> ring

lemma closureRect_four_one (m' : ℝ) : closureRect m' a 4 1 = (m' - m', -a) := by
  simp only [closureRect]; ext <;> simp

lemma strandPoly_seg_arc (hS0 : S 0 = (-a, 0)) (i : Fin ((strandPoly m a S).n + 1))
    (hi : ¬ i.val < 2 * m) (u : ℝ) :
    (strandPoly m a S).seg i u = ![(closureRect m a (i - 2 * m) u).1,
      (closureRect m a (i - 2 * m) u).2, 0] := by
  have hi5 : i.val - 2 * m < 5 := by have := strandPoly_lt i; omega
  have hend : (strandPoly m a S).v ((strandPoly m a S).next i) =
      ![(closureRect m a (i - 2 * m) 1).1, (closureRect m a (i - 2 * m) 1).2, 0] := by
    rw [strandPoly_v, Polygon.next_val]
    split_ifs with h
    · change i.val = 2 * m + 4 at h
      have e : i.val - 2 * m = 4 := by omega
      rw [e, closureRect_four_one, sVert_zero hS0]
      ext j; fin_cases j <;> simp
    · change ¬ i.val = 2 * m + 4 at h
      have e : i.val + 1 - 2 * m = (i.val - 2 * m) + 1 := by omega
      unfold sVert
      rw [if_neg (by omega), e, closureRect_one_eq (by omega)]
  simp only [Polygon.seg, hend, strandPoly_v]
  unfold sVert
  rw [if_neg hi, closureRect_affine m a (i - 2 * m) u]
  ext j; fin_cases j <;> simp

theorem strandPoly_pieceInjective (ha : 1 ≤ a) (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) : (strandPoly m a S).PieceInjective := by
  have hy : ∀ k, (sYZ m a S k).1 ≤ -1 := fun k => by
    unfold sYZ; split_ifs with h
    · exact hSy k h
    · simp; linarith
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  have hlen : ∀ i : Fin ((strandPoly m a S).n + 1), i.val < 2 * m + 5 := strandPoly_lt
  intro i j u u' hu hu' h
  have stripY : ∀ (k : Fin ((strandPoly m a S).n + 1)) (hk : k.val < 2 * m) (v : ℝ),
      v ∈ Ico (0 : ℝ) 1 → (1 - v) * (S k).1 + v * (sYZ m a S (k + 1)).1 < 0 := by
    intro k hk v hv
    have h1 := hSy k hk
    have h2 := hy (k + 1)
    nlinarith [hv.1, hv.2]
  by_cases hi : i.val < 2 * m <;> by_cases hj : j.val < 2 * m
  · rw [strandPoly_seg_strip i hi, strandPoly_seg_strip j hj] at h
    have h0 := congrFun h 0
    simp only [Matrix.cons_val_zero] at h0
    obtain ⟨hij, rfl⟩ := nat_add_frac_inj (k := i.val) (k' := j.val) hu hu' (by linarith)
    exact ⟨Fin.ext hij, rfl⟩
  · exfalso
    rw [strandPoly_seg_strip i hi, strandPoly_seg_arc hS0 j hj] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    refine closureRect_not_strip (m := (m : ℝ)) (a := a) (j := j.val - 2 * m) hm
      (by linarith) (by have := hlen j; omega) hu' ⟨?_, ?_, ?_⟩
    · rw [← h0]; have := hu.1; positivity
    · rw [← h0]
      have : ((i.val : ℕ) : ℝ) + 1 ≤ 2 * m := by exact_mod_cast (by omega : i.val + 1 ≤ 2 * m)
      linarith [hu.2]
    · rw [← h1]; exact stripY i hi u hu
  · exfalso
    rw [strandPoly_seg_arc hS0 i hi, strandPoly_seg_strip j hj] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    refine closureRect_not_strip (m := (m : ℝ)) (a := a) (j := i.val - 2 * m) hm
      (by linarith) (by have := hlen i; omega) hu ⟨?_, ?_, ?_⟩
    · rw [h0]; have := hu'.1; positivity
    · rw [h0]
      have : ((j.val : ℕ) : ℝ) + 1 ≤ 2 * m := by exact_mod_cast (by omega : j.val + 1 ≤ 2 * m)
      linarith [hu'.2]
    · rw [h1]; exact stripY j hj u' hu'
  · rw [strandPoly_seg_arc hS0 i hi, strandPoly_seg_arc hS0 j hj] at h
    have h0 := congrFun h 0
    have h1 := congrFun h 1
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
    obtain ⟨-, hij, rfl⟩ := closureRect_injective hm (by linarith) (by linarith)
      (by have := hlen i; omega : i.val - 2 * m < 5) (by have := hlen j; omega) hu hu'
      (Prod.ext h0 h1)
    exact ⟨Fin.ext (by omega), rfl⟩

theorem strandPoly_isSimple (ha : 1 ≤ a) (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) : (strandPoly m a S).IsSimple :=
  (strandPoly m a S).isSimple_of_pieceInjective (strandPoly_pieceInjective ha hS0 hSy)

end strand

section reduce

noncomputable abbrev flatS (a : ℝ) : ℕ → ℝ × ℝ := flatSK a

noncomputable abbrev flatChain (a : ℝ) (j : ℕ) : R3 := flatChainK a j

lemma sVert_eq_sVertK (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ) (k : ℕ) :
    sVert m a S k = sVertK m a S k := by
  unfold sVert sVertK
  split_ifs with h
  · rfl
  · have hr : closureRect (m : ℝ) a (k - 2 * m) 0 = closureRectK (m : ℝ) a (k - 2 * m) 0 := by
      rcases (show k - 2 * m < 4 ∨ 4 ≤ k - 2 * m by omega) with hj | hj
      · interval_cases (k - 2 * m) <;> rfl
      · obtain ⟨d, hd⟩ : ∃ d, k - 2 * m = d + 4 := ⟨(k - 2 * m) - 4, by omega⟩
        rw [hd]; rfl
    rw [hr]

lemma flat_rotate (m : ℕ) (a : ℝ) :
    (List.ofFn (strandPoly m a (flatS a)).v).rotate (2 * m + 1) =
      [![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] ++
        List.ofFn fun j : Fin (2 * m + 1) => flatChain a j := by
  have hv : List.ofFn (strandPoly m a (flatS a)).v =
      List.ofFn (fun i : Fin (2 * m + 5) => sVertK m a (flatSK a) i) := by
    apply List.ext_getElem (by simp [strandPoly_n])
    intro i h1 h2
    simp [strandPoly_v, sVert_eq_sVertK]
  rw [hv]
  exact flat_rotateK m a

end reduce

section closure

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

noncomputable def passS (r : Fin n) (k : ℕ) : ℝ × ℝ :=
  stripYZ w (k / 2) (prefixPerm w (k / 2) r) (k % 2) 0

lemma passS_zero (r : Fin n) : passS w r 0 = (-lvl r, 0) := by
  simp only [passS, Nat.zero_div, Nat.zero_mod, prefixPerm, Equiv.Perm.coe_one, id]
  exact stripYZ_zero w 0 r 0

lemma passS_le (r : Fin n) (k : ℕ) : (passS w r k).1 ≤ -1 :=
  stripYZ_fst_le w _ _ _ ⟨le_rfl, one_pos⟩

lemma period_eq_one {r : Fin n} (hr : endPerm w r = r) : period w r = 1 :=
  Function.minimalPeriod_eq_one_iff_isFixedPt.2 hr

theorem closureComp_eq_strandPoly {r : Fin n} (hr : endPerm w r = r) :
    closureComp w r = strandPoly w.length (lvl r) (passS w r) := by
  have hK : (closureComp w r).n = 2 * w.length + 4 := by
    simp only [closureComp, period_eq_one w hr, one_mul, passLen]; omega
  refine Polygon.ext' hK fun i => ?_
  have hi : i.val < passLen w := by
    have h1 := i.isLt; have h2 : (closureComp w r).n + 1 = 2 * w.length + 5 := by omega
    unfold passLen; omega
  simp only [closureComp, compVerts, strandPoly_v, Fin.coe_cast, Nat.div_eq_of_lt hi,
    pow_zero, Equiv.Perm.coe_one, id, Nat.mod_eq_of_lt hi]
  unfold sVert
  split_ifs with h
  · rw [pt_strip w h]
    ext j; fin_cases j <;> simp [passS]
  · rw [pt_arc w h, hr]

end closure

end GeomBraid
end QOU.MathlibExt.PL
