import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sector-tracial-state-is-normalised-trace",
  title: "A tracial functional on a matrix algebra is a multiple of the trace, so a tracial state is the trace divided by the number of states",
  lean: { ref: "qou:QOU.StandardModel.SectorTracialStateUniqueness.tracial_state_eq" },
  uses: ["def:sector-labelled-mass", "def:neutron-proton-mass-splitting"],
  tags: ["tracial-state", "sector-mass", "named-choice", "normalisation"],
  proofs: ["prf:sector-tracial-state-is-normalised-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers SectorTracialStateUniqueness. Any commutative ring, any finite index type. . Sorry-free, no measured value." },
  ],
});
