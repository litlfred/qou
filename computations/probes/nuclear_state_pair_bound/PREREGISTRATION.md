# Preregistration: does the nuclear state free the helium-4/deuteron ratio? (bean qou-djv9, item 3)

Written 2026-12-27 before probe.py exists. Follow-on to `docs/audits/2026-12-27-spin-isospin-pair-ratio.md` (PR 20574).

Model: A nucleons, each a vector in C⁴ = spin ⊗ isospin, no spatial coordinate. The pair energy is V₁₀·P₁₀(ij) + V₀₁·P₀₁(ij),
where P_ST(ij) projects pair ij onto total pair spin S and isospin T. The odd channels (1,1) and (0,0) get no weight. The binding of a
state ψ is the expectation Σ_{i<j}. Weights V₁₀ = 2.4392, V₀₁ = 1.7955 MeV (PR 20574). The deuteron is one pair in (1,0), so B₂ = V₁₀.

Tests, all in exact rational arithmetic (sympy matrices):
- **N1 (forced state).** The totally antisymmetric spin-isospin subspace at A = 4 has dimension 1. On it, ⟨ΣP₁₀⟩ = ⟨ΣP₀₁⟩ = 3. This
  holds if the spatial state is fully symmetric, so this is the state PR 20574 used. Prediction: holds.
- **N2 (any state).** Over ALL states with total S = 0 and T = 0 (any spatial symmetry allowed; Pauli not imposed), the largest
  binding is at most 6·V₁₀, so B₄/B₂ ≤ 6. Prediction: holds, with the maximum ratio strictly below 12.72.
- **N3 (Pauli imposed, mixed symmetry).** Restrict to the S = T = 0 states whose spin-isospin part has the mixed symmetries [211],
  [22] or [31] (the partners of non-symmetric spatial states). Report the maximum ratio. Prediction: below the N1 value 5.21.

Pass/fail: if N2's maximum ratio reaches 12.72, the state IS a lever, and item 3 is answered positively. Otherwise the state cannot close
the gap within pair counting, and the remaining lever is a non-pair (kinetic or radial) term. AME2020 enters only the comparison.
