import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:nearly-kahler-pairs-of-dimension-six",
  title: "Nearly Kähler pairs of dimension six",
  lean: { ref: "qou:MathlibExt.ThreeSymmetric.IsNearlyKahlerPair.classification" },
  proofs: ["prf:nearly-kahler-pairs-of-dimension-six"],
  uses: [],
  cites: ["butruille2010", "butruille2005", "wolf-gray1968", "gray1976"],
  tags: ["nearly-kahler", "homogeneous-space", "six-sphere", "lie-algebra", "g2"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 13). Lean: MathlibExt/ThreeSymmetricClassification. Items 1 and 2: IsNearlyKahlerPair.classification (s is a square root of 3; the sign of m follows from g > 0). Item 3: IsNearlyKahlerPair.unique. Item 4: IsNearlyKahlerPair.lieAlgebra (ThreeSymmetricIdentification), exists_basis for the action, and FlagModel.pair, pair_triple, TwistorModel.pair, pair_g2 for the examples. The complement is a map iota from M to the Lie algebra and h is the kernel of pi." },
  ],
});
