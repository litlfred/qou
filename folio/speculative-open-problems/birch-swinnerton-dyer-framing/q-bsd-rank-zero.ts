import { remark } from "../../schema/builders";

export default remark({
  label: "rem:q-bsd-rank-zero",
  title: "Why categorical rank $r_q = 0$ comes from observability rather than arithmetic on $E(\\mathbb{Q})$",
  interprets: "conj:q-birch-swinnerton-dyer",
  uses: [
    "conj:q-birch-swinnerton-dyer",
    "meqou-foundations:def:categorical-invariant-hom-group",
    "meqou-geometry-and-mass:prop:color-elliptic",
  ],
  tags: ["birch-swinnerton-dyer", "mordell-weil", "observability"],
});
