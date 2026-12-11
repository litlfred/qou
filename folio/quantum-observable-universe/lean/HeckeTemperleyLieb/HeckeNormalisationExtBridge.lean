import HeckeTemperleyLieb.HeckeExtOne

/-!
# The two Hecke normalisations give the same `Ext¹` once the parameter is matched (bean `qou-oyty`)

Bean `qou-oyty` records that normalisation **A**, `(T − Q)(T + 1) = 0`, and normalisation **B**,
`(σ − q)(σ + q⁻¹) = 0`, give different classifying ideals for the rank-one extension of
`QOU.Mathlib.HeckeExtOne`: `(Q + 1)` against `(q + q⁻¹)`. The algebras themselves are isomorphic
with **`Q = q²`** and `T = q·σ` (`QOU.BraidsAndKnots.HeckeModelsBridge.iwahoriEquivSigma`, over any
commutative ring with `q·q⁻¹ = 1`). This file shows that the `Ext¹` classification is invariant
under that same matching:

* `span_sq_add_one_eq` — `(q² + 1) = (q + q⁻¹)` as ideals of any commutative ring with `q·qi = 1`;
* `splits_A_sq_iff_splits_B` — an extension class `c` splits under A at `Q = q²` exactly when it
  splits under B at `q`.

So the `ℤ` against `ℤ[i]` discrepancy is a discrepancy of **base ring**, not of normalisation:
`ℤ[Q, Q⁻¹]/(Q + 1) ≅ ℤ` is computed over the ring of `Q`, while `ℤ[q, q⁻¹]/(q² + 1) ≅ ℤ[i]` is
computed over the ring of its square root `q`. Over one ring containing `q`, A at `Q = q²` and B at
`q` give the same ideal `(q² + 1)`. The answer depends on which ring the parameter lives in, and a
statement of the value must say so; it does not depend on which quadratic relation is written.

Base ring (§7c): `[CommRing R]`, `q · qi = 1` a named hypothesis.

-- Ref: [kassel2008] https://doi.org/10.1007/978-0-387-68548-9 (§4.2: normalisations of `H_n(q)`)
-/

set_option autoImplicit false

namespace QOU.Mathlib.HeckeExtOne

variable {R : Type*} [CommRing R]

/-- `(q² + 1) = (q + q⁻¹)` as ideals, when `q · qi = 1`: the two generators differ by the unit `q`. -/
theorem span_sq_add_one_eq {q qi : R} (h : q * qi = 1) :
    Ideal.span ({q ^ 2 + 1} : Set R) = Ideal.span ({q + qi} : Set R) := by
  apply le_antisymm
  · rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_span_singleton]
    exact ⟨q, by linear_combination (-1 : R) * h⟩
  · rw [Ideal.span_singleton_le_iff_mem, Ideal.mem_span_singleton]
    exact ⟨qi, by linear_combination (-q) * h⟩

/-- **Normalisation-invariance of the `Ext¹` classification.** Under A at parameter `Q = q²`
(eigenvalues `q²`, `−1`) and under B at `q` (eigenvalues `q`, `−q⁻¹`), the extension with class
`c` splits in one exactly when it splits in the other. -/
theorem splits_A_sq_iff_splits_B {q qi : R} (h : q * qi = 1) (c : R) :
    Splits (q ^ 2) (-1) c ↔ Splits q (-qi) c := by
  rw [splits_iff_mem_span, splits_iff_mem_span]
  have hA : Ideal.span ({q ^ 2 - (-1)} : Set R) = Ideal.span ({q ^ 2 + 1} : Set R) := by
    congr 2; ring
  have hB : Ideal.span ({q - (-qi)} : Set R) = Ideal.span ({q + qi} : Set R) := by
    congr 2; ring
  rw [hA, hB, span_sq_add_one_eq h]

end QOU.Mathlib.HeckeExtOne
