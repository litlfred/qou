import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding defined predicates over free structures that were trivially true, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-y2ko." },
    { kind: "status", date: "2026-12-07", body: "Open conjecture, tracked by bean qou-qb7u (result-completeness case (b))." },
    { kind: "status", date: "2026-12-07", body: "Conjecture: 'supported on S_p' and 'interaction that changes quantum numbers' are not defined, and the identification of O(G_q) with the structure sheaf of S_p is assumed. The supporting argument is the Evidence paragraph." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration vertex_is_exceptional_divisor is a definition of the localisation property as a proposition and proves nothing; localisation, confinement and completeness are not formalised." },
  ],
  label: "conj:vertex-is-exceptional-divisor",
  tracking: ["qou-y2ko", "qou-qb7u"],
  renamedFrom: ["prop:vertex-is-exceptional-divisor"],
  title: "Vertex operators factor through the exceptional divisor",
  tags: [
    "vertex-operator", "exceptional-divisor", "reeb-bundle",
    "blow-up", "braiding",
  ],
  uses: [
    "def:reeb-bundle",
    "prop:braid-action-tensor",
  ],
});
