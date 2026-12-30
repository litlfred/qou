import { remark } from "../../schema/builders";

export default remark({
  label: "rem:b1-current-status",
  title:
    "The GS-depth / period-depth correspondence: what is theorem-level and what is open",
  interprets: "meqou-standard-model:conj:gb-depth-period-correspondence",
  uses: [
    "conj:b1-hyperbolic-rows-theorem",
    "meqou-geometry-and-mass:thm:joint-galois-braid-cells",
    "meqou-standard-model:prop:cl3-zeta5-orbit-sum-identity",
    "meqou-standard-model:rem:jones-faithfulness-crossing-8",
  ],
  cites: [
    "murakami-murakami2001",
    "bloch2000",
    "suslin1991",
    "kashaev1997",
    "thurston1978",
  ],
  tags: [
    "B1-status",
    "synthesis",
    "current-status",
    "theorem-vs-open",
    "graded-mikusinski",
    "exposition",
  ],
  authorNotes: [
    {
      kind: "status",
      body: "See [Table 1](#tbl:b1-current-status-table1-data).",
    },
  ],
});
