-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.UnknotReal.UnknotEqSingle
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!

This file is split into a chain under `UnknotReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

Archimedean step: T3 tri_deltaEquiv_unknot
-/

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set

lemma tri_seg (A B C : R3) (i : Fin 3) (u : ℝ) :
    (tri A B C).seg i u = triSegR A B C i u := by
  fin_cases i <;> simp [Polygon.seg, tri, triSegR, Polygon.next] <;> module

theorem tri_pieceInjective {A B C : R3} (hd : det01 (B - A) (C - A) ≠ 0) :
    (tri A B C).PieceInjective := by
  intro i j u u' hu hu' h
  change Fin 3 at i j
  rw [tri_seg, tri_seg] at h
  exact triSegR_pieceInjective hd hu hu' h

theorem tri_isSimple {A B C : R3} (hd : det01 (B - A) (C - A) ≠ 0) : (tri A B C).IsSimple :=
  (tri A B C).isSimple_of_pieceInjective (tri_pieceInjective hd)

theorem tri_deltaEquiv_unknot {A B C : R3} (hd : 0 < det01 (B - A) (C - A))
    (htr : 0 ≤ (B - A) 0 + (C - A) 1) (hs : (tri A B C).IsSimple) :
    DeltaEquiv (PolygonalLink.single _ hs) unknot := by
  set e1 : R3 := ![1, 0, 0]
  set e2 : R3 := ![0, 1, 0]
  let V : unitInterval → Fin 3 → R3 := fun t =>
    ![(1 - (t : ℝ)) • A, (1 - (t : ℝ)) • B + (t : ℝ) • e1, (1 - (t : ℝ)) • C + (t : ℝ) • e2]
  have hV : Continuous V := by
    refine continuous_pi fun i => ?_
    fin_cases i <;> simp only [V, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val_zero,
      Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons] <;> fun_prop
  have hdet : ∀ t : unitInterval, det01 ((V t 1) - V t 0) ((V t 2) - V t 0) ≠ 0 :=
    fun t => ne_of_gt (tri_det_homotopy_pos hd htr t.2.1 t.2.2)
  have hsim : ∀ t, (polyOf ℝ (V t)).IsSimple := fun t => by
    have : polyOf ℝ (V t) = tri (V t 0) (V t 1) (V t 2) :=
      Polygon.ext' rfl fun i => by fin_cases i <;> rfl
    rw [this]; exact tri_isSimple (hdet t)
  have e0 : polyOf ℝ (V 0) = tri A B C :=
    Polygon.ext' rfl fun i => by fin_cases i <;> simp [V, tri, polyOf]
  have e1' : polyOf ℝ (V 1) = stdTriangle 0 :=
    Polygon.ext' rfl fun i => by
      fin_cases i <;> (ext j; fin_cases j <;> simp [V, polyOf, stdTriangle, e1, e2])
  have hp := single_deltaEquiv_of_path V hV hsim 0 1
  rw [PolygonalLink.single_congr e0 (hsim 0) hs,
    PolygonalLink.single_congr e1' (hsim 1) (stdTriangle_isSimple 0)] at hp
  exact hp
end QOU.MathlibExt.PL
  all_goals exact hm.symm
