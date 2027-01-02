import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:homogeneous-nearly-kahler-six-manifolds",
  title: "The homogeneous nearly Kähler six-manifolds",
  lean: { ref: "qou:QOU.Eightfold.ButruilleNK.butruilleThm1_fourModels" },
  proofs: ["prf:homogeneous-nearly-kahler-six-manifolds"],
  uses: ["prop:nearly-kahler-pairs-of-dimension-six", "prop:four-homogeneous-nearly-kahler-models", "prop:nearly-kahler-local-to-global"],
  cites: ["butruille2010", "butruille2005", "nagy2002"],
  tags: ["nearly-kahler", "homogeneous-space", "six-sphere", "lie-algebra", "g2", "classification"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 13). Lean: butruilleThm1_fourModels (statement ButruilleThm1 in MathlibContrib LowDimTopology/ButruilleHomogeneousNearlyKahler). The table is read from its proof: isFiniteQuotientOf_modelFlag, isFiniteQuotientOf_modelS3S3, isFiniteQuotientOf_modelCP3, isFiniteQuotientOf_modelS6. That the dimensions 0 and 1 do not occur for the full algebra is proved on the page only." },
  ],
});
