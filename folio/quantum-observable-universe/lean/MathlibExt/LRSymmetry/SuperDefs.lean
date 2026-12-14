import MathlibExt.LRSymmetry.Defs

/-!
# Super (hook) tableaux: shared definitions

A *super semistandard* filling with parity `ε : Fin N → Bool` (`false` = even,
`true` = odd) is weakly increasing along rows and down columns; an even letter
may repeat along a row but not down a column, an odd letter may repeat down a
column but not along a row. With every letter even this is `IsSSYT`; with every
letter odd it is the transpose of `IsSSYT`.

Ref: A. Berele, A. Regev, *Hook Young diagrams with applications to
combinatorics and to representations of Lie superalgebras*, Adv. Math. 64
(1987) 118–175; Macdonald (1995), I.5 Ex. 23.
-/

namespace LittlewoodRichardson

open Finset

variable {N : ℕ}

/-- Super semistandard with parity `ε`. -/
def IsSuper {nu la : YoungDiagram} (ε : Fin N → Bool) (T : Filling N nu la) : Prop :=
  (∀ c d : SkewCell nu la, c.1.1 = d.1.1 → c.1.2 < d.1.2 →
    T c ≤ T d ∧ (T c = T d → ε (T c) = false)) ∧
  (∀ c d : SkewCell nu la, c.1.2 = d.1.2 → c.1.1 < d.1.1 →
    T c ≤ T d ∧ (T c = T d → ε (T c) = true))

instance {nu la : YoungDiagram} (ε : Fin N → Bool) (T : Filling N nu la) :
    Decidable (IsSuper ε T) := by
  unfold IsSuper; infer_instance

/-- The sum of `f (wt T)` over super semistandard fillings of `ν / λ`. -/
def superSum {R : Type*} [AddCommMonoid R] (ε : Fin N → Bool) (nu la : YoungDiagram)
    (f : (Fin N → ℕ) → R) : R :=
  ∑ T ∈ (univ.filter fun T : Filling N nu la => IsSuper ε T), f (wt T)

/-- The two-block parities on `Fin (n + n)`: `blockEO` makes the first block even
    and the second odd; `blockOE` the reverse. -/
def blockEO (n : ℕ) (i : Fin (n + n)) : Bool := decide (n ≤ (i : ℕ))
def blockOE (n : ℕ) (i : Fin (n + n)) : Bool := decide ((i : ℕ) < n)

end LittlewoodRichardson
