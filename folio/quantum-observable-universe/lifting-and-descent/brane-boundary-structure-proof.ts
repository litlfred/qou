import { proof } from "../../schema/builders";

export default proof({
  label: "prf:brane-boundary",
  title: "Proof of Structure of the defining boundary",
  uses: ["prop:brane-boundary", "prop:jet-prolongation", "def:descent-involution", "def:brane-boundary", "lem:descent"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): , realizing [Descartes chirality](#rem:archimedean-chirality)" },
  ],
});
