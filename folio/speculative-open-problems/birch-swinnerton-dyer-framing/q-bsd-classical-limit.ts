import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-bsd-classical-limit",
  title: "Parameter regimes of the formal $q$-BSD dictionary and classical Kolyvagin rank zero",
  interprets: "conj:q-birch-swinnerton-dyer",
  uses: [
    "conj:q-birch-swinnerton-dyer",
    "rem:q-bsd-rank-zero",
    "meqou-foundations:def:categorical-invariant-hom-group",
    "meqou-geometry-and-mass:rem:aether-gm-torsion",
    "meqou-geometry-and-mass:conj:ns-kummer-specialisation",
    "meqou-foundations:thm:qu-to-qou",
  ],
  cites: ["tate1974"],
  tags: ["birch-swinnerton-dyer", "gm-torsion", "kummer", "classical-limit"],
});
