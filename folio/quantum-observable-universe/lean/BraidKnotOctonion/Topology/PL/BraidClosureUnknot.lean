-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.BraidClosure
import BraidKnotOctonion.Topology.PL.Unknot

set_option autoImplicit false

/-!
# A strand fixed by a braid closes to an unknot

If the permutation of a braid word fixes the strand position `r`, the component of the geometric
braid closure through `r` is a single pass: it runs once through the strip and once round the
closing arc. This file shows that this component is Δ-equivalent to `unknot`.

The proof forgets the other strands. The one-pass component is a *strand polygon*: a path over
the strip `0 ≤ x ≤ m` whose `y`-coordinate stays `≤ -1`, closed by the rectangle arc at level `a`.
Every strand polygon is simple (the `x`-coordinate reads off the strip piece, and the arc lies
outside the strip). Sliding the strip vertices straight down to the line `y = -a, z = 0` keeps it
a strand polygon, so it is a Δ-equivalence. The flat polygon is the rectangle with `2m + 1`
collinear vertices on its bottom edge; deleting them leaves a rectangle, which is the unknot.

## What is a DEFINITION here

* `GeomBraid.sVert m a S k`, `GeomBraid.strandPoly m a S` — the strand polygon with strip
  vertices `(k / 2, S k)` and closing arc at level `a`.

## What is a THEOREM here

* `GeomBraid.strandPoly_isSimple` — strand polygons are simple.
* `GeomBraid.strandPoly_deltaEquiv_unknot` — a strand polygon is the unknot.
* `GeomBraid.closureComp_eq_strandPoly` — a fixed strand's component is a strand polygon.
* `GeomBraid.closureComp_deltaEquiv_unknot` — **a fixed strand closes to an unknot.**
-/

namespace QOU.MathlibExt.PL

namespace GeomBraid

open Set

section strand

variable (m : ℕ) (a : ℝ) (S : ℕ → ℝ × ℝ)

/-- Vertex `k` of the strand polygon: `(k / 2, S k)` on the strip, then the corners of the closing
arc. -/
noncomputable def sVert (k : ℕ) : R3 :=
  if k < 2 * m then ![(k : ℝ) / 2, (S k).1, (S k).2]
  else ![(closureRect m a (k - 2 * m) 0).1, (closureRect m a (k - 2 * m) 0).2, 0]

/-- The `(y, z)` coordinates at strip vertex `k`, with the end of the strip at `(-a, 0)`. -/
noncomputable def sYZ (k : ℕ) : ℝ × ℝ := if k < 2 * m then S k else (-a, 0)

/-- **The strand polygon.** -/
noncomputable def strandPoly : Polygon R3 := polyOf (N := 2 * m + 2) fun i => sVert m a S i

lemma strandPoly_n : (strandPoly m a S).n = 2 * m + 4 := rfl

lemma strandPoly_v (i : Fin ((strandPoly m a S).n + 1)) :
    (strandPoly m a S).v i = sVert m a S i := rfl

variable {m a S}

lemma strandPoly_lt (i : Fin ((strandPoly m a S).n + 1)) : i.val < 2 * m + 5 := i.isLt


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

/-- A strip piece. -/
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
    ext j; fin_cases j <;> simp <;> ring
  · rw [if_neg h1, if_neg h1]
    have e : i.val + 1 - 2 * m = 0 := by omega
    have e' : ((i.val : ℕ) : ℝ) + 1 = 2 * m := by exact_mod_cast (by omega : i.val + 1 = 2 * m)
    have hm' : (m : ℝ) = (((i.val : ℕ) : ℝ) + 1) / 2 := by linarith
    rw [e]
    ext j; fin_cases j <;> simp [closureRect, hm'] <;> ring

/-- An arc piece. -/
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

/-- **Strand polygons are simple.** -/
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

variable {m : ℕ} {a : ℝ}

/-- A point between two others on a line parallel to the `x`-axis lies on their segment. -/
lemma mem_segment_of_x {p q r : R3} (h1 : p 1 = q 1) (h1' : r 1 = q 1) (h2 : p 2 = q 2)
    (h2' : r 2 = q 2) (hpq : p 0 ≤ q 0) (hqr : q 0 ≤ r 0) (hpr : p 0 < r 0) :
    q ∈ segment ℝ p r := by
  rw [segment_eq_image']
  have hd : 0 < r 0 - p 0 := by linarith
  refine ⟨(q 0 - p 0) / (r 0 - p 0), ⟨div_nonneg (by linarith) hd.le,
    (div_le_one hd).2 (by linarith)⟩, ?_⟩
  ext i; fin_cases i
  · simp only [Fin.zero_eta, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    field_simp; ring
  · simp [h1, h1']
  · simp [h2, h2']

/-- The flat strand polygon: every strip vertex on the line `y = -a, z = 0`. -/
noncomputable def flatS (a : ℝ) : ℕ → ℝ × ℝ := fun _ => (-a, 0)

/-- The bottom-edge vertices of the flat strand polygon. -/
noncomputable def flatChain (a : ℝ) (j : ℕ) : R3 := ![(j : ℝ) / 2, -a, 0]

lemma flat_rotate (m : ℕ) (a : ℝ) :
    (List.ofFn (strandPoly m a (flatS a)).v).rotate (2 * m + 1) =
      [![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] ++
        List.ofFn fun j : Fin (2 * m + 1) => flatChain a j := by
  apply List.ext_getElem (by simp [strandPoly_n])
  intro i h1 h2
  rw [List.getElem_rotate, List.getElem_ofFn]
  simp only [List.length_ofFn, strandPoly_n] at h1 ⊢
  simp only [strandPoly_v]
  by_cases hi : i < 4
  · rw [List.getElem_append_left (by simpa using hi)]
    have hmod : (i + (2 * m + 1)) % (2 * m + 4 + 1) = i + (2 * m + 1) :=
      Nat.mod_eq_of_lt (by omega)
    simp only [hmod]
    unfold sVert
    rw [if_neg (by omega), show i + (2 * m + 1) - 2 * m = i + 1 by omega]
    interval_cases i <;> (ext j; fin_cases j <;> simp [closureRect])
  · obtain ⟨j, rfl⟩ : ∃ j, i = j + 4 := ⟨i - 4, by omega⟩
    rw [List.getElem_append_right (by simp)]
    simp only [List.length_cons, List.length_nil, Nat.reduceAdd, Nat.add_sub_cancel,
      List.getElem_ofFn]
    have hmod : (j + 4 + (2 * m + 1)) % (2 * m + 4 + 1) = j := by
      rw [show j + 4 + (2 * m + 1) = j + (2 * m + 4 + 1) by omega, Nat.add_mod_right,
        Nat.mod_eq_of_lt (by simp at h2; omega)]
    simp only [hmod]
    unfold sVert flatChain flatS
    split_ifs with hj
    · rfl
    · have : j = 2 * m := by simp at h2; omega
      subst this
      ext k; fin_cases k <;> simp [closureRect]

/-- **A strand polygon is the unknot.** -/
theorem strandPoly_deltaEquiv_unknot (ha : 1 ≤ a) {S : ℕ → ℝ × ℝ} (hS0 : S 0 = (-a, 0))
    (hSy : ∀ k < 2 * m, (S k).1 ≤ -1) :
    DeltaEquiv (PolygonalLink.single _ (strandPoly_isSimple ha hS0 hSy)) unknot := by
  -- slide the strip down to the line `y = -a, z = 0`
  let St : unitInterval → ℕ → ℝ × ℝ := fun t k => (1 - (t : ℝ)) • S k + (t : ℝ) • (-a, 0)
  have hSt0 : ∀ t, St t 0 = (-a, 0) := fun t => by
    simp only [St, hS0]; ext <;> simp <;> ring
  have hSty : ∀ t, ∀ k < 2 * m, (St t k).1 ≤ -1 := fun t k hk => by
    obtain ⟨h0, h1⟩ := t.2
    have := hSy k hk
    simp only [St, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    nlinarith
  let V : unitInterval → Fin (2 * m + 2 + 3) → R3 := fun t i => sVert m a (St t) i
  have hV : Continuous V := by
    refine continuous_pi fun i => ?_
    simp only [V, sVert]
    split_ifs
    · refine continuous_pi fun j => ?_
      fin_cases j <;> simp [St] <;> fun_prop
    · exact continuous_const
  have hs : ∀ t, (polyOf (V t)).IsSimple := fun t => strandPoly_isSimple ha (hSt0 t) (hSty t)
  have hp := single_deltaEquiv_of_path V hV hs 0 1
  have e0 : polyOf (V 0) = strandPoly m a S := by
    show strandPoly m a (St 0) = strandPoly m a S
    congr 1; funext k; simp [St]
  have e1 : polyOf (V 1) = strandPoly m a (flatS a) := by
    show strandPoly m a (St 1) = strandPoly m a (flatS a)
    congr 1; funext k; simp [St, flatS]
  rw [PolygonalLink.single_congr e0 (hs 0) (strandPoly_isSimple ha hS0 hSy)] at hp
  have hF : (strandPoly m a (flatS a)).IsSimple := e1 ▸ hs 1
  rw [PolygonalLink.single_congr e1 (hs 1) hF] at hp
  -- re-index so that the bottom-edge vertices come last
  have hrot := PolygonalLink.deltaEquiv_single_rotateBy _ hF (2 * m + 1)
  have er : (strandPoly m a (flatS a)).rotateBy (2 * m + 1) =
      Polygon.ofList ([![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] ++
        List.ofFn fun j : Fin (2 * m + 1) => flatChain a j) (by simp) := by
    have := Polygon.ofList_rotateBy (List.ofFn (strandPoly m a (flatS a)).v)
      (by simp [strandPoly_n]) (2 * m + 1)
    rw [Polygon.ofList_ofFn] at this
    rw [this]
    exact Polygon.ofList_congr _ (flat_rotate m a)
  have hR : (Polygon.ofList ([![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0],
      ![-a, -a, 0]] ++ List.ofFn fun j : Fin (2 * m + 1) => flatChain a j) (by simp)).IsSimple :=
    er ▸ (strandPoly m a (flatS a)).isSimple_rotateBy hF (2 * m + 1)
  rw [PolygonalLink.single_congr er _ hR] at hrot
  -- delete the bottom-edge vertices
  obtain ⟨hQ, hdrop⟩ := PolygonalLink.deltaEquiv_single_dropChain
    [![(m : ℝ) + a, -a, 0], ![(m : ℝ) + a, a, 0], ![-a, a, 0], ![-a, -a, 0]] (by simp)
    (flatChain a) (2 * m + 1) (fun j hj => by
      have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg _
      have hjr : (j : ℝ) ≤ 2 * m := by exact_mod_cast (by omega : j ≤ 2 * m)
      split_ifs with h0
      · subst h0
        apply mem_segment_of_x <;> simp [flatChain] <;> linarith
      · have hj1 : ((j - 1 : ℕ) : ℝ) = j - 1 := by
          rw [Nat.cast_sub (by omega)]; simp
        apply mem_segment_of_x <;> simp [flatChain, hj1] <;> linarith) hR
  -- the remaining rectangle is the unknot
  have hrect := rect_deltaEquiv_unknot (x0 := -a) (x1 := (m : ℝ) + a) (y0 := -a) (y1 := a)
    (by linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]) (by linarith) hQ
  exact Relation.EqvGen.trans _ _ _ hp (Relation.EqvGen.trans _ _ _ hrot
    (Relation.EqvGen.trans _ _ _ hdrop hrect))

end reduce

section closure

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

/-- The strip coordinates of the pass of the strand starting at `r`, at the piece vertices. -/
noncomputable def passS (r : Fin n) (k : ℕ) : ℝ × ℝ :=
  stripYZ w (k / 2) (prefixPerm w (k / 2) r) (k % 2) 0

lemma passS_zero (r : Fin n) : passS w r 0 = (-lvl r, 0) := by
  simp only [passS, Nat.zero_div, Nat.zero_mod, prefixPerm, Equiv.Perm.coe_one, id]
  exact stripYZ_zero w 0 r 0

lemma passS_le (r : Fin n) (k : ℕ) : (passS w r k).1 ≤ -1 :=
  stripYZ_fst_le w _ _ _ ⟨le_rfl, one_pos⟩

lemma period_eq_one {r : Fin n} (hr : endPerm w r = r) : period w r = 1 :=
  Function.minimalPeriod_eq_one_iff_isFixedPt.2 hr

/-- **A fixed strand's component is a strand polygon.** -/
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

/-- **A strand fixed by the braid closes to an unknot.** -/
theorem closureComp_deltaEquiv_unknot {r : Fin n} (hr : endPerm w r = r) :
    DeltaEquiv (PolygonalLink.single (closureComp w r)
      ((closureComp w r).isSimple_of_pieceInjective (closureComp_pieceInjective w r))) unknot := by
  have ha : 1 ≤ lvl r := one_le_lvl r
  rw [PolygonalLink.single_congr (closureComp_eq_strandPoly w hr) _
    (strandPoly_isSimple ha (passS_zero w r) fun k _ => passS_le w r k)]
  exact strandPoly_deltaEquiv_unknot ha (passS_zero w r) fun k _ => passS_le w r k

/-- **In the geometric closure, the component of a fixed strand is unknotted.** -/
theorem closureLink_comp_deltaEquiv_unknot (c : Fin (reps w).card)
    (hr : endPerm w (repOf w c) = repOf w c) :
    DeltaEquiv (PolygonalLink.single ((closureLink w).comp c) ((closureLink w).simple c))
      unknot :=
  closureComp_deltaEquiv_unknot w hr

end closure

end GeomBraid

end QOU.MathlibExt.PL
