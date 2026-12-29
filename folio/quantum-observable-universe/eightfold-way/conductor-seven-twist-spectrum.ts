import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:conductor-seven-twist-spectrum",
  title: "The crossing eigenvalues of a conductor-seven braid representation are a scalar times the seventh roots of unity at the quadratic residues, or at the non-residues",
  lean: {
    ref: "qou:MathlibExt.BraidThreeDimThree.conductor_seven_spectrum",
  },
  uses: ["prop:odd-braid-rep-conductor-seven", "prop:integer-spin-rank-three-levels"],
  cites: [],
  tags: ["eightfold-way", "braid-group", "conductor", "twist"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Proved in Lean without cited input: MathlibExt/BraidThreeDimThree/TwistSpectrum.lean (params_spectrum, charpoly_factor, eigen_of_root, conductor_seven_spectrum, conductor_seven_spectrum_complex). Axioms propext, Classical.choice, Quot.sound. Stacked on the odd-conductor branch." },
  ],
});
