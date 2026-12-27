import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:topological-decomposition-mass",
  title: "Conjectural Topological Decomposition of Mass",
  tracking: ["qou-tm3c", "tmvac"],
  lean: {
    ref: "qou:QOU.TopologicalMass.TopologicalDecompositionMassOf",
    validation: "not_checked",
  },
  uses: ["def:quantum-dilogarithm-disambiguation", "prop:transient-trace-not-dilogarithm"],
  tags: ["mass", "topological-decomposition", "divisor", "vortex", "holonomy"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean reference `TopologicalDecompositionMass` is a class whose field `decomp` assumes the decomposition $\\mathfrak{m} = \\lVert\\mathrm{Hol}\\rVert + \\sum_i \\lVert\\Phi_q(z_i)\\rVert$; the decomposition itself is not proved, and the identification of the terms with the holonomy along the unknot core and the quantum dilogarithm at blow-up centres is not formalised." },
    {
      kind: "status",
      body: "The holonomy form of the :refterm[descent]{#descent} piece is the main gap:\n[conj:topological-mass](#thm\\:topological-mass) conjectures the :refterm[descent]{#descent}\ntrace decomposition categorically (only its upper bound is proved) but does not express it as a gauge holonomy.\nBridging these two formulations is the core proof obligation.",
    },
  ],
});
