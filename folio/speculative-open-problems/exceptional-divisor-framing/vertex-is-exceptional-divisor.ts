import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Moved from the monograph (owner card, 2027-01-01). The former item 3 is the cited proposition meqou-foundations:prop:module-maps-are-tangles. Items 1 and 2 stay open." },
    { kind: "status", date: "2026-12-15", body: "Item 3 restated with a defined term: an interaction at p is a U_q(sl_2)-module map between tensor powers of V, and the realisation uses tangles, not braid words alone. Under that definition item 3 is the cited Temperley-Lieb spanning theorem; braid words alone cannot create pairs and change no U_q quantum number (Jimbo). Owner card tap 17:28:35Z 2026-12-15, option \"Module maps, tangles not braids\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Items 1 and 2 stay open (bean qou-qb7u)." },
    { kind: "status", date: "2026-12-07", body: "Open conjecture, tracked by bean qou-qb7u (result-completeness case (b))." },
    { kind: "status", date: "2026-12-07", body: "Conjecture: 'supported on S_p' is not defined (the interaction term was defined on 2026-12-15), and the identification of O(G_q) with the structure sheaf of S_p is assumed. The supporting argument is the Evidence paragraph." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration vertex_is_exceptional_divisor is a definition of the localisation property as a proposition and proves nothing; localisation, confinement and completeness are not formalised." },
  ],
  label: "conj:vertex-is-exceptional-divisor",
  renamedFrom: ["meqou-foundations:conj:vertex-is-exceptional-divisor", "meqou-foundations:prop:vertex-is-exceptional-divisor"],
  lean: { ref: "qou:QOU.vertex_is_exceptional_divisor",
    validation: "not_checked",
  },
  title: "Vertex operators factor through the exceptional divisor",
  tracking: ["qou-qb7u"],
  tags: [
    "vertex-operator", "exceptional-divisor", "reeb-bundle",
    "blow-up", "braiding",
  ],
  uses: [
    "meqou-foundations:def:reeb-bundle",
    "meqou-foundations:prop:braid-action-tensor",
  ],
});
