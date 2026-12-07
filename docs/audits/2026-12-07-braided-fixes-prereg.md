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
