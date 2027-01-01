import QOU.BringsSurface.ReebEpsilon

/-!
# QOU.AlgebraicSubstrate.QFromEpsilon — `q := 1 + ε`

The deformation parameter of a Reeb infinitesimal `ε` of an ordered commutative ring `F` is the
element `q = 1 + ε` of `F`. In Conway's surreal numbers with `ε = 1/ω` it is `1 + 1/ω`.

LaTeX label: `def:q-from-epsilon`.

## References

- [conway1976] Conway, *On Numbers and Games*.
- [gonshor1986] Gonshor, *An Introduction to the Theory of Surreal
  Numbers*.  DOI:10.1017/CBO9780511629143.
-/

namespace QOU.AlgebraicSubstrate

universe u

/-- **QFromEpsilon**: a Reeb infinitesimal of an ordered commutative ring `F` together with the
    parameter `qSubstrate = 1 + ε`. Examples are `F = ℝ(ε)` and `F = 𝐍𝐨`, Conway's surreal
    numbers. No inverse is used.

    LaTeX: `\label{def:q-from-epsilon}` -/
-- Ref: [conway1976] On Numbers and Games §III
-- Ref: [gonshor1986] §4 (sum and product)
structure QFromEpsilon (F : Type u) [CommRing F] [LinearOrder F] [IsStrictOrderedRing F] where
  /-- The Reeb infinitesimal `ε`. -/
  reeb : ReebEpsilon F
  /-- The substrate parameter `q`. -/
  qSubstrate : F
  /-- Definitional identity `q = 1 + ε`. -/
  q_eq_one_plus_epsilon : qSubstrate = 1 + reeb.epsilon

/-- `q > 1`. -/
theorem QFromEpsilon.one_lt {F : Type u} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]
    (Q : QFromEpsilon F) : 1 < Q.qSubstrate := by
  rw [Q.q_eq_one_plus_epsilon]
  linarith [Q.reeb.epsilon_pos]

end QOU.AlgebraicSubstrate
