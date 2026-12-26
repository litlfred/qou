/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.GenBraid.Closure

set_option autoImplicit false

/-!
# The empty link is the closure of the empty generic braid

A generic braid with no strands and one breakpoint has no cycles, so its closure has no
components. Any link with no components is therefore one relabelling away from it.

## What is a DEFINITION here

* `Bridge.emptyBraid` — the generic braid with no strands and no pieces.

## What is a THEOREM here

* `Bridge.emptyBraid_distinct` — its strands never meet (there are none).
* `Bridge.deltaEquiv_genClosure_empty` — **a link with no components is Δ-equivalent to the
  closure of the empty generic braid.**

Ring arithmetic and the order only. No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

namespace Bridge

/-- **The empty generic braid**: no strands, one breakpoint at `x = 0`. -/
def emptyBraid : GenBraid 0 0 where
  x := fun _ => 0
  x_strictMono := fun a b h => absurd h (by have := a.isLt; have := b.isLt; omega)
  x_zero := rfl
  pos := fun p => p.elim0
  perm := 1
  pos_zero := fun p => p.elim0
  pos_last := fun p => p.elim0
  pos_fst_le := fun p => p.elim0

lemma emptyBraid_distinct : emptyBraid.Distinct := fun j => j.elim0

lemma emptyBraid_k : (emptyBraid.genClosure emptyBraid_distinct).k = 0 := by
  rw [GenBraid.genClosure_k]
  exact Finset.card_eq_zero.2 (Finset.eq_empty_of_isEmpty _)

/-- **A link with no components is Δ-equivalent to the closure of the empty generic braid.** -/
theorem deltaEquiv_genClosure_empty (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hk : L.k = 0) :
    DeltaEquiv L (emptyBraid.genClosure emptyBraid_distinct) :=
  Relation.EqvGen.rel _ _ (Move.relabel _ _ (finCongr (hk.trans emptyBraid_k.symm)) (fun _ => 0)
    fun i => absurd i.isLt (by omega))

end Bridge

end QOU.MathlibExt.PL
