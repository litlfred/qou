import QOU.BraidsAndKnots.GenBraid.GenusFormula
import QOU.MassTheory.chebyshev_degree_genus

/-!
# The degree of the Hecke recurrence and the genus of `T(2, p)`

`chebyshev_degree_genus_every_item`: for odd `p` the polynomial `a_p(s)` of the recurrence
`a_{n+1} = s a_n + a_{n-1}` is a monic polynomial in `u = s²` whose degree `(p - 1)/2` is the Seifert
genus of the torus knot `T(2, p)`, the closure of `σ₀^p` on two strands.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.ChebyshevDegreeGenus

open Polynomial QOU.Archimedean QOU.MathlibExt.PL QOU.MathlibExt.PL.GeomBraid QOU.BraidKnot
  QOU.LinkCarrier QOU.Knot.BraidClosure QOU.Observations.TorusLinkT2nConway

/-- **`lem:chebyshev-degree-genus`**, every item. -/
theorem chebyshev_degree_genus_every_item (p : ℕ) (hp : Odd p) :
    (heckeRecurrence 0 = 0 ∧ heckeRecurrence 1 = 1 ∧
      ∀ n, heckeRecurrence (n + 2) = X * heckeRecurrence (n + 1) + heckeRecurrence n) ∧
    ∃ g : Polynomial ℤ, heckeRecurrence p = expand ℤ 2 g ∧ g.Monic ∧ g.natDegree = (p - 1) / 2 ∧
      (closureLink (toBraidWord (pos (torusWord 1 p)))).k = 1 ∧
      seifertGenus (closureLink (toBraidWord (pos (torusWord 1 p)))) = (p - 1) / 2 := by
  obtain ⟨g, h1, h2, h3⟩ := chebyshev_degree_genus_in_u p hp
  refine ⟨⟨rfl, rfl, fun n => rfl⟩, g, h1, h3, h2, ?_, ?_⟩
  · rw [closureLink_k_eq_components, components_torus]
    exact (Nat.coprime_two_left).2 hp
  · have hg : (1 + 1).gcd p = 1 := (Nat.coprime_two_left).2 hp
    rw [seifertGenus_torus hp.pos, hg]
    omega

end QOU.BraidsAndKnots.ChebyshevDegreeGenus
