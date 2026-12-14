import CompactQuantumMetrics.OqMatDefs

/-!
# Quantum determinants of `O_q(M_n)` for `n = 2, 3` (definitions and first identities)

`qdet2 = x₀₀x₁₁ - q x₀₁x₁₀` and
`qdet3 = Σ_σ (-q)^ℓ(σ) x₀σ₀ x₁σ₁ x₂σ₂`
`      = x₀₀x₁₁x₂₂ - q x₀₀x₁₂x₂₁ - q x₀₁x₁₀x₂₂ + q² x₀₁x₁₂x₂₀ + q² x₀₂x₁₀x₂₁ - q³ x₀₂x₁₁x₂₀`.
Centrality of `qdet3` and `Δ(qdet3) = qdet3 ⊗ qdet3` are the next steps (bean `qou-7l5v`);
the target data are the exact checks of the Peter–Weyl thread (PR 13901).  No measured value
enters.
-/

namespace QOU.AlgebraicSubstrate.OqMat

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- Quantum determinant of `O_q(M_2)`. -/
noncomputable def qdet2 : OqMat R q 2 :=
  x R q 2 0 0 * x R q 2 1 1 - (q : R) • (x R q 2 0 1 * x R q 2 1 0)

/-- Quantum determinant of `O_q(M_3)`, sum over `S₃` with weight `(-q)^ℓ(σ)`. -/
noncomputable def qdet3 : OqMat R q 3 :=
  x R q 3 0 0 * x R q 3 1 1 * x R q 3 2 2
    - (q : R) • (x R q 3 0 0 * x R q 3 1 2 * x R q 3 2 1)
    - (q : R) • (x R q 3 0 1 * x R q 3 1 0 * x R q 3 2 2)
    + ((q : R) ^ 2) • (x R q 3 0 1 * x R q 3 1 2 * x R q 3 2 0)
    + ((q : R) ^ 2) • (x R q 3 0 2 * x R q 3 1 0 * x R q 3 2 1)
    - ((q : R) ^ 3) • (x R q 3 0 2 * x R q 3 1 1 * x R q 3 2 0)

/-- For `n = 2` the quantum determinant is `ad - q bc`; with `bc = cb` it may be written
in either column order. -/
theorem qdet2_comm : qdet2 q = x R q 2 0 0 * x R q 2 1 1 - (q : R) • (x R q 2 1 0 * x R q 2 0 1) := by
  unfold qdet2
  have h : x R q 2 0 1 * x R q 2 1 0 = x R q 2 1 0 * x R q 2 0 1 :=
    x_anti (i := 0) (k := 1) (j := 1) (l := 0) (by decide) (by decide)
  rw [h]

end QOU.AlgebraicSubstrate.OqMat
#print axioms QOU.AlgebraicSubstrate.OqMat.qdet2_comm
