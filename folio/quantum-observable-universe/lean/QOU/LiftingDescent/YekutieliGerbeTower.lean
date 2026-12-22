/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.StackGerbeCentralExtensionTheorem417

/-!
# The lifting criterion for a tower of central extensions of gerbes

`prop:yekutieli-lifting` states that, in a tower of central extensions of gerbes with abelian
band, an object of level `n` lifts to level `n + 1` exactly when its obstruction class vanishes.
This file states that for every level of a tower, from Yekutieli's Theorem 4.17
(`MathlibExt.StackGerbeCentralExtensionTheorem417`).

Not formalised here: that the stacks of Hopf lifts of the brane tower are gerbes with the stated
band. The proposition assumes it.

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

universe w' w v u

namespace QOU.LiftingDescent

open CategoryTheory Opposite
open CentralExtension.CechGerbe
open MathlibExt.StackGerbeCentralExtensionTheorem417

variable {C : Type u} [Category.{v} C] {J : GrothendieckTopology C}
  {𝒜 : ℕ → Cᵒᵖ ⥤ GrpCat.{w}} [∀ n, IsCommPresheaf (𝒜 n)]

/-- **`prop:yekutieli-lifting`.** At each level `n` let `E n` be a central extension of gerbes
banded by `𝒜 n`, `j n` an object of the base gerbe, and `D n` local lifts of `j n` over a covering
family `U n` along which objects of the total gerbe glue and comparison isomorphisms lift.

* `j n` has a global lift if and only if the class of `D n` in `H² (U n) (𝒜 n)` is trivial.
* If the class at level `0` is non-trivial and non-triviality passes from each level to the next,
  then no `j n` lifts. -/
-- Ref: [yekutieli2010] Theorem 4.17
-- Ref: [leitner2026] lifting-and-descent/yekutieli-lifting
theorem yekutieli_gerbe_tower_lift_iff {I : ℕ → Type w'} {U : ∀ n, I n → C}
    (E : ∀ n, StackGerbeCentralExtension.{w', w, v, u} J (𝒜 n))
    (j : ∀ n, (E n).ObjG) (D : ∀ n, LocalLiftDatum (E n) (U n) (j n))
    (hU : ∀ n (T : C), Sieve.ofObjects (U n) T ∈ J T)
    (hDesc : ∀ n, (E n).StackEffectiveDescentOn (U n))
    (hLocal : ∀ n (i : (E n).ObjE) (φ : (E n).GlobalIsoG ((E n).mapObj i) (j n)) (k : I n),
      ∃ h : ((E n).IsoE i ((D n).locObj k)).obj (op (U n k)),
        (E n).mapIso.app (op (U n k)) h =
          (E n).compG (φ.app (U n k)) ((E n).invG ((D n).locIso k))) :
    (∀ n, (∃ i : (E n).ObjE, Nonempty ((E n).GlobalIsoG ((E n).mapObj i) (j n))) ↔
      (D n).obstructionClass = 1) ∧
    ((D 0).obstructionClass ≠ 1 →
      (∀ n, (D n).obstructionClass ≠ 1 → (D (n + 1)).obstructionClass ≠ 1) →
      ∀ n, ¬ ∃ i : (E n).ObjE, Nonempty ((E n).GlobalIsoG ((E n).mapObj i) (j n))) := by
  have key := fun n =>
    (D n).gerbeLiftExists_iff_obstructionClass_eq_one (hU n) (hDesc n) (hLocal n)
  refine ⟨key, fun h0 hstep n hlift => ?_⟩
  have hne : ∀ n, (D n).obstructionClass ≠ 1 := fun n => Nat.rec h0 hstep n
  exact hne n ((key n).1 hlift)

end QOU.LiftingDescent
