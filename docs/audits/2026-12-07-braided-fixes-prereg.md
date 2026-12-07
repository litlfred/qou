# Preregistration: removing the hidden commutativity from the aether limit (fixes 1-3)

Date: 2026-12-07. Owner: "Fix any identified issues", "Prove all". The issues are in
`/mnt/project-files/aether-colimit-2026-12-07/commutativity-audit.md` (project folder).

Disclosure: fix 2's Lean (`MathlibExt/BlockSchurDirichlet.lean`) was written before this file;
its hypothesis F2 is recorded here with that caveat. F1 and F3 are registered before any Lean.

F1 (R-form). O_q(SU(2)) (corpus `OqSU2`, q = s², s a unit) carries a coquasitriangular form
r : O ⊗ O → R with r(t_ij, t_kl) = s⁻¹ R^{ik}_{jl} for the standard sl₂ R-matrix, satisfying
r(xy, z) = r(x, z₁) r(y, z₂), r(x, yz) = r(x₁, z) r(x₂, y), and
y₁ x₁ r(x₂, y₂) = r(x₁, y₁) x₂ y₂. Expected difficulty high; partial results are reported as such.

F2 (operator-valued Kron limit). For symmetric PSD block matrices over a strictly ordered
commutative ring (no scalar conductances, no field), the Schur complement satisfies the
completing-the-square identity and the Dirichlet principle, and a Schur-complement tower is a
`DirichletInverseSystem`, so its limit has the trace property.

F3 (braided joining). Two pieces A, B of a braided monoidal category join by the braided tensor
product, whose multiplication uses the braiding; the colimit over a finite poset of events of
such joins is independent of the order in which spacelike pieces are added, up to the braiding
(statement to be made precise before proving).

## Results (appended after the runs)

F2: PASS. `MathlibExt/BlockSchurDirichlet.lean` (`MathlibExt.BlockSchur`): `energy_harmExt`
(completing the square), `energy_schur_le` (Dirichlet principle), `schur_psd`,
`BlockKronTower.toDirichlet`, `BlockKronTower.trace_property`. Ring-first, standard axioms.

F1: PASS, with one optional part not done. `CompactQuantumMetrics/OqSU2RForm.lean`
(`QOU.AlgebraicSubstrate.OqSU2`), over any `CommRing R` with a unit `s`, algebra `OqSU2 R (s^2)`:
- `rForm_generators`: r(α,α) = r(δ,δ) = s, r(α,δ) = r(δ,α) = s⁻¹, r(γ,β) = s − s⁻³, the other
  11 generator pairs 0. This is s⁻¹ times the standard R-matrix at q = s², as registered.
- `rForm_mul_left` (CQ1), `rForm_mul_right` (CQ2), `rForm_braiding` (CQ3:
  Σ y₁x₁ r(x₂,y₂) = Σ r(x₁,y₁) x₂y₂), `rForm_one_left/right` (unit = counit).
- `#print axioms`: [propext, Classical.choice, Quot.sound] for all six; strangler clean.
- Not proved: convolution invertibility of r (needs the antipode's convolution identities on
  `OqSU2`, which the corpus does not have yet). Recorded as open, not claimed.

F3: pending. Precise statement, registered before any F3 Lean:

- F3a (Cartier–Foata connectivity). For a finite poset P, any two linear extensions of P
  (lists that enumerate P once each and respect the order) are joined by a finite chain of
  adjacent transpositions, each swapping two incomparable (spacelike) elements.
- F3b (braided joining). In a braided monoidal category C with objects A : P → C, put
  T(L) = A(l₁) ⊗ … ⊗ A(lₙ). Each adjacent swap of incomparable elements gives an isomorphism
  built from the braiding (whiskered β), so T(L) ≅ T(L') for any two linear extensions.
- F3c (what the isomorphism depends on). For three mutually incomparable adjacent pieces, the
  two ways of reversing them give the same isomorphism (Yang–Baxter, whiskered). The swap can be
  taken over (β_{A,B}) or under (β_{B,A}⁻¹); these agree when C is symmetric. No claim is made
  that the identification is canonical in the braided case: it is fixed only up to the braid.
