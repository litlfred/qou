import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Reclassified from proposition to conjecture (owner card, group B statement fixes): 'supported on S_p' and 'interaction that changes quantum numbers' are not defined, and the identification of O(G_q) with the structure sheaf of S_p is assumed. Label changed prop: -> conj: (the conjecture builder requires it); every in-paper reference was retargeted and the proof that cites it now says it is conditional. The former proof block prf:vertex-is-exceptional-divisor was retired to fsh-guts; its content is the Evidence paragraph." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration vertex_is_exceptional_divisor is a definition of the localisation property as a proposition and proves nothing; localisation, confinement and completeness are not formalised." },
  ],
  label: "conj:vertex-is-exceptional-divisor",
  renamedFrom: ["prop:vertex-is-exceptional-divisor"],
  lean: { ref: "qou:QOU.vertex_is_exceptional_divisor",
    validation: "not_checked",
  },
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
