import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-cp-linking-obstruction",
  title: "The mirror negates the linking number, so every T(2,n) carrier and the electron fail P and CP, while the belted word is conjugate to its mirror",
  lean: { ref: "qou:QOU.StandardModel.HiggsCPSymmetryTypes.torus_mirror_changes_linkSum" },
  uses: ["def:antiparticle", "prop:higgs-cp-exponent-sum"],
  cites: ["rolfsen"],
  tags: ["higgs", "cp-image", "linking-number", "artin-representation"],
  proofs: ["prf:higgs-cp-linking-obstruction"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsCPSymmetryTypes (N12 sub-problems O6/O7). Integer words and free-group automorphisms, decided. Linking number as an isotopy invariant (Rolfsen §5.D) and faithfulness of the Artin representation are cited, not formalised. Sorry-free, no measured value." },
  ],
});
