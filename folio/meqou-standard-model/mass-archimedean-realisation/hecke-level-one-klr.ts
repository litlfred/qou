import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hecke-level-one-klr",
  title: "At generic $q$ the Hecke algebra is the level-one KLR algebra of type $A_\\infty$",
  proofs: ["prf:hecke-level-one-klr"],
  lean: {
    ref: "qou:QOU.SchurWeyl.ContentWords.heckeEquivKLR_qJM",
    validation: "validated",
  },
  uses: ["meqou-annexes:rem:glossary-hecke-algebra"],
  cites: ["brundankleshchev2009", "khovanovlauda2009"],
  tags: ["klr", "hecke-algebra", "categorification", "generic-q"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Bean qou-51qt. Lean: relations `MathlibExt.KLR.LevelOneKLR`, presentation `LevelOneKLRAlgebra`, blocks `LevelOneKLRAlgebra.toEnd_bijective`, isomorphism `QOU.SchurWeyl.ContentWords.heckeEquivKLR`, Jucys–Murphy elements `heckeEquivKLR_qJM`, remaining blocks zero `exists_partition_of_nontrivial`. Brundan and Kleshchev prove the isomorphism for every $q$; the proof here covers $q$ and all $1 - q^m$ invertible, over any commutative ring, and does not use theirs.",
    },
  ],
});
