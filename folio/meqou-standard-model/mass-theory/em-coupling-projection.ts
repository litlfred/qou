import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:em-coupling-projection",
  title:
    "Electromagnetic coupling from the antisymmetric braiding and the torus knots of genus $4$",
  tags: [
    "electromagnetic",
    "fine-structure-constant",
    "coupling",
    "braiding",
    "q-integer",
    "crossing",
    "involution",
    "fibre-functor",
    "chern-simons",
    "descent-decomposition",
    "exceptional-divisor",
  ],
  lean: { ref: "qou:QOU.Archimedean.EmCouplingProjectionStatement.em_coupling_projection_statement",
    validation: "not_checked",
  },
  uses: ["thm:em-spectral-completeness", "meqou-geometry-and-mass:rem:two-strand-singlet-unit-trace", "meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-foundations:cor:vacuum-ring", "meqou-foundations:def:aether-parameter"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card tap by Carl 2027-01-02 01:21:08Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMJBoReVrtb2Nh5MhiMZunDc), verbatim option \"Name it free, drop Bring clause\". The sentence now says the choice is proved free (Lean QOU.Electromagnetism.GenusFourKnotsEMCoupling.index_reading_free). No number moves. Former wording: \"That the two torus knots of genus $4$ set the electromagnetic coupling is an assumption.\"" },
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (21:43:55Z), \"A Name the assumption (Recommended)\": that the two torus knots of genus 4 set the electromagnetic coupling is an assumption of the model. prop:force-carrier-bring-uniqueness is no longer given as the reason for 9 and 10. The formula and all numbers stay." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: Each of these steps is proved in Lean over an arbitrary commutative ring $k$ (nonzero for the two non-membership statements), in `QOU.Observations.CoulombVacuumRing`, with the Chebyshev identity from `QOU.PreTranscription.T2VacuumAetherHypothesisStrata`. The earlier presentation with the half step as the root, `QOU.Observations.AetherQuadraticExtension`, needs a base ring that contains $\\varepsilon$, with $\\delta = \\varepsilon^2 - 2$. … exactly when $\\varepsilon$ is a unit (`toHalfStep` in `QOU.Observations.CoulombVacuumRing`)." },
    { kind: "status", date: "2026-12-22", body: "Owner 2026-12-22, verbatim: \"q\" (q is the root of x² − δx + 1), \"And tower? Do careful work.\", \"We need √q for the \\\"half steps\\\"\", \"And what not commring R?\". Paragraph 'Where α_EM lives' restated on the tower k ⊂ k[q] ⊂ k[√q] over any commutative ring: q⁻¹ is one step of k[q]; the half steps s, −s⁻¹ live in k[√q] = k[q][s]/(s² − q), with ε = s + s⁻¹, ε² = δ + 2; √q ∈ k[q] when δ ± 2 is a unit square. Lean: QOU.Observations.CoulombVacuumRing. No number moves." },
    { kind: "status", date: "2026-12-21", body: "Owner card 2026-12-21 (\"Record it, keep α\"): paragraph 'Where α_EM lives' added. With s = q^{1/2}, the numerator q⁻¹ = s⁻² is two same-direction steps and is not bar-invariant; [9][10] is. A step and its bar image return to the vacuum ring (norm 1, trace δ). Exact check: project files bohr-kappa-2026-12-21/sqrt.py (R1–R5). No number moves. Owner, verbatim: \"Square root is the quadratic extension of the vacuum ring. Need two steps to get back down to an observable.\" and \"One step takes you outside of observables. The second step takes you back\"." },
    { kind: "status", date: "2026-12-21", body: "Owner 2026-12-21, verbatim: \"Make sure you can leave and prove all assertions. Does this help us derive the closing gaps?\" Every assertion of 'Where α_EM lives' is now proved in Lean, QOU.Observations.AetherQuadraticExtension (sorry-free; axioms propext, Classical.choice, Quot.sound): s_mul_sbar, s_add_sbar, sbar_sq, coords_unique/exists_coords (basis 1, s), sbar_not_vacuum, sbar_sq_not_vacuum (needs δ ≠ 0), bar_fixed_iff (needs δ a non-zero-divisor), qint_bar/qint_vacuum, alpha_not_vacuum. Also coulomb_vacuum_forces: α·h = κ with h, κ in k forces hδ = 0. The paragraph now states those two hypotheses." },
  ],
  computation: {
    engine: "python",
    script: "computations/probes/em_coupling_projection_probe.py",
    witness: "computations/probes/em-coupling-projection-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
});
