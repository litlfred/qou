import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass-jet-level",
  title: "The mass splits exactly on a finite jet level",
  uses: [
    "prop:topological-mass-upper-bound",
    "meqou-foundations:def:descent-involution",
    "meqou-foundations:def:recursive-brane-tower",
  ],
  lean: { ref: "qou:QOU.Torsion.JetLevelTrace.jet_level_mass" },
  tags: ["mass", "topological-decomposition", "descent-involution"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "New proposition (bean tmvac). It proves the equality of conj:topological-mass for one tower step, cut at first order, of finite rank. Coordinate algebras of infinite rank are not covered: there the trace needs a regularisation.", see: "docs/audits/2026-12-27-topological-mass-equality.md" },
  ],
});
