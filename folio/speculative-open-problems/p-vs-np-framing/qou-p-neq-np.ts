import { remark } from "../../schema/builders";

export default remark({
  label: "rem:qou-p-neq-np",
  renamedFrom: ["conj:qou-p-neq-np"],
  interprets: "conj:p-vs-np-boundary",
  title: "Reading: an obstruction-residue counterpart of $\\mathrm{P} \\neq \\mathrm{NP}$ at non-torsion $q$",
  tracking: ["qou-2yrn", "qcz20", "qou-0vqb"],
  tags: [
    "tier:famous",
    "P-vs-NP",
    "Gm-torsion",
    "obstruction",
    "millennium-problem",
    "computational-horizon",
    "reading",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Relabelled conj:qou-p-neq-np -> rem:qou-p-neq-np by owner card tap 2027-01-02 22:05:10Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMHZ83tibsKM3FtoTq5bQKMu, option 'Yes, all ten, four PRs'). The mathematical part, res != 0 at a non-torsion q0, holds for a trivial reason (the residue is the non-zero integer -6, as gap 2 says), and the rest is a faithfulness postulate that has no definition, so the block is a reading, not a conjecture. The Lean ref QOU.InformationTheory.QouPNeqNp is dropped from this block; the Lean file is unchanged. Old text: fsh-guts retired-text/ten-conjectures-new-results-2027-01-02." },
  ],
  uses: [
    "conj:p-vs-np-boundary",
    "rem:pnp-hochschild-two-axis-split",
    "rem:pnp-toda-valiant-counting-barriers",
    "ident:pnp-cost-model-identification",
    "meqou-geometry-and-mass:conj:wigner-axiom",
    "meqou-geometry-and-mass:prop:jvw-tractable-orders",
    "meqou-geometry-and-mass:conj:qou-obstruction-reduction",
  ],
  cites: ["jaeger1990", "vertigan2005", "aharonov2009", "freedman2003", "cook1971"],
});
