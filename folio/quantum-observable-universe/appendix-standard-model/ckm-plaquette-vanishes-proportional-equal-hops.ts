import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ckm-plaquette-vanishes-proportional-equal-hops",
  title: "If the up Clebsches are a common multiple of the down Clebsches and the two down hops are equal, the Jarlskog plaquette of the Hodge-dual texture vanishes",
  lean: { ref: "qou:QOU.StandardModel.CkmPhaseSignOrientationField.plaquette_zero_on_bring_clebsches" },
  uses: ["prop:ckm-cp-sign-orientation-field", "conj:ckm-hodge-dual-coupling"],
  tags: ["ckm", "cp-phase", "jarlskog", "clebsch"],
  proofs: ["prf:ckm-plaquette-vanishes-proportional-equal-hops"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 2). Covers CkmPhaseSignOrientationField (addendum 2). Commutative ring. Reading a hop as a matrix entry of an A5-equivariant map W to End W in a C5 eigenbasis is a choice stated in the preregistration computations/probes/ckm_cp_sign_fixer/PREREGISTRATION.md; the Lean statement is the ring identity only. Sorry-free, no measured value." },
  ],
});
