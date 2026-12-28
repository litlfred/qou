import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-prefactor-one-sixth-decomposition",
  title: "The relation six times the Higgs mass equals the quantum three times the vev is a mean over the spin one module times one half, and it differs from the doublet reading off two values of the quantum two",
  lean: { ref: "qou:QOU.StandardModel.HiggsPrefactorDecomposition.spinOne_ne_doublet_reading" },
  uses: ["thm:higgs-plancherel-and-spectral-quartic"],
  tags: ["higgs", "prefactor", "quantum-dimension", "reading"],
  proofs: ["prf:higgs-prefactor-one-sixth-decomposition"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsPrefactorDecomposition. Any commutative ring; a characteristic-zero domain for the converse and the comparison. Sorry-free, no measured value." },
  ],
});
