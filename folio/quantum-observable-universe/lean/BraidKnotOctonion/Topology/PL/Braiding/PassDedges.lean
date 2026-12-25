-- mathlib-contrib candidate
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.UnrollPassClosure
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem

set_option autoImplicit false

/-!
# The directed edges of a pass closure

The directed edges of the closure of a family of passes are exactly the pieces of the passes:
`(V p k, passNext M σ V p k)` for a strand `p` and `k < M`.

## What is a THEOREM here

* `passClosure_dedges` — the directed edges of a pass closure.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open GenBraid (period reps repOf)

variable {n : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (M : ℕ) (σ : Equiv.Perm (Fin n)) (V : Fin n → ℕ → E)

/-- **The directed edges of a pass closure are the pieces of the passes.** -/
theorem passClosure_dedges (hM : 3 ≤ M) (h : PassInjective M σ V) :
    (passClosure M σ V hM h).dedges = {e | ∃ p, ∃ k < M, e = (V p k, passNext M σ V p k)} := by
  have hseg : ∀ r (i : Fin ((passComp M σ V r).n + 1)),
      ((passComp M σ V r).v i, (passComp M σ V r).v ((passComp M σ V r).next i)) =
        (V ((σ ^ (i.val / M)) r) (i.val % M), passNext M σ V ((σ ^ (i.val / M)) r) (i.val % M)) :=
    fun r i => by
      have e0 := passComp_seg M σ V hM r i 0
      have e1 := passComp_seg M σ V hM r i 1
      simp only [Polygon.seg, passPiece, sub_self, zero_smul, one_smul, add_zero, zero_add,
        sub_zero] at e0 e1
      rw [e0, e1]
  ext e
  constructor
  · rintro ⟨a, i, rfl⟩
    exact ⟨_, _, Nat.mod_lt _ (by omega), hseg (repOf σ a) i⟩
  · rintro ⟨p, k, hk, rfl⟩
    obtain ⟨a, m, hm, rfl⟩ := exists_rep σ p
    have hN := passComp_N M σ V hM (repOf σ a)
    have hi : m * M + k < (passComp M σ V (repOf σ a)).n + 1 := by rw [hN]; nlinarith
    refine ⟨a, ⟨m * M + k, hi⟩, ?_⟩
    refine Eq.trans ?_ (hseg (repOf σ a) ⟨m * M + k, hi⟩).symm
    have e1 : (m * M + k) / M = m := by
      rw [Nat.mul_comm, Nat.mul_add_div (by omega), Nat.div_eq_of_lt hk, Nat.add_zero]
    have e2 : (m * M + k) % M = k := by
      rw [Nat.mul_comm, Nat.mul_add_mod, Nat.mod_eq_of_lt hk]
    simp only [e1, e2]

end QOU.MathlibExt.PL
