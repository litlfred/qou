/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.GenBraid.Closure
import BraidKnotOctonion.PLListPolygon

set_option autoImplicit false

/-!
# The closure of a braid word is the closure of a generic braid

The geometric closure `GeomBraid.closureLink w` of a braid word `w` (with `m` letters) draws
crossing `s` on the slab `s ≤ x ≤ s + 1`, with a middle vertex at `x = s + 1/2`. So it is the
closure of a generic geometric braid with `2m` strip pieces: breakpoint `j` at `x = j / 2`, and
the strand starting at `p` at breakpoint `j` at the `(y, z)` that `GeomBraid.stripYZ` gives at
the start of half-slot `j` (`geomBraid w`). Its end permutation is the strand permutation
`endPerm w`.

The two closures are not just Δ-equivalent: they are **the same polygonal link**
(`closureLink_eq_genClosure`). Both have one component per cycle of `endPerm w`, represented by
its least element, and the component through `r` has the same vertex list in both, the passes
of `r, π r, π² r, …` with `2m + 5` vertices each (`closureComp_eq`).

## What is a DEFINITION here

* `GeomBraid.geomBraid w : GenBraid n (2 * w.length)` — the braid word as a generic braid.

## What is a THEOREM here

* `GenBraid.distinct_of_Ico` — `Distinct` needs checking only on the half-open pieces: the end
  of a piece is the start of the next one, or a standard end point.
* `GeomBraid.geomBraid_lerpYZ`, `GeomBraid.geomBraid_pt` — the strands of `geomBraid w` are the
  strands of the word picture, piece by piece.
* `GeomBraid.geomBraid_distinct` — its strands never meet (from `stripYZ_injective`).
* `GeomBraid.closureLink_eq_genClosure` — **`closureLink w = genClosure (geomBraid w)`**.
* `GeomBraid.closureLink_deltaEquiv_genClosure` — in particular they are Δ-equivalent.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace GenBraid

variable {n K : ℕ} (B : GenBraid n K)

/-- **`Distinct` needs checking only on the half-open pieces.** The end of piece `j` is the start
of piece `j + 1`, or, for the last piece, the standard end point `(-lvl (perm p), 0)`, at which
distinct strands are distinct because `perm` is injective. -/
theorem distinct_of_Ico
    (h : ∀ (j : Fin K) (u : ℝ), u ∈ Ico (0 : ℝ) 1 → ∀ p p' : Fin n,
      B.lerpYZ p j u = B.lerpYZ p' j u → p = p') : B.Distinct := by
  intro j u hu p p' hpp
  rcases eq_or_lt_of_le hu.2 with rfl | hlt
  · rw [lerpYZ_one, lerpYZ_one] at hpp
    by_cases hj : j.val + 1 < K
    · have e : j.succ = (⟨j.val + 1, hj⟩ : Fin K).castSucc := Fin.ext rfl
      rw [e, ← lerpYZ_zero, ← lerpYZ_zero] at hpp
      exact h _ 0 ⟨le_rfl, zero_lt_one⟩ p p' hpp
    · have e : j.succ = Fin.last K := Fin.ext (by simp; omega)
      rw [e, B.pos_last, B.pos_last] at hpp
      have := congrArg Prod.fst hpp
      simp only [neg_inj] at this
      exact B.perm.injective (GeomBraid.lvl_injective this)
  · exact h j u ⟨hu.1, hlt⟩ p p' hpp

end GenBraid

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

variable {n : ℕ} (w : BraidWord n)

/-- The `(y, z)` at breakpoint `j` of the strand starting at `p`: the start of half-slot `j`. -/
noncomputable def wordPos (p : Fin n) (j : ℕ) : ℝ × ℝ :=
  stripYZ w (j / 2) (prefixPerm w (j / 2) p) (j % 2) 0

lemma wordPos_two_mul (p : Fin n) (s : ℕ) : wordPos w p (2 * s) = (-lvl (prefixPerm w s p), 0) := by
  have e1 : 2 * s / 2 = s := by omega
  have e2 : 2 * s % 2 = 0 := by omega
  simp [wordPos, e1, e2, stripYZ]

/-- **The braid word as a generic braid**: breakpoint `j` at `x = j / 2`, strand positions the
starts of the half-slots of the word picture, end permutation `endPerm w`. -/
noncomputable def geomBraid : GenBraid n (2 * w.length) where
  x j := (j.val : ℝ) / 2
  x_strictMono := fun a b h => by
    have : (a.val : ℝ) < b.val := by exact_mod_cast h
    simp only; linarith
  x_zero := by simp
  pos p j := wordPos w p j.val
  perm := endPerm w
  pos_zero p := by
    have := wordPos_two_mul w p 0
    simpa [prefixPerm] using this
  pos_last p := by
    have := wordPos_two_mul w p w.length
    simpa [endPerm] using this
  pos_fst_le p j := stripYZ_fst_le w _ _ _ ⟨le_rfl, zero_lt_one⟩

@[simp] lemma geomBraid_perm : (geomBraid w).perm = endPerm w := rfl

lemma geomBraid_x (j : Fin (2 * w.length + 1)) : (geomBraid w).x j = (j.val : ℝ) / 2 := rfl

lemma geomBraid_pos (p : Fin n) (j : Fin (2 * w.length + 1)) :
    (geomBraid w).pos p j = wordPos w p j.val := rfl

lemma geomBraid_xlerp (j : Fin (2 * w.length)) (u : ℝ) :
    (geomBraid w).xlerp j u = ((j.val : ℝ) + u) / 2 := by
  simp only [GenBraid.xlerp, geomBraid_x, Fin.coe_castSucc, Fin.val_succ]
  push_cast; ring

/-- The end of half-slot `k` is the start of half-slot `k + 1` (or the standard end point). -/
lemma stripYZ_one_eq_wordPos (p : Fin n) {k : ℕ} (hk : k < 2 * w.length) :
    stripYZ w (k / 2) (prefixPerm w (k / 2) p) (k % 2) 1 = wordPos w p (k + 1) := by
  have h := pt_one_succ w p (k := k) (by unfold passLen; omega)
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  rw [pt_strip w hk] at h1 h2
  simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
    at h1 h2
  by_cases hk1 : k + 1 < 2 * w.length
  · rw [pt_strip w hk1] at h1 h2
    simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
      at h1 h2
    exact Prod.ext h1 h2
  · rw [pt_arc w hk1] at h1 h2
    have e : k + 1 = 2 * w.length := by omega
    rw [e, wordPos_two_mul]
    simp only [Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons,
      e, Nat.sub_self, closureRect] at h1 h2
    exact Prod.ext h1 h2

/-- **The strands of `geomBraid w` are the strands of the word picture.** -/
lemma geomBraid_lerpYZ (p : Fin n) (j : Fin (2 * w.length)) (u : ℝ) :
    (geomBraid w).lerpYZ p j u = stripYZ w (j.val / 2) (prefixPerm w (j.val / 2) p) (j.val % 2) u := by
  rw [stripYZ_affine w _ _ _ u, stripYZ_one_eq_wordPos w p j.isLt]
  simp only [GenBraid.lerpYZ, geomBraid_pos, Fin.coe_castSucc, Fin.val_succ, wordPos]
  ext <;> simp

/-- **The pieces of the passes of `geomBraid w` are those of the word picture.** -/
lemma geomBraid_pt (p : Fin n) (k : ℕ) (u : ℝ) : (geomBraid w).pt p k u = pt w p k u := by
  by_cases hk : k < 2 * w.length
  · rw [GenBraid.pt_strip _ p hk, pt_strip w hk, geomBraid_xlerp, geomBraid_lerpYZ]
  · rw [GenBraid.pt_arc _ p hk, pt_arc w hk, geomBraid_x, geomBraid_perm]
    have e : ((Fin.last (2 * w.length)).val : ℝ) / 2 = w.length := by
      simp only [Fin.val_last]; push_cast; ring
    rw [e]

/-- **The strands of `geomBraid w` never meet.** -/
theorem geomBraid_distinct : (geomBraid w).Distinct := by
  refine GenBraid.distinct_of_Ico _ fun j u hu p p' h => ?_
  rw [geomBraid_lerpYZ, geomBraid_lerpYZ] at h
  have hs : j.val / 2 < w.length := by have := j.isLt; omega
  exact (prefixPerm w (j.val / 2)).injective
    (stripYZ_injective hs (Nat.mod_lt _ (by norm_num)) hu h)

/-- **The components agree**: the component through `r` of the word closure is the component
through `r` of the closure of `geomBraid w`. -/
theorem closureComp_eq (r : Fin n) :
    closureComp w r = (geomBraid w).comp (endPerm w) r := by
  have hd := period_pos w r
  refine Polygon.ext' ?_ fun i => ?_
  · show period w r * passLen w - 1 = GenBraid.vertN (2 * w.length) (endPerm w) r + 2
    have := GenBraid.vertN_add (K := 2 * w.length) (endPerm w) r
    have e : period w r = GenBraid.period (endPerm w) r := rfl
    rw [e]; unfold passLen; omega
  · show compVerts w r i.val = (geomBraid w).compVerts (endPerm w) r i.val
    simp only [compVerts, GenBraid.compVerts, geomBraid_pt]
    rfl

/-- **The closure of a braid word is the closure of its generic braid.** -/
theorem closureLink_eq_genClosure :
    closureLink w = (geomBraid w).genClosure (geomBraid_distinct w) := by
  show PolygonalLink.ofPieceInjective _ _ _ _ = PolygonalLink.ofPieceInjective _ _ _ _
  congr 1
  funext a
  exact closureComp_eq w _

theorem closureLink_deltaEquiv_genClosure :
    DeltaEquiv (closureLink w) ((geomBraid w).genClosure (geomBraid_distinct w)) := by
  rw [closureLink_eq_genClosure]; exact Relation.EqvGen.refl _

end GeomBraid

end QOU.MathlibExt.PL
