import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Prod
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Ring-first generic seminormal block (no field, no matrix)

Bean `qou-tnz3` (Hecke / TL / Young family to a commutative ring), first slice.  The generic
`2 × 2` axial-distance seminormal block of `HeckeTemperleyLieb.HoefsmitRep.seminormalBlock` is
restated as an endomorphism `Module.End R (R × R)` over any `CommRing R`, with the Hecke inverse
carried as the explicit parameter `qi` (`q * qi = 1`) instead of a field inverse.  No `Field`, no
division, no `Matrix`.

Trace `q - qi` and determinant `-1` are identities of the entries, so the quadratic relation is
Cayley–Hamilton, proved by `ring1`; the hypothesis `q * qi = 1` only identifies the constant
`1 = q * qi` matching the Hecke normalisation.
-/

namespace QOU.HeckeTemperleyLieb

variable {R : Type*} [CommRing R] (q qi a : R)

/-- The generic block `B(a)` on `R × R`:
`(x, y) ↦ (a x + y, (a (q - qi) - a² + 1) x + ((q - qi) - a) y)`. -/
def seminormalBlockEnd : Module.End R (R × R) :=
  LinearMap.prod
    (a • LinearMap.fst R R R + LinearMap.snd R R R)
    ((a * (q - qi) - a ^ 2 + 1) • LinearMap.fst R R R + ((q - qi) - a) • LinearMap.snd R R R)

/-- **Quadratic relation over a commutative ring**: when `q * qi = 1`,
`B(a)² = (q - qi) • B(a) + (q * qi) • 1` in `Module.End R (R × R)`. -/
theorem seminormalBlockEnd_quadratic (hqi : q * qi = 1) :
    seminormalBlockEnd q qi a * seminormalBlockEnd q qi a
      = (q - qi) • seminormalBlockEnd q qi a + (q * qi) • (1 : Module.End R (R × R)) := by
  ext x <;> simp [seminormalBlockEnd] <;>
    first | ring1 | linear_combination (-1 : R) * hqi

end QOU.HeckeTemperleyLieb
