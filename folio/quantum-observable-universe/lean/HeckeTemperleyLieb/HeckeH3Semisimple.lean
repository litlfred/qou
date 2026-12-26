import HeckeTemperleyLieb.HeckeH3Wedderburn
import MathlibExt.MatrixSemisimpleGeneral

/-!
# QOU.Machinery.HeckeH3Semisimple — Prop-level semisimplicity of H₃(q)

The corollary unlocked by `MatrixSemisimpleGeneral` (matrix rings over a
semisimple ring are semisimple, Mathlib's `proof_wanted
IsSemisimpleRing.matrix`): transferring `IsSemisimpleRing` along the
explicit rank-3 Wedderburn isomorphism `wedderburn₃` of
`HeckeH3Wedderburn` gives **`IsSemisimpleRing (H3A K (q - q⁻¹))`** at
every Wenzl-generic parameter `q` of a commutative semisimple ring `K` — the rank-3 semisimplicity statement
the cited `WenzlCriterion` / `SchurElementCriterion` classes carry,
now *proved* rather than cited at this rank (bean `qou-vndn`,
epic `qou-otbb`).

Base ring (§7c): `[CommRing K] [IsSemisimpleRing K]`, with `q`, `q² + 1` and `q⁴ + q² + 1`
units. Semisimplicity of `K` is needed: `K` is a factor of `H₃(q)`. No archimedean construct.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-/

namespace QOU.Machinery.H3

variable {K : Type*} [CommRing K] [IsSemisimpleRing K]

/-- **H₃(q) is a semisimple ring at every Wenzl-generic parameter of a commutative
    semisimple ring:** transfer along the explicit Wedderburn isomorphism, with the matrix
    factor supplied by `MatrixSemisimpleGeneral`. -/
theorem isSemisimpleRing_H3A (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    IsSemisimpleRing (H3A K (q - Ring.inverse q)) :=
  ((wedderburn₃ q hq h2 h3).symm.toRingEquiv).isSemisimpleRing

end QOU.Machinery.H3
