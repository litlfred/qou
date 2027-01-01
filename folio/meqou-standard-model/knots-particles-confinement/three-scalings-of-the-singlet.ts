import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-scalings-of-the-singlet",
  title: "Three scalings of the colour singlet",
  lean: { ref: "qou:QOU.PreTranscription.T2SingletScale.singlet_scales" },
  uses: ["meqou-foundations:def:f-bor-borromean-observable", "def:labelled-mass-trace", "rem:proton-normaliser-colour-closure"],
  cites: ["geckpfeiffer2000"],
  proofs: ["prf:three-scalings-of-the-singlet"],
  tags: ["proton-mass", "colour", "hecke", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 16:04:06Z, option \"Add proof and wording\" on \"Add the proof and narrow row F32?\". Bean qou-694w. The value t(S) = c for the colour trace is QOU.MassTheory.MTower.ProtonNormaliserColourClosure.colour_closure_monic_singlet. That N34 fixes the singlet only up to a unit is read from the N34 row, not proved in the Lean. F_Bor and q0 do not move." },
  ],
});
