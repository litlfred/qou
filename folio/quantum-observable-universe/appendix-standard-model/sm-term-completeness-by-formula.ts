import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-term-completeness-by-formula",
  title: "Formula by formula",
  tags: ["completeness", "mass", "binding", "beta-decay", "alpha-decay", "fine-structure", "running-coupling"],
  uses: [
    "prop:sm-pair-terms",
    "prop:sm-many-body-terms",
    "prop:sm-grid-terms",
    "rem:sm-fc-assumptions",
    "def:nuclear-isospin",
    "prop:sm-isospin-from-strands",
    "prop:sm-isospin-from-colour",
    "prop:sm-bond-from-colour",
    "prop:sm-term-lists",
    "conj:proton-borromean-assembly",
    "conj:muon-lepton-relation",
    "rem:alpha-decay-gamow-tunneling",
    "conj:decay-energy-scale",
    "conj:alpha-em-two-loop-bloch-schwinger",
    "alg:tetrahedral-simplicial-nuclear-binding",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29: \"now we can also use this to prove completeness on terms for things like mass, binding, alpha, beta etc according to the newly defined Std Model?\" Builds on prop:sm-constituents-complete; the per-formula comparison is docs/audits/2026-12-29-term-completeness-by-sector.md. Epic qou-x2v3." },
  ],
});
