import BraidKnotOctonion.MurphyBasis
import BraidKnotOctonion.Sl3AltIwahori
import HeckeTemperleyLieb.HeckeTypeAPresentationEquiv

/-!
# The Murphy basis of the canonical Hecke presentations A and C

`QOU.BraidKnot.MurphyBasis.murphyBasis` is the Murphy basis of the `Fin n` Iwahori presentation
`QOU.Hecke.IwahoriHecke K Q n` (Mathas 1999, Thm. 3.20; Murphy 1995), indexed by
`MurphyIndex (n + 1)`, the pairs of standard tableaux of one shape. This file carries it to the
canonical two-parameter σ-form `QOU.SchurWeyl.Hecke K q qi n` (presentation C of the 2026-12-07
owner ruling) along `QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq`, the algebra isomorphism
`SchurWeyl.Hecke K q qi n ≃ₐ IwahoriHecke K (qi ^ 2) n`, `σ_i ↦ −q · T_i`, valid whenever
`q · qi = 1`.

It also carries it, at the same parameter and with no rescaling, to the canonical T-form
`IwahoriHeckeOfSn K Q (n + 1)` (presentation A at `strandMatrix (n + 1)`) along
`QOU.BraidKnot.Hecke.algEquiv`; that is the form in which `prop:murphy-basis` is stated.

It is the starting point of the cell modules on C (bean `qou-img9` migration plan,
`docs/plans/2026-12-15-hecke-canonical-presentation-migration.md`, §7). An algebra isomorphism
carries a basis, so nothing new is proved: the content is the transport. Ring-first: any
commutative ring, `q` a unit with named inverse `qi`, no division.
-/

namespace QOU.BraidKnot.MurphyBasisCanonical

open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex)

variable {n : ℕ} (K : Type*) [CommRing K]

/-- `qi ^ 2` is invertible, with inverse `q ^ 2`, when `q · qi = 1`. -/
def invertibleSq {q qi : K} (hqi : q * qi = 1) : Invertible (qi ^ 2) where
  invOf := q ^ 2
  invOf_mul_self := by linear_combination (q * qi + 1) * hqi
  mul_invOf_self := by linear_combination (q * qi + 1) * hqi

/-- **The Murphy basis of `SchurWeyl.Hecke K q qi n`** (presentation C), indexed by pairs of
standard tableaux of one shape on `n + 1` boxes: the image of the Iwahori-side Murphy basis at
`Q = qi ^ 2` under the inverse of `Sl3AltIwahori.toIwahoriSq` (`σ_i ↦ −q · T_i`). -/
noncomputable def murphyBasis {q qi : K} (hqi : q * qi = 1) :
    Module.Basis (MurphyIndex (n + 1)) K (QOU.SchurWeyl.Hecke K q qi n) :=
  letI := invertibleSq K hqi
  (QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K (qi ^ 2)).map
    (QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hqi).symm.toLinearEquiv

theorem murphyBasis_apply {q qi : K} (hqi : q * qi = 1) (x : MurphyIndex (n + 1)) :
    murphyBasis K hqi x
      = (QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hqi).symm
          (letI := invertibleSq K hqi
           QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K (qi ^ 2) x) := by
  simp [murphyBasis]

/-- **The Murphy basis of the canonical T-form** `IwahoriHeckeOfSn K q (n + 1)` (presentation A
at `strandMatrix (n + 1)`, generators `T_1, …, T_n`, `(T_i − q)(T_i + 1) = 0`), for `q` invertible:
the image of the Iwahori-side Murphy basis under `QOU.BraidKnot.Hecke.algEquiv`, which sends
`T_i` to `T_i` at the same `q`. -/
noncomputable def murphyBasisT (q : K) [Invertible q] :
    Module.Basis (MurphyIndex (n + 1)) K (QOU.IwahoriHecke.TypeA.IwahoriHeckeOfSn K q (n + 1)) :=
  (QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K q).map
    (QOU.BraidKnot.Hecke.algEquiv K q n).symm.toLinearEquiv

theorem murphyBasisT_apply (q : K) [Invertible q] (x : MurphyIndex (n + 1)) :
    murphyBasisT K q x
      = (QOU.BraidKnot.Hecke.algEquiv K q n).symm
          (QOU.BraidKnot.MurphyBasis.murphyBasis (n := n) K q x) := by
  simp [murphyBasisT]

/-- **The Murphy elements form a basis** of the canonical T-form `IwahoriHeckeOfSn K q (n + 1)`:
they are linearly independent and span. -/
theorem murphyBasisT_isBasis (q : K) [Invertible q] :
    LinearIndependent K (murphyBasisT (n := n) K q) ∧
      Submodule.span K (Set.range (murphyBasisT (n := n) K q)) = ⊤ :=
  ⟨(murphyBasisT K q).linearIndependent, (murphyBasisT K q).span_eq⟩

/-- **The Murphy elements, named, form a basis** of the canonical T-form: the family
`x ↦ m_{s t}` (the Iwahori-side `mStar`, carried by the presentation isomorphism) is linearly
independent and spans. Unlike the projection of `Module.Basis` fields, the family here is the
explicit Murphy family, not the basis built from it. -/
theorem murphy_elements_isBasis (q : K) [Invertible q] :
    LinearIndependent K (fun x : MurphyIndex (n + 1) =>
        (QOU.BraidKnot.Hecke.algEquiv K q n).symm
          (QOU.BraidKnot.MurphyBasis.murphyStarFamily (n := n) K q x)) ∧
      Submodule.span K (Set.range (fun x : MurphyIndex (n + 1) =>
        (QOU.BraidKnot.Hecke.algEquiv K q n).symm
          (QOU.BraidKnot.MurphyBasis.murphyStarFamily (n := n) K q x))) = ⊤ := by
  have h : (fun x : MurphyIndex (n + 1) =>
      (QOU.BraidKnot.Hecke.algEquiv K q n).symm
        (QOU.BraidKnot.MurphyBasis.murphyStarFamily (n := n) K q x)) = murphyBasisT (n := n) K q := by
    funext x; rw [murphyBasisT_apply, QOU.BraidKnot.MurphyBasis.murphyBasis_apply]
  rw [h]
  exact murphyBasisT_isBasis K q

end QOU.BraidKnot.MurphyBasisCanonical
