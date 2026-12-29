import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:singlet-sum-over-orderings",
  title: "The colour singlet as a sum over orderings",
  lean: { ref: "qou:QOU.PreTranscription.SingletSumOverOrderings.sum_over_orderings" },
  uses: ["prop:three-scalings-of-the-singlet", "prop:normaliser-power-from-mass-relations", "prop:normaliser-at-the-two-roots", "def:quantum-planck-constant", "def:labelled-mass-trace"],
  proofs: ["prf:singlet-sum-over-orderings"],
  tags: ["proton-mass", "colour", "hecke", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap 2026-12-29 17:50:05Z, option \"Add it, with proof and Lean\" on \"Add the narrowed choice to row F32, with a proof?\". Bean qou-f32q. Row F32 stays Selected; no number and no counted choice changed." },
  ],
});
