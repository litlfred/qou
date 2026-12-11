import HeckeTemperleyLieb.HeckeH3Wedderburn
import MathlibExt.MatrixSemisimple

/-!
# QOU.Machinery.HeckeH3Semisimple — Prop-level semisimplicity of H₃(q)

The corollary unlocked by `MatrixSemisimple` (which
fills the division-ring case of Mathlib's `proof_wanted
IsSemisimpleRing.matrix`): transferring `IsSemisimpleRing` along the
explicit rank-3 Wedderburn isomorphism `wedderburn₃` of
`HeckeH3Wedderburn` gives **`IsSemisimpleRing (H3A K (q - q⁻¹))`** at
every Wenzl-generic parameter — the rank-3 semisimplicity statement
the cited `WenzlCriterion` / `SchurElementCriterion` classes carry,
now *proved* rather than cited at this rank (bean `qou-vndn`,
epic `qou-otbb`).

Base ring (§7c): generic `[Field K]`; no archimedean construct.

-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-/

/- Prefer the instances that do not use Zorn's lemma (bean `qou-wb99`): `K` is free and finite
over itself by `Module.Free.self` / `Module.Finite.self`, and a module over a division ring has
no zero smul divisors by `GroupWithZero.toNoZeroSMulDivisors`. Otherwise instance search can
reach these through `Module.Free.of_divisionRing` or `Module.instFiniteDimensionalOfIsReflexive`,
which choose a basis by Zorn's lemma. -/
attribute [local instance high] Module.Free.self Module.Finite.self
  GroupWithZero.toNoZeroSMulDivisors

namespace QOU.Machinery.H3

variable {K : Type*} [Field K]

/-- **H₃(q) is a semisimple ring at every Wenzl-generic parameter
    (sorry-free):** transfer along the explicit Wedderburn isomorphism,
    with the matrix factor supplied by
    `MatrixSemisimple`. -/
theorem isSemisimpleRing_H3A (q : K) (hq : q ≠ 0) (h2 : q ^ 2 + 1 ≠ 0)
    (h3 : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    IsSemisimpleRing (H3A K (q - q⁻¹)) := by
  have e := wedderburn₃ q hq.isUnit (isUnit_iff_ne_zero.mpr h2) (isUnit_iff_ne_zero.mpr h3)
  rw [Ring.inverse_eq_inv'] at e
  exact (e.symm.toRingEquiv).isSemisimpleRing

end QOU.Machinery.H3
