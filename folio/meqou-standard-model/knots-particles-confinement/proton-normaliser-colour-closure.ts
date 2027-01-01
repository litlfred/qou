import { remark } from "../../schema/builders";

export default remark({
  label: "rem:proton-normaliser-colour-closure",
  title: "The proton normaliser as the colour closure of the monic colour singlet",
  lean: { ref: "qou:QOU.MassTheory.MTower.ProtonNormaliserColourClosure.colour_closure_eq_selfScalar" },
  uses: [
    "meqou-foundations:def:f-bor-borromean-observable",
    "def:labelled-mass-trace",
    "meqou-foundations:prop:sign-line-bar-normaliser",
    "conj:proton-borromean-assembly",
  ],
  cites: ["geckpfeiffer2000"],
  tags: ["proton-mass", "colour", "hecke", "named-reading"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Owner card tap 2026-12-15 13:54:43Z, option \"Named reading + Lean lemma\" (thread \"Plan the attack on the proton mass law\"). Preregistered exact probe computations/probes/proton_normaliser_colour_singlet/, audit docs/audits/2026-12-15-proton-normaliser-colour-singlet.md. A named reading beside N30, which is unchanged; F_Bor and q0 do not move. Bean qou-694w.",
    },
  ],
});
