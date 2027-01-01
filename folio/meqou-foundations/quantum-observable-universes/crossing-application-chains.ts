import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:crossing-application-chains",
  title: "Closed chains of crossing applications on words and on states",
  proofs: ["prf:crossing-application-chains"],
  lean: {
    ref: "qou:QOU.Chronology.crossing_application_chains",
    sorryFree: true,
    validation: "leanok",
  },
  uses: ["prop:braiding-induced-ordering"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Chronology.crossing_application_chains. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): For example, for $H_n(q)$ at generic $q$ neither condition is established here." },
  ],
  tags: [
    "arrow-of-time",
    "well-ordering",
    "braid-group",
    "writhe",
    "symmetric-braiding",
    "closed-chains",
  ],
});
