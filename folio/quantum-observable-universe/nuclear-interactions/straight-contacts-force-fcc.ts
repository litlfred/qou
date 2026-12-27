import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:straight-contacts-force-fcc",
  title: "Contacts that run straight on put a packing on the FCC lattice",
  lean: { ref: "qou:QOU.Nuclear.StraightContactsFCC.straight_contacts_fcc" },
  uses: ["prop:four-states-on-every-close-packing"],
  proofs: ["prf:straight-contacts-force-fcc"],
  tags: ["fcc-lattice", "nuclear-geometry", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 21:01:55Z, option \"Correct N48, add the proof\" on \"Correct the paper's reason for putting nucleons on FCC?\". Issue #21015. That contacts of nucleons are matched by opposite ones is a premise, not derived." },
  ],
});
