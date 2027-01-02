import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-families-are-rigid",
  title: "Two families of Hecke generators that agree modulo an ideal are conjugate",
  lean: { ref: "qou:QOU.Hecke.CoxeterCasimir.exists_conj_of_congr" },
  proofs: ["prf:hecke-families-are-rigid"],
  uses: ["prop:murphy-basis"],
  cites: ["geckpfeiffer2000"],
  tags: ["hecke-algebra", "coxeter-group", "rigidity", "casimir-element"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 3). Lean (HeckeTemperleyLieb/CoxeterCasimir.lean): casimir_intertwine is part 1, in the more general form with two parameters for every generator; exists_conj_of_congr is part 2, and exists_conj_of_congr_typeA is the symmetric group. The case of power series is used in Lean for the associator (QOU/BraidsAndKnots/AssociatorLaws/StrandHecke.lean); the sentence about it is proved on this page." },
  ],
});
