import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-five-term-relation-over-eisenstein-integers",
  title: "No five-term relation over a ring that maps to the field with three elements",
  lean: { ref: "qou:QOU.Archimedean.FigureEightUniversalClass.addOrderOf_gen_eq_zero" },
  proofs: ["prf:no-five-term-relation-over-eisenstein-integers"],
  uses: ["cor:figure-eight-bloch-class", "prop:figure-eight-quadratic", "meqou-foundations:prop:pre-archimedean-figure-eight-bloch-class"],
  tags: ["figure-eight", "bloch-group", "gluing-equations", "five-term"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 9). Lean (QOU/MassTheory/FigureEightUniversalClass.lean): addOrderOf_gen_eq_zero, pentagonSubgroup_eq_bot and not_admissible are part (a). In Lean the free group is on all z other than 0 and 1, so it has extra free generators where z or 1 - z is not a unit; they occur in no relation, and the group on this page is the direct summand on the other generators. For part (b), solEquiv gives the solutions and ringEquiv identifies the universal gluing ring with A; blochClass_eq and preMap_fig8 give the class as an image from the universal gluing ring, assumed nontrivial. toF3 is the map to the field with three elements. On this page only: the transfer to 2[x] over A, the comparison with the equations of the corollary, the generators over A, the basis and the infinite order of 2[x], and the relation with 3 inverted." },
  ],
});
