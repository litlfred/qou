import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:quantum-dilogarithm",
  lean: { ref: "qou:QOU.LiftingDescent.quantum_dilogarithm",
    validation: "not_checked",
  },
  title: "Quantum Dilogarithm as Localized Torsion Volume",
  tags: ["quantum-dilogarithm", "torsion-volume", "reeb-flow", "archimedean"],
  // The statement identifies one term, the transient trace tr_trans(ϱ, p_i),
  // and needs only its definition. That definition is stated in
  // prop:topological-mass-upper-bound. The open equality
  // conj:topological-mass (mass = sum of the term norms) is not used:
  // the proof evaluates a single term and never sums the terms.
  uses: ["prop:topological-mass-upper-bound", "def:briggs-klein-chart"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/quantum-dilogarithm-0.svg", blockIndex: 0, hash: "9dfe6018a432" },
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from corollary to conjecture (owner approved, group B pass 2): nothing in the corpus links the transient trace tr_trans(rho, p_i) to the integral of ln_q(1+t)/t. The former proof block prf:quantum-dilogarithm is retired to fsh-guts; its termwise evaluation of the integral is kept as the Evidence paragraph." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration quantum_dilogarithm returns $\\mathrm{tr}_{\\mathrm{trans}}(\\varrho, p) = \\Phi_q(z)$ as a field of its context; the evaluation of the transient trace as the quantum dilogarithm is not formalised.",
    },
  ],
});
