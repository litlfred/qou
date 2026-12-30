import { remark } from "../../schema/builders";

export default remark({
  label: "rem:toffoli-lp-stability-spectrum",
  interprets: "prop:toffoli-lp-stability",
  title: "The spectrum of the Toffoli Gram matrix and the numerical cone margins",
  uses: ["prop:toffoli-lp-stability", "tbl:toffoli-lp-stability-table2-data"],
  computation: {
    engine: "python",
    script: "computations/toffoli-lp-stability.py",
    witness: "computations/toffoli-lp-stability.witness.json",
    status: "verified",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Bean qou-vhms: positivity of S t is now proved for every q > 1 in all eight orderings (item 5 of prop:toffoli-lp-stability, heckeStarGram_toffoli8NF_pos_of_one_lt), so the value S t(q_0) > 0 here is an instance. The signature of the Hecke *-pairing stays unproved." },
    { kind: "status", date: "2026-12-11", body: "Split from prop:toffoli-lp-stability by the result-completeness drain (standing rule 2026-12-11, item 3). Not formalised: one-dimensionality of the radical, the eigenvalues and lambda_min(G(q_0)), the quotient condition number, the Hecke *-Gram signature and S t(q_0) positivity, the q_0 cone minima, uniqueness and value of the root q_c, minimal degree and uniqueness of the (z, hbar) form, and irreducibility of the curve relation (see the 2026-12-07 note on the proposition)." },
  ],
  tags: ["toffoli", "gram-matrix", "lp-duality"],
});
