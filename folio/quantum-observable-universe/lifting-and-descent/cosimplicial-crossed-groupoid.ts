import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cosimplicial-crossed-groupoid",
  title: "Cosimplicial crossed groupoid",
  tags: ["cosimplicial", "crossed-groupoid", "gerbe", "yekutieli"],
  lean: { ref: "qou:QOU.LiftingDescent.cosimplicial_crossed_groupoid_exists", validation: "not_checked" },
  uses: ["def:yekutieli-triple", "def:ccg-cosimplicial-identities"],
  proofs: ["prf:cosimplicial-crossed-groupoid"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration cosimplicial_crossed_groupoid_exists proves that the structure CosimplicialCrossedGroupoid is inhabited, by a degenerate witness with trivial crossed modules; the cosimplicial crossed groupoid built from the Yekutieli triples, with jet-prolongation cofaces and descent codegeneracies, is not formalised." },
  ],
});
