import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cartier-duality",
  title: "Proposition 4.2.7 (Cartier duality)",
  lean: { ref: "qou:QOU.FormalGroups.cartier", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean: `QOU.FormalGroups.cartier` (qou package, `QOU/LiftingDescent/Cartier.lean`) proves one direction over any commutative ring: a bialgebra with a basis $\\delta x^J$, $\\delta x^0 = 1$ and the divided-power co-multiplication is the distribution algebra of a formal group law built from its structure constants. The equivalence of categories is not formalised. Existing declaration; `#print axioms` on 2026-11-28 (`lean` 4.24.0, cached qou oleans) shows no `sorryAx`." },
  ],
  tags: ["cartier-duality", "divided-powers"],
  uses: ["def:dvps", "def:co-group-object"],
  tracking: ["qou-7645"],
  provedIn: { cite: "dieudonne1973", locator: "Ch. I, §2, no. 13 (I.2.13)" },
  cites: ["leitner2005", "dieudonne1973"],
});
