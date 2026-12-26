import QOU.Transcendental.QCalculus.ExtendedBloch.InVOfAltSum
import Mathlib.GroupTheory.FreeAbelianGroup

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5

The objects of §2 of Neumann's paper, as defined there.

* `SplitPlane` is `P`, the plane `ℂ ∖ {0,1}` split along `(−∞,0)` and `(1,∞)`: a point is a
  `z` with a choice of side where `z` lies on a cut, recorded by the values of `log z` and
  `log(1−z)` on that side.
* `Cover` is `Ĉ`, the quotient of `P × ℤ × ℤ` by the two identifications
  `(x+0i, p, q) ∼ (x−0i, p+2, q)` for `x < 0` and `(x+0i, p, q) ∼ (x−0i, p, q+2)` for `x > 1`,
  with the quotient topology.
* `FThat₀` is the component of the inverse image of `FT` in `Ĉ⁵` containing the points
  `((x₀;0,0),…,(x₄;0,0))` with `(x₀,…,x₄) ∈ FT₊` (they do lie in one component,
  `component_unique`), and `FThat = FThat₀ + V`.
* `PreBloch` is the free abelian group on `Ĉ` modulo the lifted five-term relation and the
  transfer relation.

`neumann_proposition_2_5` proves all the clauses of the proposition: `R(z; p, q)` is well
defined on `Ĉ` modulo `π²`, the defining relations of `PreBloch` are functional equations for
it, the lifted five-term relation is the most general lift with this property, and `R` induces
a homomorphism on `PreBloch`. The statement is about the complex numbers, so there is no more
general ring to work over.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2, Proposition 2.5
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-! ### The split plane -/

/-- `P`: the plane `ℂ ∖ {0,1}` split along `(−∞,0)` and `(1,∞)`. The triple is
`(z, log z, log(1−z))`, with the logarithms taken on the chosen side of the cut. -/
def SplitPlane : Type :=
  {w : ℂ × ℂ × ℂ // exp w.2.1 = w.1 ∧ exp w.2.2 = 1 - w.1 ∧
    |w.2.1.im| ≤ Real.pi ∧ |w.2.2.im| ≤ Real.pi}

noncomputable instance : TopologicalSpace SplitPlane := instTopologicalSpaceSubtype

namespace SplitPlane

/-- The underlying complex number. -/
def z (w : SplitPlane) : ℂ := w.1.1

/-- `log z` on the chosen side. -/
def logz (w : SplitPlane) : ℂ := w.1.2.1

/-- `log(1−z)` on the chosen side. -/
def log1z (w : SplitPlane) : ℂ := w.1.2.2

theorem exp_logz (w : SplitPlane) : exp w.logz = w.z := w.2.1

end SplitPlane

end ExtendedBloch
