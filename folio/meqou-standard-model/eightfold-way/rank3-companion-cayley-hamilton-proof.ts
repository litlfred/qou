import { proof } from "../../schema/builders";

export default proof({
  label: "prf:rank3-companion-cayley-hamilton",
  of: "prop:rank3-companion-cayley-hamilton",
  title: "Proof of characteristic polynomial and Cayley--Hamilton law of the rank-$3$ companion $q$-difference operator",
  uses: ["prop:rank3-companion-cayley-hamilton"],
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.companion3_char_poly_and_cayley_hamilton",
    validation: "not_checked",
  },
});
