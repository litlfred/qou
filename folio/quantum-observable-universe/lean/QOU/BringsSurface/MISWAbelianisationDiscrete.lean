import QOU.BringsSurface.BringsSurfaceRoot

/-!
# Abelianisation of ordered products along one line

Let `P` be an additive monoid, `G` a monoid and `E` a homomorphism from `P` to `G`; the case in
view is `c ↦ exp (c H)`. An ordered product of factors `E c` is `E` of the sum of the `c`. So the
class `MISWAbelianisation` has an instance for ordered products at every level: no hypothesis and
no analysis enters. The limit is `QOU.Transcendental.BringsSurface.misw_abelianisation_path`.

## References
- [yekutieli2015] multiplicative integration as a limit of ordered products
- [leitner2026] brings-surface/mi-sw-abelianisation
-/

set_option autoImplicit false

namespace QOU.BringsSurface

variable {P G : Type*} [AddMonoid P] [Monoid G]

/-- An ordered product of values of a homomorphism is its value at the ordered sum. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
theorem orderedProd_eq (E : Multiplicative P →* G) (l : List P) :
    (l.map fun c => E (Multiplicative.ofAdd c)).prod = E (Multiplicative.ofAdd l.sum) := by
  induction l with
  | nil => simp
  | cons c l ih => simp [ih]

/-- **Abelianisation holds for ordered products.** At each level `n` take a finite list `a n` of
increments. The ordered product of the factors `E c` and the sum of the increments satisfy the
class `MISWAbelianisation`. -/
-- Ref: [leitner2026] brings-surface/mi-sw-abelianisation
instance miswAbelianisation_orderedProd (E : Multiplicative P →* G) (a : ℕ → List P) :
    MISWAbelianisation E (fun n => (a n).sum)
      (fun n => ((a n).map fun c => E (Multiplicative.ofAdd c)).prod) :=
  ⟨fun n => orderedProd_eq E (a n)⟩

end QOU.BringsSurface
