import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The list of part 3 and the two knots of part 4 are also proved in Lean for knots in three-space, with the inequality of the knots and the least number of crossings of a closed braid: QOU.MathlibExt.PL.GeomBraid.torus_knots_genus_le_four and torus_genus_four_every_item (QOU/BraidsAndKnots/GenBraid/TorusKnotCount.lean and TorusKnotTypes.lean, bean qou-elxs). Parts 1 and 2, on embedding a surface in a surface, have no Lean proof of the topological steps." },
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01 (20:35:15Z): the genus condition becomes a theorem about surfaces. Before, the block imposed the genus bound as a criterion on the generators. Lean `torus_knot_generators` proves the algebraic part over every nontrivial commutative ring (`genus_le_of_form_restricts`, `standard_form_restricts_iff`) and the list; the topological steps are cited in the proof." },
    { kind: "status", date: "2027-01-01", body: "Two blocks merged into this one (owner, 2027-01-01, \"assess existing content to streamline\"): the list of the six torus knots from `prop:torus-embeddable-complete` is part 3, the two knots of genus 4 from `prop:torus-knot-genus-four-unique` are part 4." },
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
