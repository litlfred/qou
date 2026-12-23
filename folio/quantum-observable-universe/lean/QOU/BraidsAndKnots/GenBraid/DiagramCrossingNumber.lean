/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.DiagramCrossings
import BraidKnotOctonion.Topology.PL.LinkDiagram.ShortEdges

set_option autoImplicit false

/-!
# Every regular diagram of a closed positive braid with a full twist

Let `β` be a positive braid with `ℓ` letters on `n + 1` strands that contains the full twist. Every regular projection of every
link of the type of the closure of `β` has at least `ℓ` double points (`length_le_doublePoints`). For the
torus link `T(n + 1, k)` with `k ≥ n + 1` these are at least `k n` (`torus_doublePoints`), and for `T(3, 5)`
at least `10` (`torus_three_five_doublePoints`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier PolygonalLink
open QOU.SchurWeyl.HomflyMFW

/-- **A regular diagram of the closure of a positive braid with a full twist has at least as many crossings as
the braid.** -/
theorem length_le_doublePoints {n : ℕ} (w a : List (Fin n))
    (ha : QOU.LinkCarrier.wordBraid (pos w) = QOU.LinkCarrier.wordBraid (pos a) * braidFullTwist n)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.IsRegularProj)
    (hw : (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w))) :
    L.doublePoints.Finite ∧ w.length ≤ L.doublePoints.ncard := by
  classical
  refine ⟨hL.finite_doublePoints, ?_⟩
  obtain ⟨M, h1, h2, hM⟩ := hL.exists_fine
  have hd : M.doublePoints = L.doublePoints := by unfold doublePoints; rw [h2]
  haveI : Fintype M.doublePoints := hM.reg.finite_doublePoints.fintype
  obtain ⟨D, ε, h, hf, hl⟩ := hM.exists_shadow
  have hMw : (⟦M⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos w)) :=
    (Quotient.sound h1 : (⟦L⟧ : LinkClass) = ⟦M⟧).symm.trans hw
  have hk : 0 < M.k := by
    have := card_braidLink_pos ⟨n, QOU.LinkCarrier.wordBraid (pos w)⟩
    rwa [← hMw, LinkClass.card_mk] at this
  haveI : Nonempty M.Vtx := ⟨⟨⟨0, hk⟩, 0⟩⟩
  rw [← hd, ← Nat.card_coe_set_eq, Nat.card_eq_fintype_card]
  exact length_le_card hf hl w a ha hMw

/-- **Torus links.** For `k ≥ n + 1` every regular diagram of `T(n + 1, k)` has at least `k n` crossings. -/
theorem torus_doublePoints {n k : ℕ} (hk : n + 1 ≤ k) {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.IsRegularProj)
    (hw : (⟦L⟧ : LinkClass) = braidLink n (QOU.LinkCarrier.wordBraid (pos (torusWord n k)))) :
    L.doublePoints.Finite ∧ k * n ≤ L.doublePoints.ncard := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [← torusWord_length]
  exact length_le_doublePoints _ _ (torusWord_fullTwist n j) hL hw

/-- **Every regular diagram of `T(3, 5)` has at least ten crossings.** -/
theorem torus_three_five_doublePoints {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.IsRegularProj)
    (hw : (⟦L⟧ : LinkClass) = braidLink 2 (QOU.LinkCarrier.wordBraid (pos (torusWord 2 5)))) :
    10 ≤ L.doublePoints.ncard := (torus_doublePoints (n := 2) (k := 5) (by norm_num) hL hw).2

end QOU.MathlibExt.PL.GeomBraid
