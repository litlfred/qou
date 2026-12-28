import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:four-states-on-every-close-packing",
  title: "Every close packing can carry the four spin-isospin states",
  lean: { ref: "qou:QOU.Nuclear.StackingFourStates.four_states" },
  uses: ["prop:fcc-tetrahedron-two-proton-sites"],
  proofs: ["prf:four-states-on-every-close-packing"],
  tags: ["fcc-lattice", "nuclear-geometry", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 21:01:55Z, option \"Correct N48, add the proof\" on \"Correct the paper's reason for putting nucleons on FCC?\". Issue #21015. The states are placed by an explicit rule; nothing here says which placement has the lowest energy." },
  ],
});
