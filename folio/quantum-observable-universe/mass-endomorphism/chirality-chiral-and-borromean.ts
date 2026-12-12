import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:chirality-chiral-and-borromean",
  title: "Chirality factor of chiral knots and Borromean-type links",
  tracking: ["qou-2uhe"],
  uses: [
    "def:frobenius-self-pairing-chirality",
    "prop:chirality-from-frobenius-self-pairing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Items 1 (chiral knots) and 3 (Borromean-type links) of prop:chirality-from-frobenius-self-pairing, moved here as a conjecture (owner card 2026-12-11, Q1 \"Yes (Recommended)\"). Neither is formalised or proved; rem:chirality-from-frobenius-self-pairing-scope notes that the raw algebra pairing returns 1 for chiral knots. Tracking bean qou-2uhe.",
    },
  ],
  tags: ["chirality", "frobenius", "self-pairing", "writhe", "borromean"],
});
