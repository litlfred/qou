import HeckeTemperleyLieb.HeckeMultiplicationRule
import HeckeTemperleyLieb.HeckeRegularRep

/-!
# QOU.SchurWeyl.HeckeStandardBasisIndep — the `T_w` form a basis over any commutative ring

Over any commutative ring `K` and any parameters `q, qi : K`, the elements `T_w = stdElt m w` for
`w ∈ S_{m+1}` are linearly independent (`stdElt_linearIndependent`, via `HeckeRegularRep`), so
they form a basis of `H_{m+1}(q)` (`stdBasis`).

## Base ring (§7c)

Generic `[CommRing K]` and arbitrary `q, qi : K`; no field, no characteristic-zero, no genericity,
nothing archimedean.

LaTeX label: `thm:hecke-standard-basis-generic`

-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (Thm 4.4.6: the `T_w` form a basis)
-/

namespace QOU.SchurWeyl
namespace HeckeCoset

open Hecke Equiv

/-- The `T_w` span `H_{m+1}(q)`, over any commutative ring. -/
theorem span_stdElt_eq_top {K : Type*} [CommRing K] {q qi : K} (m : ℕ) :
    Submodule.span K (Set.range (stdElt (K := K) (q := q) (qi := qi) m)) = ⊤ := by
  have h : stdElt (K := K) (q := q) (qi := qi) m = cosetFam m ∘ (permOfEquiv m).symm := rfl
  rw [h, (permOfEquiv m).symm.surjective.range_comp]
  exact span_cosetFam_eq_top m

variable {K : Type*} [CommRing K] (q qi : K)

/-- **The `T_w` are linearly independent** over any commutative ring. -/
theorem stdElt_linearIndependent (m : ℕ) :
    LinearIndependent K (stdElt (K := K) (q := q) (qi := qi) m) :=
  stdElt_linearIndependent_any q qi m

/-- **The standard basis** `{T_w : w ∈ S_{m+1}}` of `H_{m+1}(q)` over any commutative ring. -/
noncomputable def stdBasis (m : ℕ) : Module.Basis (Perm (Fin (m + 1))) K (Hecke K q qi m) :=
  stdBasisAny q qi m

theorem stdBasis_apply (m : ℕ) (w : Perm (Fin (m + 1))) :
    stdBasis q qi m w = stdElt m w :=
  stdBasisAny_apply q qi m w

end HeckeCoset
end QOU.SchurWeyl
