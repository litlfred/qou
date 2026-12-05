import { remark } from "../../schema/builders";

export default remark({
  label: "rem:nucleon-block-spectral-coordinates",
  title: "The spectral coordinates form an affine space",
  interprets: "prop:nucleon-block-spectral-coordinates",
  uses: ["prop:nucleon-block-spectral-coordinates", "def:nucleon-hecke-element"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-05",
      body:
        "Computations behind this remark: `computations/probes/nucleon_blocks/spectral_variety.py` " +
        "(exact sympy; the trace formula against the full Gelfand–Tsetlin trace at q0, A = 3, k ≤ 4; rank of " +
        "the coupling matrix and the relation count to A = 10; relation ideal for A = 2, 3, 4, with lex Gröbner " +
        "elimination agreeing at A = 2) and `nucleon_blocks_bench.py` (block speedups, exact cache). " +
        "Witnesses `spectral-variety.witness.json`, `nucleon-blocks.witness.json`.",
      see: "computations/probes/nucleon_blocks/README.md",
    },
  ],
});
