/-!
# QOU.Core.AdelicMassPlaces — the shape of a place-wise mass statement

Core only, no Mathlib.  No measured value enters.

The mass tower is a family of values `tr β` in a base ring `R`.  A place-wise
(adelic) statement needs, for each place `v`, a local evaluation `ev v : R → K v`
and a local absolute value `abs v : K v → M`.  The classical product formula
lives in a global field `F` (a number field, or `ℚ(q)`).  It reaches the mass
tower only if the local evaluations all factor through one **global point**
`g : R → F`.  This file records exactly that, and nothing more: the proof is
function composition.  The global point and the classical product formula are
**hypotheses**, never derived here.

Companion note: `docs/audits/2026-12-05-mass-tower-and-trace-formula-on-the-adeles.md`.
-/

set_option autoImplicit false

namespace QOU.Core.AdelicMassPlaces

universe u v w r

/-- Local data at each place of an index type `ι`: the local field `K i`, an
embedding-like map `emb i : F → K i` of a global field `F`, and a local absolute
value into a multiplicative target `M`. -/
structure PlaceFamily (ι : Type u) (F : Type v) (M : Type w) where
  K : ι → Type v
  emb : ∀ i, F → K i
  abs : ∀ i, K i → M

/-- The classical product formula for `F`, as a hypothesis: for each nonzero
global value there is a finite list of places outside which the local absolute
value is `one`, and the product over that list is `one`. -/
def ProductFormula {ι : Type u} {F : Type v} {M : Type w}
    (P : PlaceFamily ι F M) (zero : F) (one : M) (mul : M → M → M) : Prop :=
  ∀ x : F, x ≠ zero → ∃ S : List ι,
    (∀ i, i ∉ S → P.abs i (P.emb i x) = one) ∧
    (S.map (fun i => P.abs i (P.emb i x))).foldl mul one = one

/-- Local evaluations of a base ring `R` that all factor through one global
point `g : R → F`. -/
def localEval {ι : Type u} {F : Type v} {M : Type w} {R : Type r}
    (P : PlaceFamily ι F M) (g : R → F) (i : ι) (x : R) : P.K i :=
  P.emb i (g x)

/-- The mass of a value `x : R` at place `i`: the local absolute value of its
local image. -/
def localMass {ι : Type u} {F : Type v} {M : Type w} {R : Type r}
    (P : PlaceFamily ι F M) (g : R → F) (i : ι) (x : R) : M :=
  P.abs i (localEval P g i x)

/-- **Conditional on a global point and on the product formula of `F`:** every
nonzero image of a trace value has finitely many places of non-trivial local
mass, and the local masses multiply to `one`.  The two hypotheses `hg` (a global
point exists) and `hP` (the classical product formula) are the only inputs; they
are not proved here. -/
theorem product_formula_of_global_point
    {ι : Type u} {F : Type v} {M : Type w} {R : Type r}
    (P : PlaceFamily ι F M) (zero : F) (one : M) (mul : M → M → M)
    (hP : ProductFormula P zero one mul) (g : R → F) (x : R) (hx : g x ≠ zero) :
    ∃ S : List ι,
      (∀ i, i ∉ S → localMass P g i x = one) ∧
      (S.map (fun i => localMass P g i x)).foldl mul one = one :=
  hP (g x) hx

end QOU.Core.AdelicMassPlaces

