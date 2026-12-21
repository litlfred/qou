import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:em-coupling-projection",
  title:
    "Electromagnetic coupling from the antisymmetric braiding and force-carrier crossings",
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
  uses: ["thm:em-spectral-completeness", "rem:em-spectral-singlet-unit-object", "prop:force-carrier-bring-uniqueness", "cor:vacuum-ring", "def:aether-parameter"],
  authorNotes: [
    { kind: "status", date: "2026-12-21", body: "Owner card 2026-12-21 (\"Record it, keep α\"): paragraph 'Where α_EM lives' added. With s = q^{1/2}, the numerator q⁻¹ = s⁻² is two same-direction steps and is not bar-invariant; [9][10] is. A step and its bar image return to the vacuum ring (norm 1, trace δ). Exact check: project files bohr-kappa-2026-12-21/sqrt.py (R1–R5). No number moves. Owner, verbatim: \"Square root is the quadratic extension of the vacuum ring. Need two steps to get back down to an observable.\" and \"One step takes you outside of observables. The second step takes you back\"." },
  ],
  computation: {
    engine: "python",
    script: "computations/probes/em_coupling_projection_probe.py",
    witness: "computations/probes/em-coupling-projection-probe.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
});
