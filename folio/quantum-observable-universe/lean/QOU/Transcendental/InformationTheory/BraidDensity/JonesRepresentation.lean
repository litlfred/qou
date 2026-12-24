import QOU.Transcendental.InformationTheory.BraidDensity.JonesRepresentation.JonesOffDiag

/-!
# The unitary Jones representation at a root of unity, and its density

Let `r ≥ 3` and `q² = e^{±2πi/r}`. The paths on the linear graph with vertices `0, …, r - 2`,
which start at `0` and have `n` steps, carry the unitary Jones representation of the braid group on
`n` strands (`jones`): the block of the end vertex `c` is the irreducible summand `W_c`, and each
generator has the eigenvalues `q` and `-q⁻¹`.

**Freedman–Larsen–Wang.** For `r ≥ 5`, `r ≠ 6, 10` and three or more strands, and for `r = 10` and
five or more strands, the closure of the image of the braid group contains the product of the groups
`SU(W_c)` (`jones_dense`).

Ref: M. Freedman, M. Larsen, Z. Wang, *The two-eigenvalue problem and density of Jones
representation of braid groups*, Comm. Math. Phys. 228 (2002), Theorem 0.1.

Archimedean step: T3 `jones_dense`
-/

namespace QOU.PathTower

open Finset QOU.InformationTheory QOU.MathlibExt.Braid

section Main

variable {r : ℕ}

/-- **Freedman–Larsen–Wang.** Let `r ≥ 5` with `r ≠ 6`, and `q ^ 2 = e^{±2πi/r}`. On three or more
strands, or on five or more strands when `r = 10`, the closure of the image of the braid group under
the unitary Jones representation contains the product of the special unitary groups of the
irreducible summands. -/
theorem jones_dense (h5 : 5 ≤ r) (h6 : r ≠ 6) {q : ℂ} (hq : IsRoot r q) {n : ℕ} (hn : 2 ≤ n)
    (h10 : r = 10 → 4 ≤ n) :
    FLWJonesWenzlDensity.BraidDense (jones (by omega) hq n)
      (SU (jonesBraiding (by omega) hq) (n + 1)) := by
  show SU _ _ ≤ _
  rw [← Cl_eq_SU (jones_offDiag h5 h6 hq hn h10)]
  exact Cl_le_closure _ _ _

end Main

end QOU.PathTower
