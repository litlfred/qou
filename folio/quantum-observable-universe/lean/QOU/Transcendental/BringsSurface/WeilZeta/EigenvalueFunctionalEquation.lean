import QOU.BringsSurface.LocalQZetaFunction
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Algebra.Polynomial.Roots

/-!
# `WeilZeta`, step 1 of 6: `eigenvalue_functional_equation`

Split from `QOU.Transcendental.BringsSurface.WeilZeta` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WeilZeta.lean`.

Archimedean step: T1 eigenvalue_functional_equation
-/

set_option autoImplicit false

namespace QOU.AlgebraicSubstrate

/-- **Weil datum.** The hypothesis that `Z` is the zeta function of a smooth
    projective geometrically irreducible curve over `𝔽_q`, recorded through the
    two consequences the Hasse–Weil argument consumes.

    Both fields are classical theorems *about such curves*, not properties of an
    arbitrary `LocalQZetaFunction` — see the module docstring for the `False`
    derivations that follow from asserting them universally.

    * `functional_equation` — the functional equation of the zeta function of a
      curve pairs each eigenvalue `αᵢ` with `q/αᵢ`.
      See [weil1948] §IV, or [rosen2002] Ch 5, Thm 5.9.
    * `castelnuovo_severi` — the Castelnuovo–Severi inequality on `B × B`
      (Hodge index theorem) bounds the self-intersection of the Frobenius
      correspondence, giving `|αᵢ|² ≤ q`.
      See [weil1948] §V; [milne2013] §27; [rosen2002] Ch 5, Thm 5.10. -/
-- Ref: [weil1948] Weil, "Sur les courbes algébriques et les variétés qui s'en déduisent," Hermann, Paris (1948)
-- Ref: [rosen2002] Rosen, "Number Theory in Function Fields," Springer GTM 210, 2002
-- Ref: [milne2013] https://www.jmilne.org/math/CourseNotes/LEC.pdf §27
class IsWeilZeta (Z : LocalQZetaFunction) : Prop where
  /-- Functional-equation pairing: `αᵢ ↦ q/αᵢ` **permutes** the eigenvalues.

      Stated as a permutation rather than as `∀ i, ∃ j`. The existential form is
      strictly weaker and loses multiplicities — it is satisfied by families in
      which two eigenvalues share a partner and a third has none — so nothing
      about the root *multiset* follows from it, and `charPoly_map_conj` below
      is exactly such a multiset statement. Weil's functional equation does
      supply the bijection, so this is the faithful form, not a strengthening
      of the cited result. -/
  functional_equation :
    ∃ σ : Equiv.Perm (Fin 8), ∀ i : Fin 8,
      Z.eigenvalues (σ i) = ↑Z.q / Z.eigenvalues i
  /-- Castelnuovo–Severi: `|αᵢ|² ≤ q`. -/
  castelnuovo_severi : ∀ i : Fin 8, ‖Z.eigenvalues i‖ ^ 2 ≤ Z.q

/-- The functional equation of the local zeta function constrains
    eigenvalue norms: if αᵢ is an eigenvalue, so is q/αᵢ.
    This pairs eigenvalues such that |αᵢ| · |q/αᵢ| = q. -/
theorem eigenvalue_functional_equation
    (Z : LocalQZetaFunction) [IsWeilZeta Z] (i : Fin 8) :
    ∃ (j : Fin 8), Z.eigenvalues j = ↑Z.q / Z.eigenvalues i := by
  obtain ⟨σ, hσ⟩ := IsWeilZeta.functional_equation (Z := Z)
  exact ⟨σ i, hσ i⟩

end QOU.AlgebraicSubstrate
