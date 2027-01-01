import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:scalar-does-not-remove-full-twist",
  title: "A framing scalar does not remove the full twist",
  lean: { ref: "qou:QOU.EightfoldWay.MajoranaWritheDoesNotRemoveFullTwist.no_scalar_removes_full_twist" },
  proofs: ["prf:scalar-does-not-remove-full-twist"],
  uses: ["meqou-foundations:prop:framing-scalar-full-twist-obstruction", "conj:majorana-condensate-scale"],
  tags: ["standard-model", "neutrinos", "majorana", "full-twist", "no-go"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Whole of MajoranaWritheDoesNotRemoveFullTwist (qou-mrsc step iii). The eigenvalues are QOU.StandardModel.MajoranaCondensateScale.full_twist_eigen_plus and _minus. Sorry-free; CommRing." },
  ],
});
