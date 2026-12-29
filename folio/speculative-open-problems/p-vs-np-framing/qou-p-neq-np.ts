import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:qou-p-neq-np",
  title: "Speculative obstruction-residue formulation of $\\mathrm{P} \\neq \\mathrm{NP}$ at non-torsion $q$",
  tracking: ["qou-2yrn", "qcz20", "qou-0vqb"],
  lean: { ref: "qou:QOU.InformationTheory.QouPNeqNp", validation: "not_checked" },
  tags: [
    "tier:famous",
    "P-vs-NP",
    "Gm-torsion",
    "obstruction",
    "millennium-problem",
    "computational-horizon",
  ],
  uses: [
    "conj:p-vs-np-boundary",
    "rem:pnp-hochschild-two-axis-split",
    "rem:pnp-toda-valiant-counting-barriers",
    "ident:pnp-cost-model-identification",
    "quantum-observable-universe:conj:wigner-axiom",
    "quantum-observable-universe:prop:jvw-tractable-orders",
    "quantum-observable-universe:conj:qou-obstruction-reduction",
  ],
  cites: ["jaeger1990", "vertigan2005", "aharonov2009", "freedman2003", "cook1971"],
});
