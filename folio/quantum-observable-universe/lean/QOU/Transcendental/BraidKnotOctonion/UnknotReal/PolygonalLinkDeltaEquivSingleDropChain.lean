import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkDeltaEquivSingleRotateBy
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `UnknotReal`, step 9 of 13: `PolygonalLink.deltaEquiv_single_dropChain`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.deltaEquiv_single_dropChain
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

theorem PolygonalLink.deltaEquiv_single_dropChain (l : List E) (hl : 3 ≤ l.length) (f : ℕ → E) :
    ∀ (k : ℕ), (∀ j < k, f j ∈ segment ℝ (if j = 0 then l[l.length - 1]'(by omega) else f (j - 1))
      (l[0]'(by omega))) → ∀ (hs : (Polygon.ofList ℝ (l ++ List.ofFn fun j : Fin k => f j)
      (by simp; omega)).IsSimple), ∃ h : (Polygon.ofList ℝ l hl).IsSimple,
        DeltaEquiv (PolygonalLink.single _ hs) (PolygonalLink.single _ h) := by
  intro k
  induction k with
  | zero =>
    intro _ hs
    have e : l ++ List.ofFn (fun j : Fin 0 => f j) = l := by simp
    refine ⟨(Polygon.ofList_congr (𝕜 := ℝ) _ e) ▸ hs, ?_⟩
    rw [PolygonalLink.single_congr (Polygon.ofList_congr _ e) hs]
    exact Relation.EqvGen.refl _
  | succ k ih =>
    intro hf hs
    have hlen : 3 ≤ (l ++ List.ofFn fun j : Fin k => f j).length := by simp; omega
    set M := Polygon.ofList ℝ (l ++ List.ofFn fun j : Fin k => f j) hlen
    have e : M.subdivideLast (f k) = Polygon.ofList ℝ (l ++ List.ofFn fun j : Fin (k + 1) => f j)
        (by simp; omega) := by
      have el : (l ++ List.ofFn fun j : Fin k => f j) ++ [f k] =
          l ++ List.ofFn fun j : Fin (k + 1) => f j := by
        rw [List.ofFn_succ', List.concat_eq_append, List.append_assoc]; simp
      rw [Polygon.ofList_subdivideLast]
      exact Polygon.ofList_congr _ el
    have hQ : (M.subdivideLast (f k)).IsSimple := e ▸ hs
    have hc : f k ∈ segment ℝ (M.v (Fin.last M.n)) (M.v 0) := by
      have h1 : M.v 0 = l[0]'(by omega) := by
        simp only [M, Polygon.ofList_v, Fin.val_zero]
        exact List.getElem_append_left _
      have h2 : M.v (Fin.last M.n) = if k = 0 then l[l.length - 1]'(by omega) else f (k - 1) := by
        simp only [M, Polygon.ofList_v, Fin.val_last, Polygon.ofList_n]
        split_ifs with hk
        · subst hk
          simp only [List.ofFn_zero, List.append_nil]
        · rw [List.getElem_append_right (by simp; omega)]
          simp only [List.getElem_ofFn, List.length_append, List.length_ofFn]
          congr 1; omega
      rw [h1, h2]; exact hf k (by omega)
    obtain ⟨hM, hd⟩ := PolygonalLink.deltaEquiv_single_dropCollinear M (f k) hQ hc
    obtain ⟨h, hd'⟩ := ih (fun j hj => hf j (by omega)) hM
    refine ⟨h, ?_⟩
    rw [← PolygonalLink.single_congr e hQ hs]
    exact Relation.EqvGen.trans _ _ _ hd hd'
end general
end QOU.MathlibExt.PL
