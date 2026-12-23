/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.StabFamily
import QOU.Transcendental.BraidKnotOctonion.GenBraid.LiftedIsotopy

set_option autoImplicit false

/-!
# Lifting the new strand of a stabilised braid is an isotopy

`GenBraid.stabBraid w b t` (`QOU/BraidsAndKnots/GenBraid/StabFamily.lean`) is a family of
generic braids with lifted arcs whose positions and arc heights are affine in `t`, whose end
permutation does not change, and whose strands never meet. At `t = 0` it is the word picture of
the stabilised word `W = inclW w ++ [σ_k^±]`. So the braid isotopy theorem with moving arcs
(`GenBraidZ.deltaEquiv_of_isotopyZ`) gives that the closure of `W` is Δ-equivalent to the closure
of `stabBraid w b 1`, in which the new strand and its closing arc lie at height `-3 sg`.

## What is a THEOREM here

* `GenBraid.closureLink_stab_lift` — **the closure of `W` is Δ-equivalent to the closure of
  the lifted braid.**

Archimedean step: T3 closureLink_stab_lift
No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL


namespace GenBraid

open QOU.BraidKnot QOU.Knot.BraidClosure GeomBraid

variable {k : ℕ} (w : BraidWord (k + 1)) (b : Bool)

/-- **The closure of the stabilised word is Δ-equivalent to the closure of the lifted braid.** -/
theorem closureLink_stab_lift :
    DeltaEquiv (closureLink (stabW w b))
      ((stabBraid w b 1 ⟨zero_le_one, le_rfl⟩).genClosure (stabBraid_distinct w b _)) := by
  let B : unitInterval → GenBraidZ (k + 2) (2 * (stabW w b).length) :=
    fun t => stabBraid w b t.1 t.2
  have h := GenBraidZ.deltaEquiv_of_isotopyZ B (fun _ => continuous_const)
    (fun p j => by
      show Continuous fun t : unitInterval => stabPos w b t.1 p j.val
      unfold stabPos; fun_prop)
    (fun r => by
      show Continuous fun t : unitInterval => if r = nN then t.1 * hgt (k := k) b else 0
      split_ifs <;> fun_prop)
    (fun _ => rfl) (fun t => stabBraid_distinct w b t.2)
  rw [closureLink_eq_genClosure, ← genClosure_toZ _ (geomBraid_distinct _)]
  have e0 : (B 0).genClosure (stabBraid_distinct w b _) =
      (geomBraid (stabW w b)).toZ.genClosure (distinct_toZ _ (geomBraid_distinct _)) :=
    GenBraidZ.genClosure_congr (stabBraid_zero w b) _ _
  rw [← e0]
  exact h

end GenBraid

end QOU.MathlibExt.PL
