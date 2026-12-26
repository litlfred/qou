-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollAngular
import BraidKnotOctonion.Topology.PL.Braided

set_option autoImplicit false

/-!
# The closure of an angular closed braid is braided

Each edge of the closure of an angular closed braid runs from `Y⁻¹ (d, Z)` to `Y'⁻¹ (d', Z')`, with
`d, d'` consecutive directions. Its turn about the vertical axis is `(Y Y')⁻¹ det2 d d'`, which is
positive when the data are positive and consecutive directions turn positively.

## What is a THEOREM here

* `turn_angVert` — the turn of an edge of an angular closed braid.
* `passClosure_angVert_isBraided` — **the closure of an angular closed braid with positive data and
  positively turning directions is braided.**

Ring arithmetic and the order of `ℝ`. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GenBraid (repOf)

variable {n : ℕ} (M : ℕ) (σ : Equiv.Perm (Fin n)) (d : ℕ → ℝ × ℝ) (D : Fin n → ℕ → ℝ × ℝ)

lemma turn_angVert (p : Fin n) (k : ℕ) :
    turn (angVert d D p k) (passNext M σ (angVert d D) p k) =
      (D p k).1⁻¹ * (angDataNext M σ D p k).1⁻¹ * det2 (d k) (angDirNext M d k) := by
  rw [angVert_passNext]
  simp only [turn, angVert, det2, Matrix.cons_val_zero, Matrix.cons_val_one]
  ring

/-- **The closure of an angular closed braid with positive data and positively turning directions
is braided.** -/
theorem passClosure_angVert_isBraided (hM : 3 ≤ M) (h : PassInjective M σ (angVert d D))
    (hY : ∀ p k, k < M → 0 < (D p k).1) (hdet : ∀ k, k < M → 0 < det2 (d k) (angDirNext M d k)) :
    (passClosure M σ (angVert d D) hM h).IsBraided := by
  intro a
  intro j
  change 0 < turn ((passComp M σ (angVert d D) (repOf σ a)).v j)
    ((passComp M σ (angVert d D) (repOf σ a)).v ((passComp M σ (angVert d D) (repOf σ a)).next j))
  have e0 := passComp_seg M σ (angVert d D) hM (repOf σ a) j 0
  have e1 := passComp_seg M σ (angVert d D) hM (repOf σ a) j 1
  simp only [Polygon.seg, passPiece, sub_self, zero_smul, one_smul, add_zero, zero_add,
    sub_zero] at e0 e1
  rw [e0, e1, turn_angVert]
  have hk : j.val % M < M := Nat.mod_lt _ (by omega)
  set p := (σ ^ (j.val / M)) (repOf σ a)
  have h1 := hY p _ hk
  have h2 : 0 < (angDataNext M σ D p (j.val % M)).1 := by
    unfold angDataNext; split_ifs with h'
    · exact hY _ _ h'
    · exact hY _ _ (by omega)
  have h3 := hdet _ hk
  positivity

end QOU.MathlibExt.PL
