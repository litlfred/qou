import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mirror-self-pairing",
  title: "The mirror self-pairing of $\\sigma_1\\sigma_2^{-1}$ is $z(z - h)$ under every Markov trace",
  proofs: ["prf:mirror-self-pairing"],
  lean: { ref: "qou:QOU.BraidKnot.MirrorSelfPairing.selfPairing_mirror" },
  uses: ["def:frobenius-self-pairing-chirality", "conj:chirality-from-frobenius-self-pairing"],
  cites: ["jones1987"],
  tags: ["chirality", "self-pairing", "markov-trace", "figure-eight", "mirror"],
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Proved (owner card 17:45:34Z 2026-12-15, \"Mark 1 − h² refuted (Ocneanu)\"). Lean: QOU/BraidsAndKnots/MirrorSelfPairing.lean (axioms propext, Quot.sound) for the trace value; the [2,1] character is QOU.StandardModel.GaugeHeckeBraidThree.chi21_beta_mirror. Exact check: project file braid-pullback-2026-12-15/fig8_selfpairing.py." },
  ],
});
