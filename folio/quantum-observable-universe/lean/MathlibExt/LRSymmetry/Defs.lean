import MathlibExt.LittlewoodRichardson
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# Littlewood–Richardson symmetry: shared definitions

Definitions for the proof of `c^ν_{λμ} = c^ν_{μλ}` for the combinatorial
coefficient `LittlewoodRichardson.lrCoeff`. The route is Stembridge's
sign-reversing involution (J. R. Stembridge, *A concise proof of the
Littlewood–Richardson rule*, Electron. J. Combin. **9** (2002) N5), run in the
row reading order that `lrCoeff` uses, together with the Bender–Knuth
involutions (E. A. Bender, D. E. Knuth, *Enumeration of plane partitions*,
J. Combin. Theory A **13** (1972) 40–54) and the branching of a tableau over a
two-block alphabet. No jeu de taquin is needed.

Everything here is counting with `ℕ` and signed counting with `ℤ`; no field is
used.

* `Filling n ν λ` — a filling of the skew shape `ν / λ` by `Fin n`.
* `IsSSYT T` — rows weakly increase, columns strictly increase.
* `wt T i` — the number of entries equal to `i`.
* `IsLattice T` — the reverse reading word (rows top to bottom, each row right
  to left) is a lattice word; identical in form to the fourth clause of
  `IsLRTableau`.
* `LRcount n ν λ β` — the number of LR tableaux of shape `ν / λ`, content `β`,
  with entries in `Fin n`.
* `eps γ η = Σ_{w ∈ S_n} sgn w · [γ = η ∘ w]` — the coefficient of `x^η` in the
  alternant `a_γ`, as a signed count.
* `shiftWt γ i = γ i + (n - 1 - i)` — adding the staircase `δ`.
* `rowVec β i = β.rowLen i` — a Young diagram as a weight vector.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ}

/-- Young diagrams have decidable equality (compare their cell sets). -/
instance instDecidableEqYoungDiagram : DecidableEq YoungDiagram := fun a b =>
  decidable_of_iff (a.cells = b.cells) ⟨fun h => YoungDiagram.ext h, fun h => h ▸ rfl⟩

/-- The cells of the skew shape `ν / λ`, as a type. -/
abbrev SkewCell (nu la : YoungDiagram) : Type := {c // c ∈ skewCells nu la}

/-- A filling of `ν / λ` with entries in `Fin n`. -/
abbrev Filling (n : ℕ) (nu la : YoungDiagram) : Type := SkewCell nu la → Fin n

/-- Semistandard: rows weakly increase, columns strictly increase. -/
def IsSSYT {nu la : YoungDiagram} (T : Filling n nu la) : Prop :=
  (∀ c d : SkewCell nu la, c.1.1 = d.1.1 → c.1.2 ≤ d.1.2 → T c ≤ T d) ∧
  (∀ c d : SkewCell nu la, c.1.2 = d.1.2 → c.1.1 < d.1.1 → T c < T d)

instance {nu la : YoungDiagram} (T : Filling n nu la) : Decidable (IsSSYT T) := by
  unfold IsSSYT; infer_instance

/-- The weight (content) of a filling. -/
def wt {nu la : YoungDiagram} (T : Filling n nu la) (i : Fin n) : ℕ :=
  (univ.filter fun c => T c = i).card

/-- The reverse reading word is a lattice word (same form as the fourth clause
    of `IsLRTableau`). -/
def IsLattice {nu la : YoungDiagram} (T : Filling n nu la) : Prop :=
  ∀ c : SkewCell nu la, ∀ i : Fin n,
    (univ.filter fun d : SkewCell nu la =>
        readLE d.1 c.1 ∧ (T d : ℕ) = (i : ℕ) + 1).card ≤
      (univ.filter fun d : SkewCell nu la =>
        readLE d.1 c.1 ∧ (T d : ℕ) = (i : ℕ)).card

instance {nu la : YoungDiagram} (T : Filling n nu la) : Decidable (IsLattice T) := by
  unfold IsLattice; infer_instance

/-- A Young diagram read as a weight vector of length `n`. -/
def rowVec (n : ℕ) (beta : YoungDiagram) (i : Fin n) : ℕ := beta.rowLen i

/-- Add the staircase `δ = (n-1, …, 1, 0)`. -/
def shiftWt (gamma : Fin n → ℕ) (i : Fin n) : ℕ := gamma i + (n - 1 - (i : ℕ))

/-- Number of LR tableaux of shape `ν / λ`, content `β`, entries in `Fin n`. -/
def LRcount (n : ℕ) (nu la beta : YoungDiagram) : ℕ :=
  (univ.filter fun T : Filling n nu la =>
    IsSSYT T ∧ IsLattice T ∧ wt T = rowVec n beta).card

/-- `eps γ η = Σ_{w ∈ S_n} sgn w · [γ = η ∘ w]`: the coefficient of `x^γ` in the
    alternant `a_η`, as a signed count. -/
def eps (gamma eta : Fin n → ℕ) : ℤ :=
  ∑ w : Equiv.Perm (Fin n), if gamma = eta ∘ w then ((Equiv.Perm.sign w : ℤˣ) : ℤ) else 0

/-- The sum of `f (wt T)` over semistandard fillings of `ν / λ`. -/
def ssytSum {R : Type*} [AddCommMonoid R] (n : ℕ) (nu la : YoungDiagram)
    (f : (Fin n → ℕ) → R) : R :=
  ∑ T ∈ (univ.filter fun T : Filling n nu la => IsSSYT T), f (wt T)

end LittlewoodRichardson
