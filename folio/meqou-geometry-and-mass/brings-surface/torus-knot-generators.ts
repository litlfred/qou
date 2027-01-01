import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (20:35:15Z): the genus condition becomes a theorem about surfaces. Before, the block imposed the genus bound as a criterion on the generators. Lean `torus_knot_generators` proves the algebraic part over every nontrivial commutative ring (`genus_le_of_form_restricts`, `standard_form_restricts_iff`) and the list; the topological steps are cited in the proof." },
    { kind: "note", body: "The form argument in Lean holds over every nontrivial commutative ring; the list is a statement about natural numbers." },
  ],
  label: "prop:torus-knot-generators",
  title: "Seifert surfaces that embed in Bring's surface",
  tags: [
    "torus-knot",
    "generator",
    "euler-characteristic",
    "genus",
    "finiteness",
  ],
  lean: { ref: "qou:QOU.Torsion.torus_knot_generators",
    validation: "not_checked",
  },
  uses: [
    "meqou-foundations:def:brings-surface",
    "meqou-foundations:prop:positive-braid-genus",
    "meqou-foundations:prop:euler-char-stability",
    "prop:s5-equivariant-torus-knots",
  ],
  proofs: ["prf:torus-knot-generators"],
});
