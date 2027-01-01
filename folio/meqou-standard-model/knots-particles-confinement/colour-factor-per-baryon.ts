import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-factor-per-baryon",
  title: "The scaling of the colour singlet is one factor for each baryon",
  lean: { ref: "qou:QOU.PreTranscription.T2BaryonFactor.baryon_factor" },
  uses: [
    "prop:three-scalings-of-the-singlet",
    "meqou-foundations:def:f-bor-borromean-observable",
    "def:labelled-mass-trace",
    "conj:proton-borromean-assembly",
  ],
  proofs: ["prf:colour-factor-per-baryon"],
  tags: ["proton-mass", "colour", "hecke", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 18:03:24Z, option \"Add proof and wording\" on \"Add the proof that the two scalings differ by one factor per baryon?\". Bean qou-694w. That the labelled mass trace and the Borromean observable are the scalings kappa = 1 and kappa = c is read from their definitions, not proved in the Lean. Words that exchange quarks between baryons are not covered by item 3. F_Bor and q0 do not move." },
  ],
});
