import { table } from "../../schema/builders";
export default table({
  label: "tbl:qvalue-observation-table-data",
  title: "Predicted vs observed $\\beta^-$ $Q$-values at $z = q^3/(q^2+1)$",
  uses: ["rem:qvalue-observation"],
  tags: ["extracted-table"],
  computation: { engine: "mpmath", script: "computations/spectral_decomposition_qvalue_d.py", witness: "computations/spectral-decomposition-qvalue-d.witness.json", status: "verified" },
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-26",
      body:
        "Rows read from `computations/spectral-decomposition-qvalue-d.witness.json`. " +
        "The convention-C q-weighted table this replaces is in fsh-guts at " +
        "`retired-blocks/observations/` (owner card 2026-12-26: 'A: show convention D, bin C'; bean qou-t0fc). " +
        "For 60Co and 137Cs the experimental column is the total decay Q-value (mass difference), " +
        "not the endpoint of the main beta branch (0.31817 and 0.51400 MeV) that the earlier table printed.",
    },
  ],
});
