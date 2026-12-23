import QOU.MathlibExt.CurveRH.Main

/-!
# The Hasse–Weil bound for Bring's curve, unconditionally

Over a finite field `k` with `2 ≠ 0` and `5 ≠ 0` in `k`, a function field `F` of Bring's curve has
a zeta function `Z` (a `LocalQZetaFunction`, eight eigenvalues) whose eigenvalues all have modulus
`q ^ (1/2)`. The two Weil inputs of `hasse_weil_bound` are no longer hypotheses: they are proved
for `Z` by `IsBring.isWeilZeta`. Nothing is assumed beyond `q` prime to `10`.
-/

set_option autoImplicit false

open Polynomial QOU.AlgebraicSubstrate

universe u

namespace RiemannRoch

/-- **The Hasse–Weil bound for Bring's curve over `𝔽_q`, `q` prime to 10.** -/
theorem IsBring.hasse_weil_bound {k : Type*} [Field k] [Finite k] {F : Type u} [Field F]
    [Algebra k F] [Algebra k[X] F] [Algebra (RatFunc k) F] [IsScalarTower k[X] (RatFunc k) F]
    [IsScalarTower k k[X] F] [IsScalarTower k (RatFunc k) F] [FiniteDimensional (RatFunc k) F]
    [Algebra.IsSeparable (RatFunc k) F]
    {z : Fin 5 → F} (h : IsBring k z)
    (h2 : (2 : k) ≠ 0) (h5 : (5 : k) ≠ 0) :
    ∃ Z : LocalQZetaFunction, IsZetaOf k F Z ∧
      ∀ i, ‖Z.eigenvalues i‖ = Z.q ^ (1 / 2 : ℝ) := by
  obtain ⟨Z, hZ, hW⟩ := h.isWeilZeta h2 h5
  exact ⟨Z, hZ, fun i => QOU.AlgebraicSubstrate.hasse_weil_bound Z i⟩

end RiemannRoch
