import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braiding-hecke-relation",
  renamedFrom: ["conj:braiding-eigenvalue-extraction-conjecture"],
  title: "The braiding acts by scalars and satisfies the Hecke relation",
  lean: { ref: "qou:QOU.BraidingHeckeCat.braiding_hecke", validation: "not_checked" },
  uses: ["prop:braiding-eigenvalue-extraction", "thm:su2-emergence", "def:aether-parameter"],
  proofs: ["prf:braiding-hecke-relation"],
  cites: ["kassel1995"],
  tags: ["braiding", "eigenvalue", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Restated from a conjecture and proved (bean qou-ga2n; owner card 2026-12-22, verbatim option \"Open one PR with both\"; issue #17194). The conjecture said that a braiding with square the identity has q = 1; only q^2 = 1 follows. Lean: `QOU.BraidingHeckeCat.braiding_hecke`; the example with q = -1 is `neg_one_occurs`." },
  ],
});
