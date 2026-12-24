import Mathlib.NumberTheory.Padics.RingHoms

/-!
# The natural numbers inside `ℤ_p`: density and the induced uniform structure

Moved from `QOU.Transcendental.Zeta.PadicZetaKummer` (strangler paydown, Hasse and p-adic
family). These three statements use no analytic step: `ℕ` is dense in `ℤ_p`, and `ℕ` carrying
the `p`-adic pseudometric pulled back along `ℕ → ℤ_p` embeds uniformly. The statements and
proofs are unchanged; only their home changed.

* `natPts p`: the points of `ℤ_p` named by a natural number.
* `dense_natPts`: they are dense.
* `NatP p`: `ℕ` with the `p`-adic pseudometric pulled back along `ℕ → ℤ_p`.
* `natEmb p`: the inclusion `NatP p → ℤ_p`.
* `uniformInducing_val`: `natEmb p` is a uniform inducing map.
* `denseRange_val`: `natEmb p` has dense range.

The completion by density (the non-archimedean step) stays in
`QOU.Transcendental.Zeta.PadicZetaKummer`.
-/

set_option autoImplicit false

namespace QOU.Core.PadicNatDensity

variable (p : ℕ) [hp : Fact p.Prime]

/-- The natural numbers inside `ℤ_p`. -/
def natPts : Set ℤ_[p] := Set.range (Nat.cast : ℕ → ℤ_[p])

lemma dense_natPts : Dense (natPts p) := PadicInt.denseRange_natCast

/-- `ℕ` carrying the `p`-adic pseudometric pulled back along `ℕ → ℤ_p`: the points of
`ℤ_p` that are named by a natural number, each carrying its name (no choice). -/
def NatP (_p : ℕ) : Type := ℕ

noncomputable instance : PseudoMetricSpace (NatP p) :=
  PseudoMetricSpace.induced (fun n : ℕ => (n : ℤ_[p])) inferInstance

/-- The inclusion `ℕ → ℤ_p`, on the named points. -/
noncomputable def natEmb : NatP p → ℤ_[p] := fun n : ℕ => (n : ℤ_[p])

variable {p}

lemma uniformInducing_val : IsUniformInducing (natEmb p) :=
  isUniformInducing_iff_uniformSpace.2 rfl

lemma denseRange_val : DenseRange (natEmb p) :=
  PadicInt.denseRange_natCast

end QOU.Core.PadicNatDensity
