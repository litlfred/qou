import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ideal-tetrahedron-relabelling-invariance",
  title:
    "Relabelling invariance: $z \\mapsto 1/(1-z)$ cycles the dihedral angles and preserves volume",
  tags: [
    "ideal-tetrahedron",
    "hyperbolic-volume",
    "shape-parameter",
    "law-of-sines",
  ],
  lean: {
    ref: "qou:QOU.MathlibExt.relabelling_every_item",
    validation: "leanok",
  },
  uses: ["thm:kummer-bloch-wigner-identity"],
  proofs: ["prf:ideal-tetrahedron-relabelling-invariance"],
  cites: ["thurston1978", "neumann-zagier1985"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.MathlibExt.relabelling_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21250." },
  ],
});
