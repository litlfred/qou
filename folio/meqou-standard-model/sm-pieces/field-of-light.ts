import { definition } from "../../schema/builders";

export default definition({
  label: "def:field-of-light",
  title: "The unbroken line and the field of light",
  defines: ["unbroken-line", "field-of-light"],
  tags: ["standard-model", "line", "charge", "vacuum"],
  uses: ["meqou-foundations:def:strand-force", "meqou-foundations:prop:phase-or-force", "meqou-foundations:def:strand-degree", "meqou-foundations:def:categorical-time", "def:standard-model", "def:photon", "prop:strength-of-the-line"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card, 2027-01-02, relayed by the swarm manager, on \"The one-clock theorem and the light definition are ready for the book. Where should the clock condition go?\": \"Further assumption (Recommended)\". No Lean: that a category after the choice of the vacuum exists for the Standard Model is not proved. The sums 30 and 48 and the charges were checked with exact fractions. Audit docs/audits/2027-01-02-clock-condition-and-light-drafts.md." },
  ],
});
