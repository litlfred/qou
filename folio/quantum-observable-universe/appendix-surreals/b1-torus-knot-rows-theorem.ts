import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:b1-torus-knot-rows-theorem",
  renamedFrom: ["prop:b1-torus-knot-rows-theorem"],
  tracking: ["qou-si8d", "qou-c6tz"],
  title:
    "The depth correspondence at the torus-knot rows (Bloch--Suslin + Kashaev--Tirkkonen)",
  uses: ["conj:b1-figure-8-row-theorem"],
  cites: ["bloch2000", "suslin1991", "kashaev-tirkkonen2014"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding applied an implication field of an uninstantiated context class over free propositions, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-c6tz. Its argument block prf:b1-torus-knot-rows-theorem went to fsh-guts with it (retired-blocks/appendix-surreals/2026-12-11-empty-lean/)." },
    { kind: "status", date: "2026-12-08", body: "Demoted from prop: to conj: (owner card 2026-12-08, 'Fix all 16 in one math PR'). The inputs are external theorems (Seifert-fibred complements, rational Chern--Simons values, Kashaev--Tirkkonen), but their placement in the period filtration of the depth correspondence is this paper's step and is not formalised; the Lean ref applies an implication field of the uninstantiated class B1TorusKnotRowsContext. Tracking: qou-si8d." },
  ],
  tags: [
    "B1-discharge",
    "torus-knots",
    "kashaev-tirkkonen",
    "chern-simons-rational",
    "tate-twist",
    "graded-mikusinski",
  ],
});
