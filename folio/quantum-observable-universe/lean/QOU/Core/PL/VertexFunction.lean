/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.ZMod.Defs
import Mathlib.Data.List.Rotate
import Mathlib.Data.List.OfFn
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel

/-!
# Vertex functions of a polygon: re-indexing and one-at-a-time moves

Moved to Core from `QOU/Transcendental/BraidKnotOctonion/PLMoveVertexNear.lean` and
`PLMoveVertexGlue.lean` (per-theorem strangler, bean qou-tnz4), under the same names. A vertex
function is `V : Fin (N + 3) → E` for any type `E`; nothing about `E` is used.

* `iA N`, the index before the last, and `iA_ne_last`.
* `midList V`, the interior vertices, with `ofFn_path` and `ofFn_split`.
* `rotFn V c i = V (i + c)`: its vertex list is a rotation (`ofFn_rotFn`), `-c` undoes it
  (`rotFn_rotFn_neg`), and updating the last vertex of `rotFn V (k + 1)` is updating vertex `k`
  of `V` (`update_rotFn`).
* `hybrid V x₀ k x`: vertices `i < k` at `x`, the rest at `x₀`; `hybrid_succ` moves one more.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Fin.CommRing

variable {E : Type*} {N : ℕ}

/-- Index of the vertex before the last, `a`. -/
def iA (N : ℕ) : Fin (N + 3) := (Fin.last (N + 1)).castSucc


lemma iA_ne_last : iA N ≠ Fin.last (N + 2) := by
  simp [iA, Fin.ext_iff]


/-- The interior vertices `V 1, …, V N` of the path `b = V 0, …, a = V (N + 1)`. -/
def midList (V : Fin (N + 3) → E) : List E :=
  List.ofFn fun k : Fin N => V k.succ.castSucc.castSucc

lemma ofFn_path (V : Fin (N + 3) → E) :
    List.ofFn (fun k : Fin (N + 2) => V k.castSucc) = V 0 :: (midList V ++ [V (iA N)]) := by
  rw [List.ofFn_succ_last, List.ofFn_succ]
  rfl

lemma ofFn_split (V : Fin (N + 3) → E) :
    List.ofFn V = V 0 :: (midList V ++ [V (iA N), V (Fin.last (N + 2))]) := by
  rw [List.ofFn_succ_last, ofFn_path]
  simp


/-- Re-indexing a vertex function: `rotFn V c i = V (i + c)`. -/
def rotFn (V : Fin (N + 3) → E) (c : Fin (N + 3)) : Fin (N + 3) → E := fun i => V (i + c)

lemma ofFn_rotFn (V : Fin (N + 3) → E) (c : Fin (N + 3)) :
    List.ofFn (rotFn V c) = (List.ofFn V).rotate c.val := by
  apply List.ext_getElem (by simp)
  intro i h1 h2
  simp only [List.getElem_ofFn, List.getElem_rotate, List.length_ofFn, rotFn]
  congr 1

lemma rotFn_rotFn_neg (V : Fin (N + 3) → E) (c : Fin (N + 3)) : rotFn (rotFn V c) (-c) = V := by
  funext i; simp [rotFn]

lemma last_eq_neg_one' : (Fin.last (N + 2) : Fin (N + 3)) = -1 :=
  eq_neg_of_add_eq_zero_left (Fin.last_add_one _)

lemma update_rotFn (V : Fin (N + 3) → E) (k : Fin (N + 3)) (w : E) :
    Function.update (rotFn V (k + 1)) (Fin.last (N + 2)) w =
      rotFn (Function.update V k w) (k + 1) := by
  funext i
  simp only [rotFn]
  by_cases hi : i = Fin.last (N + 2)
  · subst hi
    have : Fin.last (N + 2) + (k + 1) = k := by rw [last_eq_neg_one']; abel
    rw [Function.update_self, this, Function.update_self]
  · have : i + (k + 1) ≠ k := fun h => hi (by
      rw [last_eq_neg_one']; linear_combination (exp := 1) h)
    rw [Function.update_of_ne hi, Function.update_of_ne this]
    rfl


section Hybrid

variable {X : Type*} {x₀ : X}

/-- The configuration with vertices `i < k` at `x` and the others still at `x₀`. -/
def hybrid (V : X → Fin (N + 3) → E) (x₀ : X) (k : ℕ) (x : X) : Fin (N + 3) → E :=
  fun i => if i.val < k then V x i else V x₀ i

lemma hybrid_zero (V : X → Fin (N + 3) → E) (x : X) : hybrid V x₀ 0 x = V x₀ := by
  funext i; simp [hybrid]

lemma hybrid_full (V : X → Fin (N + 3) → E) (x : X) : hybrid V x₀ (N + 3) x = V x := by
  funext i; simp [hybrid, i.isLt]

lemma hybrid_base (V : X → Fin (N + 3) → E) (k : ℕ) : hybrid V x₀ k x₀ = V x₀ := by
  funext i; simp [hybrid]

lemma hybrid_succ (V : X → Fin (N + 3) → E) (x : X) (k : Fin (N + 3)) :
    hybrid V x₀ (k.val + 1) x = Function.update (hybrid V x₀ k.val x) k (V x k) := by
  funext i
  by_cases hi : i = k
  · subst hi; simp [hybrid]
  · rw [Function.update_of_ne hi]
    have : i.val ≠ k.val := fun h => hi (Fin.ext h)
    simp only [hybrid]
    congr 1
    exact propext ⟨fun h => by omega, fun h => by omega⟩


end Hybrid

end QOU.MathlibExt.PL
