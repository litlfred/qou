import QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.MemSegmentOfX
import BraidKnotOctonion.Topology.PL.BraidClosure
import BraidKnotOctonion.Topology.PL.BraidClosureUnknot
import QOU.Transcendental.BraidKnotOctonion.UnknotReal.RectDeltaEquivUnknot
-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/

set_option autoImplicit false

/-!
# Euclidean-`ℝ³` unknottedness of a fixed braid strand (`BraidClosureUnknotReal`)

Specialises `BraidKnotOctonion.Topology.PL.BraidClosureUnknot` and `UnknotReal` to prove
`closureComp_deltaEquiv_unknot` and `closureLink_comp_deltaEquiv_unknot` in `ℝ³`.

The file is one link of a chain of 12 modules under `BraidClosureUnknotReal/` (one archimedean step per module, per the precedent of #15725); this one is step 6. Import `QOU.Transcendental.BraidKnotOctonion.BraidClosureUnknotReal.ClosureLinkCompDeltaEquivUnknot` for all of them.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
namespace GeomBraid
open Set
section strand
variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)
variable {m a S}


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


end strand

section reduce

variable {m : ℕ} {a : ℝ}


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

end closure
end GeomBraid
end QOU.MathlibExt.PL
